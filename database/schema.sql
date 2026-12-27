-- Group 1 Course Finder starter schema. Import into a fresh local database.
-- This is not a migration or reset script. It does not drop existing data.
CREATE DATABASE IF NOT EXISTS group1_course_finder
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE group1_course_finder;

CREATE TABLE IF NOT EXISTS faculty (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS programme (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    faculty_id INT UNSIGNED NOT NULL,
    code VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(180) NOT NULL,
    level VARCHAR(60) NOT NULL,
    field VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    fee_amount DECIMAL(10,2) NOT NULL,
    fee_currency CHAR(3) NOT NULL DEFAULT 'MYR',
    fee_basis VARCHAR(120) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_programme_level_field (level, field),
    INDEX idx_programme_field (field),
    CONSTRAINT fk_programme_faculty FOREIGN KEY (faculty_id)
        REFERENCES faculty(id) ON DELETE RESTRICT,
    CONSTRAINT chk_programme_fee CHECK (fee_amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS requirement (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    programme_id INT UNSIGNED NOT NULL,
    label VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    CONSTRAINT fk_requirement_programme FOREIGN KEY (programme_id)
        REFERENCES programme(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(80) NOT NULL UNIQUE,
    display_name VARCHAR(120) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('public', 'admin') NOT NULL DEFAULT 'public',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS shortlist (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    programme_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_shortlist_user_programme (user_id, programme_id),
    CONSTRAINT fk_shortlist_user FOREIGN KEY (user_id)
        REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_shortlist_programme FOREIGN KEY (programme_id)
        REFERENCES programme(id) ON DELETE CASCADE
) ENGINE=InnoDB;
