-- ============================================================
-- MindBridge - Clone BetterHelp
-- Schema MySQL 8.0+
-- ============================================================
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS `mindbridge`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE `mindbridge`;

-- users
CREATE TABLE `users` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `uuid` CHAR(36) NOT NULL UNIQUE,
  `email` VARCHAR(255) NOT NULL UNIQUE,
  `password_hash` VARCHAR(255) NOT NULL,
  `role` ENUM('client','therapist','admin') NOT NULL DEFAULT 'client',
  `first_name` VARCHAR(100) NOT NULL,
  `last_name` VARCHAR(100) NOT NULL,
  `phone` VARCHAR(20),
  `date_of_birth` DATE,
  `gender` ENUM('male','female','non_binary','other','prefer_not') DEFAULT NULL,
  `avatar` VARCHAR(255) DEFAULT NULL,
  `timezone` VARCHAR(64) NOT NULL DEFAULT 'Europe/Paris',
  `language` CHAR(5) NOT NULL DEFAULT 'fr',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
  `email_verified_at` DATETIME DEFAULT NULL,
  `last_login` DATETIME DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_email` (`email`),
  INDEX `idx_role` (`role`)
) ENGINE=InnoDB;

CREATE TABLE `email_verifications` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL,
  `token` VARCHAR(255) NOT NULL UNIQUE,
  `expires_at` DATETIME NOT NULL,
  `used_at` DATETIME DEFAULT NULL,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `password_resets` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `email` VARCHAR(255) NOT NULL,
  `token` VARCHAR(255) NOT NULL UNIQUE,
  `expires_at` DATETIME NOT NULL,
  `used_at` DATETIME DEFAULT NULL,
  INDEX `idx_email` (`email`)
) ENGINE=InnoDB;

CREATE TABLE `therapist_profiles` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL UNIQUE,
  `license_type` ENUM('psychologist','lpc','lmft','lcsw','lmhc','other') NOT NULL,
  `license_number` VARCHAR(100) NOT NULL,
  `license_state` VARCHAR(100) NOT NULL,
  `license_expiry` DATE NOT NULL,
  `years_experience` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `hourly_rate` DECIMAL(8,2) NOT NULL DEFAULT 75.00,
  `bio` TEXT,
  `headline` VARCHAR(255),
  `education` JSON,
  `certifications` JSON,
  `languages` JSON,
  `video_intro_url` VARCHAR(512),
  `rating_avg` DECIMAL(3,2) DEFAULT 0.00,
  `rating_count` INT UNSIGNED DEFAULT 0,
  `total_clients` INT UNSIGNED DEFAULT 0,
  `total_sessions` INT UNSIGNED DEFAULT 0,
  `is_available` TINYINT(1) DEFAULT 1,
  `is_verified` TINYINT(1) DEFAULT 0,
  `verified_at` DATETIME DEFAULT NULL,
  `max_clients` TINYINT UNSIGNED DEFAULT 10,
  `current_clients` TINYINT UNSIGNED DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `specialties` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `slug` VARCHAR(100) NOT NULL UNIQUE,
  `name_fr` VARCHAR(150) NOT NULL,
  `name_en` VARCHAR(150) NOT NULL,
  `description` TEXT,
  `icon` VARCHAR(50),
  `sort_order` TINYINT UNSIGNED DEFAULT 0
) ENGINE=InnoDB;

INSERT INTO `specialties` (`slug`,`name_fr`,`name_en`,`icon`) VALUES
('anxiety','Anxiete','Anxiety','😰'),
('depression','Depression','Depression','🌧️'),
('stress','Stress','Stress','😤'),
('trauma','Trauma & PTSD','Trauma & PTSD','💔'),
('grief','Deuil & Perte','Grief & Loss','🕊️'),
('relationships','Relations amoureuses','Relationships','❤️'),
('family','Conflits familiaux','Family Conflicts','👨‍👩‍👧'),
('self-esteem','Estime de soi','Self-Esteem','⭐'),
('addiction','Addiction','Addiction','🔗'),
('eating','Troubles alimentaires','Eating Disorders','🥗'),
('sleep','Troubles du sommeil','Sleep Issues','😴'),
('anger','Gestion de la colere','Anger Management','🌋'),
('lgbtq','Questions LGBTQ+','LGBTQ+ Issues','🏳️‍🌈'),
('parenting','Parentalite','Parenting','👶'),
('career','Carriere & Travail','Career & Work','💼'),
('adhd','TDAH','ADHD','⚡'),
('bipolar','Trouble bipolaire','Bipolar Disorder','⚖️');

CREATE TABLE `therapist_specialties` (
  `therapist_id` INT UNSIGNED NOT NULL,
  `specialty_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`therapist_id`, `specialty_id`),
  FOREIGN KEY (`therapist_id`) REFERENCES `therapist_profiles`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`specialty_id`) REFERENCES `specialties`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `therapy_approaches` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `slug` VARCHAR(100) NOT NULL UNIQUE,
  `name_fr` VARCHAR(150) NOT NULL,
  `name_en` VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

INSERT INTO `therapy_approaches` (`slug`,`name_fr`,`name_en`) VALUES
('cbt','Therapie cognitive comportementale (TCC)','Cognitive Behavioral Therapy (CBT)'),
('dbt','Therapie comportementale dialectique (TCD)','Dialectical Behavior Therapy (DBT)'),
('emdr','EMDR','EMDR'),
('mindfulness','Pleine conscience','Mindfulness-Based'),
('psychodynamic','Psychodynamique','Psychodynamic'),
('humanistic','Humaniste','Humanistic'),
('solution-focused','Orientee solutions','Solution-Focused'),
('act','Acceptation et engagement (ACT)','Acceptance & Commitment Therapy'),
('integrative','Integrative','Integrative');

CREATE TABLE `therapist_approaches` (
  `therapist_id` INT UNSIGNED NOT NULL,
  `approach_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`therapist_id`, `approach_id`),
  FOREIGN KEY (`therapist_id`) REFERENCES `therapist_profiles`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`approach_id`) REFERENCES `therapy_approaches`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `matches` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `client_id` INT UNSIGNED NOT NULL,
  `therapist_id` INT UNSIGNED NOT NULL,
  `status` ENUM('pending','active','paused','ended','declined') NOT NULL DEFAULT 'pending',
  `started_at` DATETIME DEFAULT NULL,
  `ended_at` DATETIME DEFAULT NULL,
  `end_reason` VARCHAR(255) DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`client_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `onboarding_questionnaires` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL UNIQUE,
  `therapy_type` ENUM('individual','couples','teen') NOT NULL DEFAULT 'individual',
  `presenting_issues` JSON,
  `previous_therapy` TINYINT(1) DEFAULT 0,
  `therapist_gender` ENUM('no_preference','male','female','non_binary') DEFAULT 'no_preference',
  `session_format` JSON,
  `availability` JSON,
  `goals` TEXT,
  `completed` TINYINT(1) DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `sessions` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `uuid` CHAR(36) NOT NULL UNIQUE,
  `match_id` INT UNSIGNED NOT NULL,
  `client_id` INT UNSIGNED NOT NULL,
  `therapist_id` INT UNSIGNED NOT NULL,
  `session_type` ENUM('video','audio','chat','message') NOT NULL,
  `status` ENUM('scheduled','in_progress','completed','cancelled','no_show') NOT NULL DEFAULT 'scheduled',
  `scheduled_at` DATETIME NOT NULL,
  `started_at` DATETIME DEFAULT NULL,
  `ended_at` DATETIME DEFAULT NULL,
  `duration_min` SMALLINT UNSIGNED DEFAULT 50,
  `room_token` VARCHAR(255) DEFAULT NULL,
  `notes` TEXT,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_scheduled` (`scheduled_at`),
  FOREIGN KEY (`match_id`) REFERENCES `matches`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`client_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `messages` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `match_id` INT UNSIGNED NOT NULL,
  `sender_id` INT UNSIGNED NOT NULL,
  `content` TEXT NOT NULL,
  `type` ENUM('text','file','audio','image') NOT NULL DEFAULT 'text',
  `file_url` VARCHAR(512) DEFAULT NULL,
  `is_read` TINYINT(1) NOT NULL DEFAULT 0,
  `read_at` DATETIME DEFAULT NULL,
  `is_deleted` TINYINT(1) NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_match` (`match_id`),
  FOREIGN KEY (`match_id`) REFERENCES `matches`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`sender_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `therapist_availability` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `therapist_id` INT UNSIGNED NOT NULL,
  `day_of_week` TINYINT UNSIGNED NOT NULL,
  `start_time` TIME NOT NULL,
  `end_time` TIME NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `availability_exceptions` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `therapist_id` INT UNSIGNED NOT NULL,
  `date` DATE NOT NULL,
  `is_all_day` TINYINT(1) NOT NULL DEFAULT 1,
  `reason` VARCHAR(255) DEFAULT NULL,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `subscriptions` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL,
  `plan` ENUM('basic','standard','premium') NOT NULL DEFAULT 'standard',
  `billing_period` ENUM('monthly','quarterly','annually') NOT NULL DEFAULT 'monthly',
  `price_per_week` DECIMAL(8,2) NOT NULL,
  `status` ENUM('active','paused','cancelled','expired') NOT NULL DEFAULT 'active',
  `trial_ends_at` DATETIME DEFAULT NULL,
  `current_period_start` DATETIME NOT NULL,
  `current_period_end` DATETIME NOT NULL,
  `cancelled_at` DATETIME DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `payments` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `uuid` CHAR(36) NOT NULL UNIQUE,
  `user_id` INT UNSIGNED NOT NULL,
  `subscription_id` INT UNSIGNED DEFAULT NULL,
  `amount` DECIMAL(10,2) NOT NULL,
  `currency` CHAR(3) NOT NULL DEFAULT 'EUR',
  `status` ENUM('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `payment_method` ENUM('card','paypal','hsa_fsa') DEFAULT 'card',
  `gateway_ref` VARCHAR(255) DEFAULT NULL,
  `description` VARCHAR(255),
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE `reviews` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `session_id` INT UNSIGNED NOT NULL UNIQUE,
  `client_id` INT UNSIGNED NOT NULL,
  `therapist_id` INT UNSIGNED NOT NULL,
  `rating` TINYINT UNSIGNED NOT NULL,
  `content` TEXT,
  `is_public` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`session_id`) REFERENCES `sessions`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`client_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `worksheets` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `slug` VARCHAR(150) NOT NULL UNIQUE,
  `title_fr` VARCHAR(255) NOT NULL,
  `title_en` VARCHAR(255) NOT NULL,
  `category` VARCHAR(100) NOT NULL,
  `description` TEXT,
  `content` JSON,
  `is_active` TINYINT(1) DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE `client_worksheets` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `client_id` INT UNSIGNED NOT NULL,
  `therapist_id` INT UNSIGNED NOT NULL,
  `worksheet_id` INT UNSIGNED NOT NULL,
  `assigned_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` DATETIME DEFAULT NULL,
  `responses` JSON DEFAULT NULL,
  `feedback` TEXT DEFAULT NULL,
  FOREIGN KEY (`client_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`worksheet_id`) REFERENCES `worksheets`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `journal_entries` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL,
  `title` VARCHAR(255),
  `content` TEXT NOT NULL,
  `mood` TINYINT UNSIGNED DEFAULT NULL,
  `tags` JSON DEFAULT NULL,
  `is_shared` TINYINT(1) DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `goals` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `description` TEXT,
  `target_date` DATE DEFAULT NULL,
  `status` ENUM('active','completed','abandoned') NOT NULL DEFAULT 'active',
  `progress` TINYINT UNSIGNED DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `group_sessions` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `uuid` CHAR(36) NOT NULL UNIQUE,
  `therapist_id` INT UNSIGNED NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `description` TEXT,
  `specialty_id` INT UNSIGNED DEFAULT NULL,
  `scheduled_at` DATETIME NOT NULL,
  `duration_min` SMALLINT UNSIGNED DEFAULT 60,
  `max_attendees` TINYINT UNSIGNED DEFAULT 20,
  `room_url` VARCHAR(512) DEFAULT NULL,
  `status` ENUM('scheduled','in_progress','completed','cancelled') DEFAULT 'scheduled',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`therapist_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`specialty_id`) REFERENCES `specialties`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE `group_session_registrations` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `group_session_id` INT UNSIGNED NOT NULL,
  `user_id` INT UNSIGNED NOT NULL,
  `registered_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `uk_session_user` (`group_session_id`, `user_id`),
  FOREIGN KEY (`group_session_id`) REFERENCES `group_sessions`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `notifications` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED NOT NULL,
  `type` VARCHAR(100) NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `body` TEXT,
  `data` JSON DEFAULT NULL,
  `is_read` TINYINT(1) NOT NULL DEFAULT 0,
  `read_at` DATETIME DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `gift_cards` (
  `id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `code` VARCHAR(20) NOT NULL UNIQUE,
  `amount` DECIMAL(8,2) NOT NULL,
  `currency` CHAR(3) DEFAULT 'EUR',
  `purchased_by` INT UNSIGNED DEFAULT NULL,
  `redeemed_by` INT UNSIGNED DEFAULT NULL,
  `redeemed_at` DATETIME DEFAULT NULL,
  `expires_at` DATETIME DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`purchased_by`) REFERENCES `users`(`id`) ON DELETE SET NULL,
  FOREIGN KEY (`redeemed_by`) REFERENCES `users`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE `audit_logs` (
  `id` BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT UNSIGNED DEFAULT NULL,
  `action` VARCHAR(100) NOT NULL,
  `table_name` VARCHAR(100) DEFAULT NULL,
  `record_id` INT UNSIGNED DEFAULT NULL,
  `old_values` JSON DEFAULT NULL,
  `new_values` JSON DEFAULT NULL,
  `ip_address` VARCHAR(45),
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_created` (`created_at`)
) ENGINE=InnoDB;

-- Admin par defaut (mot de passe: Admin@123!)
INSERT INTO `users` (`uuid`,`email`,`password_hash`,`role`,`first_name`,`last_name`,`is_active`,`is_verified`,`email_verified_at`)
VALUES (UUID(),'admin@mindbridge.local','$2y$12$QxPzByqiE0FPqVvr9p9Zu.nNTZwJiMJDEzBvDmUJmIoVSl0ybf8E6','admin','Admin','MindBridge',1,1,NOW());
