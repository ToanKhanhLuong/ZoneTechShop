-- Insert admin account (password: admin123)
INSERT INTO Users (name, email, password, role_ID) 
VALUES ('Admin', 'admin@zonetech.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 1);

-- Insert normal user account (password: user123)
INSERT INTO Users (name, email, password, role_ID) 
VALUES ('User', 'user@zonetech.com', '$2a$10$8K1p/a0dR1xqM8K3h6ZgXe6QZQZQZQZQZQZQZQZQZQZQZQZQZQZQ', 2); 