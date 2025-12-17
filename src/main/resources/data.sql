-- Create roles
INSERT INTO roles (name) VALUES ('ROLE_READ_ONLY');
INSERT INTO roles (name) VALUES ('ROLE_READ_WRITE');

-- Create users
-- Passwords for both users are 'password', encoded with BCrypt
INSERT INTO users (username, password) VALUES ('readonly', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');
INSERT INTO users (username, password) VALUES ('readwrite', '$2a$10$slYQmyNdGzTn7ZLBXBChFOC9f6kFjAqPhccnP6DxlWXx2lPk1C3G6');

-- Assign roles to users
-- readonly user gets ROLE_READ_ONLY
INSERT INTO user_roles (user_id, role_id) VALUES (1, 1);
-- readwrite user gets both roles
INSERT INTO user_roles (user_id, role_id) VALUES (2, 1);
INSERT INTO user_roles (user_id, role_id) VALUES (2, 2);
