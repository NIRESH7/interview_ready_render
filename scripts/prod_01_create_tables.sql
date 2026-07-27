-- ============================================================================
-- Production: create tables in panel-provisioned DB `apiscoregenerator`
-- (DB + user are usually created by the host panel — do not CREATE DATABASE
--  if the panel already owns it.)
--
--   mysql -u apiscoregenerator -p apiscoregenerator < scripts/prod_01_create_tables.sql
--
-- Or from MySQL shell:
--   SOURCE /path/to/backend/scripts/prod_01_create_tables.sql;
-- ============================================================================

USE apiscoregenerator;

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
