-- ============================================================================
-- Live server: create MySQL database + tables for Interview Score Generator
-- Run as MySQL root (or a user with CREATE privilege):
--
--   mysql -u root -p < scripts/01_create_database.sql
--
-- Or from MySQL shell:
--   SOURCE /path/to/backend/scripts/01_create_database.sql;
-- ============================================================================

CREATE DATABASE IF NOT EXISTS interview_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE interview_db;

-- Application DB user (CHANGE THE PASSWORD before production use)
-- CREATE USER IF NOT EXISTS 'interview_app'@'%' IDENTIFIED BY 'CHANGE_ME_STRONG_PASSWORD';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON interview_db.* TO 'interview_app'@'%';
-- FLUSH PRIVILEGES;

CREATE TABLE IF NOT EXISTS questions (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  question_id INT NOT NULL,
  question TEXT NOT NULL,
  company_applicable VARCHAR(64) NOT NULL DEFAULT '',
  role_family VARCHAR(64) NOT NULL DEFAULT '',
  role_level VARCHAR(64) NOT NULL DEFAULT '',
  role_track VARCHAR(32) NOT NULL DEFAULT '',
  prep_mode VARCHAR(64) NOT NULL DEFAULT '',
  assessment_question_number INT NOT NULL DEFAULT 1,
  question_competency VARCHAR(255) NOT NULL DEFAULT '',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_question_id (question_id),
  KEY idx_filter_sort (
    company_applicable,
    role_family,
    role_level,
    role_track,
    assessment_question_number
  ),
  KEY idx_role_family (role_family)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS prompts (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  prompt_key VARCHAR(64) NOT NULL,
  content LONGTEXT NOT NULL,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_prompt_key (prompt_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
