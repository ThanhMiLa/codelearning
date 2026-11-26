# Benchmark callback Judge0

So sánh thời gian backend trả lời một callback khi 20 kết quả của cùng một bài luyện tập được gửi đồng thời. k6 gửi kết quả Accepted đã xác định trước tới endpoint HTTP của Spring. Mỗi bản chạy đầy đủ bước cập nhật testcase, chốt verdict và gửi thông báo WebSocket. Bài đo kết thúc khi k6 nhận phản hồi HTTP.

## Chạy từ thư mục gốc

Cần Java 21, Docker đang chạy, k6 và các tiện ích Bash, patch, OpenSSL. Maven Wrapper nằm trong repo. Script `run.sh` gọi k6 chạy trực tiếp kịch bản TypeScript `callback.ts` cho cả OLD và NEW.

```bash
backend/k6/callback/run.sh OLD
backend/k6/callback/run.sh NEW
```

Chạy lần lượt trên cùng máy. Mỗi lệnh build một bản sao source backend đang có trong workspace, tạo PostgreSQL 15 và Redis 7 riêng với cổng loopback tạm thời rồi nạp schema và dữ liệu giả. File `fixture-schema.sql` bổ sung khóa và index của các bảng liên quan vì `database/schema-only.sql` trong repo chỉ chứa phần định nghĩa bảng và giá trị mặc định. Sau khi chạy, script dừng API và xóa container cùng volume của lượt đó.

- **OLD** áp dụng `old.patch` lên bản sao để phục dựng cách đếm trong commit `f65981f`. Callback giữ khóa ghi trên dòng submission cha trong transaction, cập nhật detail và dùng truy vấn COUNT/SUM hiện có để kiểm tra tiến độ.
- **NEW** sử dụng code hiện tại với Redis INCR. Hai bản dùng cùng endpoint, fixture, rate limit và kịch bản k6.

Mỗi lượt chạy 1 bài khởi động, chờ 15 giây để bù lại 20 request vào hạn mức IP, rồi đo 50 bài khác. k6 gửi từng cụm 20 callback song song bằng một VU, đợi cả cụm hoàn tất, nghỉ 13 giây rồi chuyển sang bài tiếp theo. Tổng cộng có **1.000 mẫu đo mỗi bản**, cộng thêm 20 callback khởi động được ghi riêng. Các lượt độc lập dùng lại cùng dữ liệu ban đầu.

Khoảng nghỉ giúp hạn mức IP 100 request/phút hồi đủ cho cụm tiếp theo. Mỗi bản mất khoảng 11 phút cộng thời gian build và khởi động. Kịch bản có giới hạn chạy 20 phút. Khoảng nghỉ nằm ngoài số đo thời gian HTTP của từng callback.

## Đọc kết quả

Mỗi lượt có thư mục riêng dưới `results/`. Trong `k6.txt` hoặc `k6.json`, lấy `p(95)` của `http_req_duration` để so OLD với NEW. Đây là thời gian gửi request, chờ backend và nhận response, tính riêng cho mỗi callback. Dữ liệu warm-up nằm trong `warmup.log`.

Script kiểm tra đủ 1.000 request đã được xử lý thành công. Trong `verify.txt`, kết quả mong đợi là `50|1|51` tương ứng với 50 bài đo hoàn tất, 1 bài warm-up hoàn tất và bộ đếm Accepted của problem bằng 51. Mỗi bài phải có verdict Accepted và đủ 20 detail Accepted với đúng output.

Để lấy số ghi vào CV, lặp nhiều lượt, đảo thứ tự OLD/NEW giữa các cặp và ghi nhận p95 từng lượt cùng số lỗi. Kết quả này mô tả callback của bài practice có 20 testcase. Thời gian từ Submit đến verdict cần đo riêng bằng Judge0 thật.
