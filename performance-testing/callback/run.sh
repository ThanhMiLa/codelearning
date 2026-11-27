#!/usr/bin/env bash
set -euo pipefail
variant=${1:-}
case "$variant" in
  OLD|NEW) ;;
  *) echo 'Usage: run.sh OLD | NEW' >&2; exit 2 ;;
esac
here=$(cd "$(dirname "$0")" && pwd)
repository=$(cd "$here/../.." && pwd)
backend="$repository/backend"
mkdir -p "$here/results"
result=$(mktemp -d "$here/results/$variant-XXXXXXXX")
work=$(mktemp -d)
pg_id='' redis_id='' api_pid=''
cleanup() {
  if [[ -n "$api_pid" ]]; then kill "$api_pid" 2>/dev/null || true; wait "$api_pid" 2>/dev/null || true; fi
  if [[ -n "$redis_id" ]]; then docker rm -fv "$redis_id" >/dev/null || true; fi
  if [[ -n "$pg_id" ]]; then docker rm -fv "$pg_id" >/dev/null || true; fi
  rm -rf "$work"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
echo "Running $variant. Results: $result"
cp -R "$backend"/{src,.mvn,mvnw,pom.xml,lombok.config} "$work/"
cd "$work"
if [[ "$variant" == OLD ]]; then patch -s -p1 < "$here/old.patch"; fi
./mvnw -q -Dmaven.test.skip=true package > "$result/build.log" 2>&1 || { tail -40 "$result/build.log"; exit 1; }

pg_id=$(docker run -d -p 127.0.0.1::5432 -e POSTGRES_PASSWORD=callback_local -e POSTGRES_DB=callback_bench postgres:15-alpine)
redis_id=$(docker run -d -p 127.0.0.1::6379 redis:7-alpine)
db() { docker exec -i "$pg_id" psql -X -v ON_ERROR_STOP=1 -U postgres -d callback_bench "$@"; }
for ((i=0; i<60; i++)); do
  if docker exec "$pg_id" pg_isready -h 127.0.0.1 -U postgres -d callback_bench >/dev/null; then break; fi
  sleep 1
done
db -q < "$repository/database/schema-only.sql" > "$result/schema.log"
db -q < "$here/fixture-schema.sql"
db -q < "$here/seed.sql"

export WEBHOOK_SECRET
WEBHOOK_SECRET=$(openssl rand -hex 24)
db_port=$(docker port "$pg_id" 5432/tcp | cut -d: -f2)
redis_port=$(docker port "$redis_id" 6379/tcp | cut -d: -f2)
SPRING_DATASOURCE_URL="jdbc:postgresql://127.0.0.1:$db_port/callback_bench" \
DB_USERNAME=postgres DB_PASSWORD=callback_local REDIS_HOST=127.0.0.1 REDIS_PORT="$redis_port" \
JWT_SIGNER_KEY=callback-benchmark-local-signing-key-of-at-least-64-characters-only \
PAYOS_CLIENT_ID=test PAYOS_API_KEY=test PAYOS_CHECKSUM_KEY=test GOOGLE_CLIENT_ID=test \
CLOUDINARY_CLOUD_NAME=test CLOUDINARY_API_KEY=test CLOUDINARY_API_SECRET=test \
SENDGRID_API_KEY=test SENDGRID_WEBHOOK_PUBLIC_KEY=test SENDGRID_FROM_EMAIL=callback@example.invalid \
java -jar target/codelearning-*.jar --spring.config.location=classpath:/application-dev.yaml \
  --server.address=127.0.0.1 --server.port=0 --spring.jpa.hibernate.ddl-auto=none \
  --spring.jpa.show-sql=false --spring.rabbitmq.listener.simple.auto-startup=false \
  --logging.level.com.thanhmila.codelearning=WARN > "$result/api.log" 2>&1 &
api_pid=$!
export API_PORT
for ((i=0; i<120; i++)); do
  API_PORT=$(sed -nE 's/.*Tomcat started on port ([0-9]+).*/\1/p' "$result/api.log" | tail -1)
  [[ -n "$API_PORT" ]] && break
  kill -0 "$api_pid" 2>/dev/null || break
  sleep 1
done
if [[ -z "$API_PORT" ]]; then tail -40 "$result/api.log"; exit 1; fi
PHASE=warmup k6 run --quiet "$here/callback.ts" > "$result/warmup.log" || { cat "$result/warmup.log"; exit 1; }
# The IP bucket refills at 100/min. Replenish the 20 warm-up requests before timing.
sleep 15
PHASE=measure k6 run --quiet --summary-export "$result/k6.json" "$here/callback.ts" | tee "$result/k6.txt"
counts=$(db -At -F '|' < "$here/verify.sql")
echo "measured_complete|warmup_complete|problem_accepted = $counts" | tee "$result/verify.txt"
[[ "$counts" == '50|1|51' ]] || { echo 'Database verdict check failed.' >&2; exit 1; }
