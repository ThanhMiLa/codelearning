-- Complete the tracked schema for real login, in addition to callback/fixture-schema.sql.
ALTER TABLE users ADD COLUMN IF NOT EXISTS is_email_valid boolean NOT NULL DEFAULT true;
ALTER TABLE permissions ADD PRIMARY KEY (id);
ALTER TABLE permissions ADD UNIQUE (name);
ALTER TABLE roles ADD PRIMARY KEY (id);
ALTER TABLE roles ADD UNIQUE (name);
ALTER TABLE user_roles ADD PRIMARY KEY (user_id, role_id);
ALTER TABLE user_roles ADD FOREIGN KEY (user_id) REFERENCES users(id);
ALTER TABLE user_roles ADD FOREIGN KEY (role_id) REFERENCES roles(id);
ALTER TABLE role_permissions ADD PRIMARY KEY (role_id, permission_id);
ALTER TABLE role_permissions ADD FOREIGN KEY (role_id) REFERENCES roles(id);
ALTER TABLE role_permissions ADD FOREIGN KEY (permission_id) REFERENCES permissions(id);
ALTER TABLE wallets ADD PRIMARY KEY (id);
ALTER TABLE wallets ADD UNIQUE (user_id);
CREATE EXTENSION IF NOT EXISTS pgcrypto;
