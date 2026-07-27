-- Run this in MySQL Workbench (you are already connected).
-- Creates an app user with a known password for the backend.

CREATE USER IF NOT EXISTS 'interview_app'@'localhost' IDENTIFIED BY 'Interview@123';
CREATE USER IF NOT EXISTS 'interview_app'@'127.0.0.1' IDENTIFIED BY 'Interview@123';

GRANT ALL PRIVILEGES ON interview_db.* TO 'interview_app'@'localhost';
GRANT ALL PRIVILEGES ON interview_db.* TO 'interview_app'@'127.0.0.1';
FLUSH PRIVILEGES;

-- Also reset root if you have permission (optional):
-- ALTER USER 'root'@'localhost' IDENTIFIED BY 'Interview@123';
-- ALTER USER 'root'@'127.0.0.1' IDENTIFIED BY 'Interview@123';
-- FLUSH PRIVILEGES;

SELECT USER() AS logged_in_as, CURRENT_USER() AS mysql_account;
SHOW GRANTS FOR 'interview_app'@'localhost';
