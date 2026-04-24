-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 24, 2026 at 08:38 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tmn`
--

-- --------------------------------------------------------

--
-- Table structure for table `advisories`
--

CREATE TABLE `advisories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `tagline` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL COMMENT 'e.g. Business, Finance, Legal, Strategy',
  `type` varchar(255) DEFAULT NULL COMMENT 'e.g. Webinar, One-on-One, Panel Discussion',
  `session_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `mode` enum('online','offline','hybrid') NOT NULL DEFAULT 'online',
  `venue` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'India',
  `meeting_link` varchar(255) DEFAULT NULL,
  `timezone` varchar(255) NOT NULL DEFAULT 'Asia/Kolkata',
  `advisor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `advisor_name` varchar(255) DEFAULT NULL,
  `advisor_designation` varchar(255) DEFAULT NULL,
  `advisor_email` varchar(255) DEFAULT NULL,
  `advisor_phone` varchar(255) DEFAULT NULL,
  `organization` varchar(255) DEFAULT NULL,
  `advisor_experience_years` int(11) DEFAULT NULL COMMENT 'Total years of experience',
  `advisor_experience_summary` text DEFAULT NULL COMMENT 'Short experience overview',
  `banner` varchar(255) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `resources` varchar(255) DEFAULT NULL COMMENT 'Comma-separated file names or JSON',
  `presentation` varchar(255) DEFAULT NULL,
  `brochure` varchar(255) DEFAULT NULL,
  `max_participants` int(11) DEFAULT NULL,
  `registered_count` int(11) NOT NULL DEFAULT 0,
  `is_registration_open` tinyint(1) NOT NULL DEFAULT 1,
  `registration_link` varchar(255) DEFAULT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `registrations` int(11) NOT NULL DEFAULT 0,
  `feedback_count` int(11) NOT NULL DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT NULL,
  `status` enum('draft','scheduled','ongoing','completed','cancelled') NOT NULL DEFAULT 'scheduled',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `advisories`
--

INSERT INTO `advisories` (`id`, `title`, `slug`, `tagline`, `short_description`, `description`, `category`, `type`, `session_date`, `start_time`, `end_time`, `mode`, `venue`, `city`, `country`, `meeting_link`, `timezone`, `advisor_id`, `advisor_name`, `advisor_designation`, `advisor_email`, `advisor_phone`, `organization`, `advisor_experience_years`, `advisor_experience_summary`, `banner`, `thumbnail`, `resources`, `presentation`, `brochure`, `max_participants`, `registered_count`, `is_registration_open`, `registration_link`, `views`, `registrations`, `feedback_count`, `average_rating`, `status`, `is_featured`, `is_public`, `is_active`, `meta_title`, `meta_description`, `meta_keywords`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 'general meeting', 'general-meeting', NULL, NULL, NULL, 'Developer', 'IOT', NULL, NULL, NULL, 'online', 'Noida', NULL, 'India', NULL, 'Asia/Kolkata', NULL, 'Saatvik Sharma', NULL, NULL, NULL, NULL, NULL, NULL, 'advisories/banners/5fZ3a6xCKXoO5NLeZIFbtigPG3sPGX26KD2kq5s6.png', 'advisories/thumbnails/LdNREzAT0Wg3I2sAUBxc2wKofuzuydszPUtqZDn5.png', NULL, NULL, NULL, NULL, 0, 1, NULL, 0, 0, 0, NULL, 'scheduled', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 02:26:33', '2025-12-17 06:39:42'),
(2, 'Bharat Mandapam – Premier Convention & Exhibition Centre', 'bharat-mandapam-premier-convention-exhibition-centre', NULL, NULL, NULL, 'Convention & Exhibition', 'Trade Fair / Expo / International Event', NULL, NULL, NULL, 'offline', 'Bharat Mandapam, Pragati Maidan, New Delhi', NULL, 'India', NULL, 'Asia/Kolkata', NULL, 'Bharat Mandapam Advisory Team', NULL, NULL, NULL, NULL, NULL, NULL, 'advisories/banners/BIZzZQtJOIxLAqfDswpgSLsL3Xe5EeyWTcvwuy8c.jpg', 'advisories/thumbnails/ILCljLKjvy0Y60jTwFXu6UfvWJbsqv07zFC7YH9C.jpg', NULL, NULL, NULL, NULL, 0, 1, NULL, 0, 0, 0, NULL, 'ongoing', 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 03:57:10', '2025-12-17 05:53:44');

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `gallery` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gallery`)),
  `category` varchar(255) DEFAULT NULL,
  `subcategory` varchar(255) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `author_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `author_designation` varchar(255) DEFAULT NULL,
  `author_company` varchar(255) DEFAULT NULL,
  `author_profile_image` varchar(255) DEFAULT NULL,
  `author_bio` text DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `publish_time` time DEFAULT NULL,
  `read_time` int(11) DEFAULT NULL COMMENT 'Estimated reading time in minutes',
  `status` enum('draft','review','published','archived') NOT NULL DEFAULT 'draft',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_trending` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `views` int(11) NOT NULL DEFAULT 0,
  `unique_views` int(11) NOT NULL DEFAULT 0,
  `likes` int(11) NOT NULL DEFAULT 0,
  `shares` int(11) NOT NULL DEFAULT 0,
  `comments_count` int(11) NOT NULL DEFAULT 0,
  `bookmarks` int(11) NOT NULL DEFAULT 0,
  `average_rating` float DEFAULT NULL,
  `ratings_count` int(11) NOT NULL DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `canonical_url` varchar(255) DEFAULT NULL,
  `og_title` varchar(255) DEFAULT NULL,
  `og_image` varchar(255) DEFAULT NULL,
  `twitter_card` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `language` varchar(10) NOT NULL DEFAULT 'en',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `articles`
--

INSERT INTO `articles` (`id`, `title`, `slug`, `subtitle`, `short_description`, `content`, `thumbnail`, `banner`, `video_url`, `gallery`, `category`, `subcategory`, `tags`, `industry`, `author_id`, `author_name`, `author_designation`, `author_company`, `author_profile_image`, `author_bio`, `publish_date`, `publish_time`, `read_time`, `status`, `is_featured`, `is_trending`, `is_active`, `views`, `unique_views`, `likes`, `shares`, `comments_count`, `bookmarks`, `average_rating`, `ratings_count`, `meta_title`, `meta_description`, `meta_keywords`, `canonical_url`, `og_title`, `og_image`, `twitter_card`, `region`, `language`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(2, 'DVSGI Annual Fest', 'dvsgi-annual-fest', NULL, 'A vibrant celebration of talent and creativity with cultural, technical, and recreational events that bring the campus community together.', 'DVSGI Annual Fest is the highlight of the academic year, celebrating the spirit, talent, and creativity of the campus community. The fest features a diverse lineup of events, including cultural performances, technical competitions, workshops, and recreational activities. It provides students with a platform to showcase their skills, explore new interests, and engage in teamwork and leadership. With participation from faculty, students, and guests, the fest fosters innovation, collaboration, and a sense of belonging, making it a memorable and enriching experience for everyone on campus.', 'articles/thumbnails/Elecg45RlItg8zoHl813DSrMlQ7u5GlLTAjJxjB6.jpg', 'articles/banners/02IJfImp3YtuvRv6h9LeLtN68b9JpNtB39hETt0d.jpg', NULL, NULL, 'College Event / Campus Fest / Annual Festival', NULL, 'DVSGI, annual fest, cultural events, technical events, workshops, student activities, campus life, celebrations', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'published', 0, 0, 1, 0, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'en', NULL, NULL, NULL, NULL, '2025-12-17 01:46:30', '2025-12-17 05:57:57'),
(3, 'Bharat Mandapam, Pragati Maidan, New Delhi', 'bharat-mandapam-pragati-maidan-new-delhi', NULL, 'A premier convention and exhibition centre with modern facilities, spacious halls, and excellent connectivity, ideal for trade fairs, expos, and international events.', 'Bharat Mandapam, located at Pragati Maidan, New Delhi, is a state-of-the-art convention and exhibition centre. It offers large exhibition spaces, modern amenities, and excellent connectivity, making it the perfect venue for trade fairs, expos, conferences, and international events. The centre provides a professional environment to host large-scale events efficiently and successfully.', 'articles/thumbnails/uwcYqda3nQGsYf8lGsHnLjKWRX7seFYo08K1e6UY.jpg', 'articles/banners/3VK1Ud5Y1Z46qXKB8PUTukJtXcetEfcA7CfrCy4v.jpg', NULL, NULL, 'Convention & Exhibition Centre / Event Venue / Trade Fair Venue', NULL, 'Bharat Mandapam, Pragati Maidan, New Delhi, exhibition centre, trade fair, convention hall, international events', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'published', 0, 0, 1, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'en', NULL, NULL, NULL, NULL, '2025-12-17 01:49:02', '2025-12-17 06:17:13');

-- --------------------------------------------------------

--
-- Table structure for table `business_give_takes`
--

CREATE TABLE `business_give_takes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `giver_id` bigint(20) UNSIGNED NOT NULL,
  `taker_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `service_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `business_value` decimal(15,2) DEFAULT NULL COMMENT 'Value of the business in INR',
  `status` enum('pending','accepted','rejected','closed','cancelled') NOT NULL DEFAULT 'pending',
  `referral_type` enum('referral','thank_you','1to1','visitor','training','testimony') NOT NULL DEFAULT 'referral' COMMENT 'Type of business activity',
  `referral_level` enum('tier_1','tier_2','tier_3') DEFAULT NULL COMMENT 'Strength of referral (1st/2nd/3rd hand)',
  `referral_company` varchar(255) DEFAULT NULL COMMENT 'Company to which the referral was given',
  `referral_contact_person` varchar(255) DEFAULT NULL,
  `referral_contact_phone` varchar(255) DEFAULT NULL,
  `referral_contact_email` varchar(255) DEFAULT NULL,
  `thank_you_given` tinyint(1) NOT NULL DEFAULT 0,
  `thank_you_message` text DEFAULT NULL,
  `thank_you_amount` decimal(15,2) DEFAULT NULL COMMENT 'Monetary value of thank-you note',
  `follow_up_status` enum('not_started','in_progress','completed') NOT NULL DEFAULT 'not_started',
  `follow_up_date` timestamp NULL DEFAULT NULL,
  `follow_up_notes` text DEFAULT NULL,
  `reference_document` varchar(255) DEFAULT NULL,
  `internal_notes` text DEFAULT NULL,
  `reject_reason` text DEFAULT NULL,
  `accepted_at` timestamp NULL DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `taker_request` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'True if initiated by taker',
  `is_visible_to_chapter` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'Hide or show in chapter stats',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `business_give_takes`
--

INSERT INTO `business_give_takes` (`id`, `giver_id`, `taker_id`, `chapter_id`, `service_name`, `description`, `business_value`, `status`, `referral_type`, `referral_level`, `referral_company`, `referral_contact_person`, `referral_contact_phone`, `referral_contact_email`, `thank_you_given`, `thank_you_message`, `thank_you_amount`, `follow_up_status`, `follow_up_date`, `follow_up_notes`, `reference_document`, `internal_notes`, `reject_reason`, `accepted_at`, `rejected_at`, `closed_at`, `taker_request`, `is_visible_to_chapter`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 17, 3, 2, 'Website', 'ok', 15000.00, 'pending', 'referral', NULL, 'ENIGMA TECH SOLUTIONS', 'KRISHNA MOHAN SHARMA', '+918707049371', 'krishnaflutterdev@gmail.com', 0, NULL, NULL, 'not_started', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 17, '2025-12-15 00:54:58', '2025-12-15 00:54:58'),
(2, 3, 17, 2, 'Website Developer', 'This business is for all the IT professionals who find there way across the horizon and help in taking the company to new heights.', 5000.00, 'pending', 'thank_you', NULL, 'Unbaiq', 'Mr.Avinash Handoo', '9700783841', 'info@unbaiq.com', 0, NULL, NULL, 'not_started', NULL, NULL, 'business_docs/HN9OjaFnkEOJnswMS2E890WcbK3ap2v0I2WFINd2.jpg', NULL, NULL, NULL, NULL, NULL, 0, 1, 3, '2025-12-17 01:51:42', '2025-12-17 01:51:42');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chapters`
--

CREATE TABLE `chapters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `chapter_code` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `capacity_no` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `description` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chapters`
--

INSERT INTO `chapters` (`id`, `chapter_code`, `name`, `slug`, `city`, `state`, `country`, `pincode`, `capacity_no`, `is_active`, `description`, `logo`, `created_at`, `updated_at`) VALUES
(2, 'CHP-002', 'Delhi Chapter', 'delhi-chapter', 'Delhi', 'Uttar Pradesh', 'India', '301201', 10, 1, 'ok', 'chapters/5XA9uu3m42xj81FUiD6UTeCMpi5V0lcITtwt7si8.png', '2025-12-14 11:16:38', '2025-12-17 07:15:09'),
(3, 'CHP-003', 'Ghaziabad Chapter', 'ghaziabad-chapter', 'Ghaziabad', 'Bihar', 'India', '201001', 1, 1, 'For Ghaziabad Region', 'chapters/ljZMBtCzDOeBZ8gO6zlkCkganGuWG8e51JVlrKoC.png', '2025-12-17 00:32:54', '2025-12-17 07:14:55'),
(4, 'CHP-004', 'Merrut Chapter', 'merrut-chapter', 'Merrut', 'Uttar Pradesh', 'India', '250406', 15, 1, 'For Merrut Region', 'chapters/TXqRn08x15UbZn5r1j8tlxScpvFHs5s0bmEmDtWl.png', '2025-12-17 00:35:25', '2025-12-17 07:14:30'),
(5, 'CHP-005', 'Tushar Sharma', 'tushar-sharma-ddQo', 'Ghaziabad', NULL, NULL, '201204', 33, 1, 'sd', 'chapters/nxMWL2h95pY78eMy0xNEFQ1zAqvXvaavJ0SvmLCW.png', '2025-12-18 02:09:30', '2025-12-18 02:09:30'),
(6, 'CHP-006', 'Tushar Sharma', 'tushar-sharma-J9nY', 'Ghaziabad', 'Uttar Pradesh', 'India', '201204', 10, 1, 'ww', 'chapters/AMrGMy0n494Lx0Y8qQJRV0nSVB87J5MRgAKnTJ6g.png', '2025-12-18 02:18:52', '2025-12-18 02:18:52');

-- --------------------------------------------------------

--
-- Table structure for table `consultations`
--

CREATE TABLE `consultations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL COMMENT 'Unique identifier e.g. tmn_welcome, why_tmn',
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `cta_text` varchar(255) DEFAULT NULL,
  `cta_link` varchar(255) DEFAULT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0 COMMENT 'Controls feed order',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `views` int(11) NOT NULL DEFAULT 0,
  `clicks` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultations`
--

INSERT INTO `consultations` (`id`, `key`, `title`, `subtitle`, `content`, `cta_text`, `cta_link`, `display_order`, `is_featured`, `is_active`, `is_public`, `views`, `clicks`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'hhh', 'ndddddddddddddd', 'bb', 'bb', 'nn', NULL, 0, 0, 1, 1, 0, 0, 2, 2, '2025-12-18 04:16:14', '2025-12-18 06:13:06');

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `profession` varchar(255) DEFAULT NULL,
  `is_agreed` tinyint(1) NOT NULL DEFAULT 0,
  `source` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'new',
  `membership_token` char(36) DEFAULT NULL,
  `converted_to_member` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enquiries`
--

INSERT INTO `enquiries` (`id`, `name`, `email`, `contact_number`, `profession`, `is_agreed`, `source`, `status`, `membership_token`, `converted_to_member`, `created_at`, `updated_at`) VALUES
(1, 'Krishna Mohan Sharma', 'krishnaflutterdev@gmail.com', '07706868286', 'dsfv', 0, NULL, 'closed', 'cff3b8be-0fb0-4787-b105-8dc85bd05b92', 1, '2025-12-14 08:57:58', '2025-12-15 07:40:45'),
(2, 'Tushar Kumar', 'tusharkumar1701@gmail.com', '7017442051', 'Devops Engineer', 0, NULL, 'closed', 'fee26c31-ddd6-489b-b2a5-08a323a2740d', 0, '2025-12-17 00:23:59', '2025-12-17 06:07:03'),
(3, 'Gaurav', 'tusharkumar1701@gmail.com', '7017442051', 'Student', 0, NULL, 'new', '163dae9e-6380-4faa-9273-c857808e62ba', 0, '2025-12-17 00:25:01', '2025-12-17 06:06:18'),
(4, 'Ankit Kumar', 'ankit@gmail.com', '7017442051', 'Finance', 0, NULL, 'new', NULL, 0, '2025-12-17 00:27:46', '2025-12-17 00:27:46'),
(5, 'Arpit', 'arpitkumar1701@gmail.com', '7017442051', 'Graduate', 0, NULL, 'new', NULL, 0, '2025-12-17 00:37:33', '2025-12-17 00:38:26'),
(6, 'Sachet Chaku', 'chakusachet@gmail.com', '09997480363', 'Web Tester', 1, 'TMN Website', 'new', NULL, 0, '2025-12-17 00:49:35', '2025-12-17 00:49:35');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_type` enum('general','chapter') NOT NULL DEFAULT 'general',
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `organizer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `host_name` varchar(255) DEFAULT NULL,
  `host_contact` varchar(255) DEFAULT NULL,
  `host_email` varchar(255) DEFAULT NULL,
  `venue_name` varchar(255) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `pincode` varchar(15) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `agenda` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `is_online` tinyint(1) NOT NULL DEFAULT 0,
  `meeting_link` varchar(255) DEFAULT NULL,
  `meeting_password` varchar(255) DEFAULT NULL,
  `max_attendees` int(11) DEFAULT NULL,
  `registered_attendees` int(11) NOT NULL DEFAULT 0,
  `status` enum('upcoming','ongoing','completed','cancelled') NOT NULL DEFAULT 'upcoming',
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `banner_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `event_type`, `chapter_id`, `title`, `slug`, `description`, `organizer_id`, `host_name`, `host_contact`, `host_email`, `venue_name`, `address_line1`, `address_line2`, `city`, `state`, `country`, `pincode`, `event_date`, `start_time`, `end_time`, `agenda`, `notes`, `is_online`, `meeting_link`, `meeting_password`, `max_attendees`, `registered_attendees`, `status`, `is_public`, `is_featured`, `banner_image`, `created_at`, `updated_at`) VALUES
(2, 'general', NULL, 'TMN Monthly Business Networking Meet – April 2025', 'tmn-monthly-business-networking-meet-april-2025-e0G5q', 'The TMN Monthly Business Networking Meet brings together chapter members and invited guests to build strong professional relationships, exchange referrals, and explore collaboration opportunities. The session includes member introductions, success stories, and open networking.', 2, 'Krishna Mohan Sharma', '9876543210', 'krishnaflutterdev@gmail.com', 'The Grand Plaza Conference Hall', '3rd Floor, Grand Plaza Building', '3rd Floor, Grand Plaza Building', 'Near City Centre Mall', 'New Delhi', 'India', '274407', '2025-12-17', '02:24:00', '02:24:00', NULL, NULL, 0, NULL, NULL, NULL, 0, 'upcoming', 1, 0, 'events/95ZDE0PW6n60eHWyhexBfB7VORxZGzyWp0tMzlQu.jpg', '2025-12-16 13:24:13', '2025-12-17 06:01:12'),
(3, 'general', 3, 'trade fair 2025', 'trade-fair-2025-F6dn8', 'Bharat Mandapam, located at Pragati Maidan, New Delhi, is a premier convention and exhibition centre equipped with modern facilities, large exhibition spaces, and excellent connectivity—ideal for trade fairs, expos, and international events.', 2, 'Tushar Kumar', '7017442051', 'tusharkumar1701@gmail.com', 'Bharat Madapam Gate no.4, Hall no.1', 'New Delhi', 'New Delhi', 'DELHI', 'UTTAR PRADESH', 'India', '110001', '2025-12-19', '09:00:00', '18:00:00', NULL, NULL, 0, NULL, NULL, NULL, 0, 'upcoming', 1, 0, 'events/XpTA8m6jTTjMIin0dWkg25pEkSdMoOGBuNUbGw1h.jpg', '2025-12-17 00:52:13', '2025-12-17 05:47:43'),
(6, 'general', 4, 'General Meetup', 'general-meetup-yIsnN', 'Placement drives at DVSGI are organized recruitment programs where reputed companies visit the campus to assess and hire eligible students, providing them with valuable career opportunities and industry exposure.', 2, 'Arpit Kumar', '7017442051', 'tusharkumar1701@gmail.com', 'DVSGI', 'Delhi - Haridwar Highway', 'Near Partapur By Pass, Merrut', 'Merrut', 'Uttar Pradesh', 'India', '250103', '2025-12-18', '09:00:00', '18:00:00', NULL, NULL, 0, NULL, NULL, NULL, 0, 'upcoming', 1, 0, 'events/rzKmh0TksZLqAwsYC4Q0osO1OzOZtzXETypfWBcB.jpg', '2025-12-17 05:45:19', '2025-12-17 05:45:44');

-- --------------------------------------------------------

--
-- Table structure for table `event_attendances`
--

CREATE TABLE `event_attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('present','absent','late') NOT NULL DEFAULT 'absent',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_attendances`
--

INSERT INTO `event_attendances` (`id`, `event_id`, `member_id`, `status`, `created_at`, `updated_at`) VALUES
(9, 3, 2, 'absent', '2025-12-17 01:31:56', '2025-12-17 01:31:56'),
(10, 3, 3, 'present', '2025-12-17 01:31:56', '2025-12-17 01:31:56'),
(11, 3, 17, 'absent', '2025-12-17 01:31:56', '2025-12-17 01:31:56'),
(12, 3, 1, 'absent', '2025-12-17 01:31:56', '2025-12-17 01:31:56');

-- --------------------------------------------------------

--
-- Table structure for table `event_invitations`
--

CREATE TABLE `event_invitations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `inviter_id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `guest_name` varchar(255) NOT NULL,
  `guest_email` varchar(255) DEFAULT NULL,
  `guest_phone` varchar(255) DEFAULT NULL,
  `profession` varchar(255) DEFAULT NULL,
  `status` enum('invited','accepted','attended','declined') NOT NULL DEFAULT 'invited',
  `converted_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_invitations`
--

INSERT INTO `event_invitations` (`id`, `inviter_id`, `event_id`, `guest_name`, `guest_email`, `guest_phone`, `profession`, `status`, `converted_user_id`, `created_at`, `updated_at`) VALUES
(4, 3, 3, 'Rohit Shrivastav', 'rohitshrivastava123@gmail.com', '9965039954', 'Chief Executive Officer', 'attended', NULL, '2025-12-17 01:04:48', '2025-12-17 01:24:50'),
(7, 3, 2, 'Nitin Joshi', 'nitinjoshi123@gmail.com', '9550463498', 'Executive Director', 'attended', NULL, '2025-12-17 04:10:53', '2025-12-17 04:11:12'),
(8, 3, 6, 'Raman Mehra', 'ramanmehra12@gmail.com', '9945005066', 'Website Developer', 'invited', NULL, '2025-12-17 06:40:48', '2025-12-17 06:40:48'),
(9, 3, 2, 'Nitin Mehra', 'nitinmehra123@gmail.com', '9945003209', 'Digital Marketing', 'invited', NULL, '2025-12-17 06:43:40', '2025-12-17 06:43:40');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insights`
--

CREATE TABLE `insights` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` text DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `insights`
--

INSERT INTO `insights` (`id`, `title`, `slug`, `short_description`, `description`, `image`, `category`, `author_name`, `publish_date`, `status`, `created_at`, `updated_at`) VALUES
(2, 'DVSGI Annual Fest & Campus Get-Together', 'dvsgi-annual-fest-campus-get-together', 'The DVSGI Annual Fest is a lively campus get-together celebrating culture, talent, creativity, and student unity through performances, competitions, and fun activities.', 'The Annual Fest & Get-Together at DVSGI (Dewan V.S. Group of Institutions) is one of the most awaited campus events, bringing together students, faculty, and staff in a vibrant and energetic atmosphere. The fest features cultural performances, music, dance, games, competitions, and interactive sessions that encourage creativity, teamwork, and leadership.\r\n\r\nThis celebration provides students with a platform to showcase their talents, build confidence, and create lasting memories while strengthening bonds across departments. The event reflects DVSGI’s commitment to holistic education and a positive campus culture beyond academics.', 'insights/Ti2vdzvnFGja6dBeCEqDbL6XFT4GeYYCeKgMBYk4.jpg', 'Campus Event / Annual Fest / Student Activity', 'DVSGI', '2025-12-16', 'draft', '2025-12-17 01:34:17', '2025-12-17 05:57:07'),
(3, 'Trade Fair 2025', 'trade-fair-2025', 'Bharat Mandapam, located at Pragati Maidan, New Delhi, is a premier convention and exhibition centre equipped with modern facilities, large exhibition spaces, and excellent connectivity—ideal for trade fairs, expos, and international events.', 'Bharat Mandapam at Pragati Maidan, New Delhi, is a state-of-the-art convention and exhibition centre. Featuring expansive exhibition halls, modern facilities, and excellent connectivity, it serves as an ideal venue for trade fairs, expos, and international events.', 'insights/UU3yTmNXyT9L4UKu7dfAvXJrT1uM8qGPAaObNbIG.jpg', 'Convention & Exhibition Centre / Event Venue / Trade Fair Venue', 'Enigma Exhibition pvt ltd', '2025-12-15', 'archived', '2025-12-17 01:38:21', '2025-12-17 05:56:46');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meetups`
--

CREATE TABLE `meetups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `tagline` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `timezone` varchar(255) NOT NULL DEFAULT 'Asia/Kolkata',
  `venue_name` varchar(255) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'India',
  `pincode` varchar(10) DEFAULT NULL,
  `google_map_link` varchar(255) DEFAULT NULL,
  `max_capacity` int(11) DEFAULT NULL COMMENT 'Maximum attendees allowed',
  `registered_count` int(11) NOT NULL DEFAULT 0,
  `is_registration_open` tinyint(1) NOT NULL DEFAULT 1,
  `registration_link` varchar(255) DEFAULT NULL,
  `organizer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `organizer_name` varchar(255) DEFAULT NULL,
  `organizer_designation` varchar(255) DEFAULT NULL,
  `organizer_phone` varchar(255) DEFAULT NULL,
  `organizer_email` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `gallery` varchar(255) DEFAULT NULL,
  `brochure` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL COMMENT 'e.g. Networking, Workshop, Seminar',
  `theme` varchar(255) DEFAULT NULL,
  `topics` varchar(255) DEFAULT NULL,
  `status` enum('draft','upcoming','ongoing','completed','cancelled') NOT NULL DEFAULT 'upcoming',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `views` int(11) NOT NULL DEFAULT 0,
  `registrations` int(11) NOT NULL DEFAULT 0,
  `check_ins` int(11) NOT NULL DEFAULT 0,
  `feedback_count` int(11) NOT NULL DEFAULT 0,
  `average_rating` decimal(3,2) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meetups`
--

INSERT INTO `meetups` (`id`, `title`, `slug`, `tagline`, `short_description`, `description`, `event_date`, `start_time`, `end_time`, `timezone`, `venue_name`, `address_line1`, `address_line2`, `city`, `state`, `country`, `pincode`, `google_map_link`, `max_capacity`, `registered_count`, `is_registration_open`, `registration_link`, `organizer_id`, `organizer_name`, `organizer_designation`, `organizer_phone`, `organizer_email`, `banner`, `thumbnail`, `gallery`, `brochure`, `category`, `theme`, `topics`, `status`, `is_featured`, `is_public`, `is_active`, `views`, `registrations`, `check_ins`, `feedback_count`, `average_rating`, `meta_title`, `meta_description`, `meta_keywords`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(2, 'Annual Fest', 'annual-fest', NULL, 'DVSGI Annual Fest is a vibrant celebration of talent, creativity, and campus life. It brings together students, faculty, and guests for a series of cultural, technical, and recreational events, fostering teamwork, innovation, and a sense of community within the campus.', 'Here’s a long, detailed description:\r\n\r\n**DVSGI Annual Fest** is the highlight of the academic year, celebrating the spirit, talent, and creativity of the campus community. The fest features a diverse lineup of events, including cultural performances, technical competitions, workshops, and recreational activities. It provides students with a platform to showcase their skills, explore new interests, and engage in teamwork and leadership. With participation from faculty, students, and guests, the fest fosters innovation, collaboration, and a sense of belonging, making it a memorable and enriching experience for everyone on campus.', NULL, NULL, NULL, 'Asia/Kolkata', 'DVSGI Emraled Hall', NULL, NULL, 'Merrut', NULL, 'India', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, NULL, NULL, NULL, 'meetups/banners/9FVou5QSus44YteiKNGqxVin3MmhBxPmOKNMNpz1.jpg', 'meetups/thumbnails/NTyye4iqHTzvnkw6ZZt0DGKBFF8SmdPrqSscNpbn.jpg', NULL, NULL, NULL, NULL, NULL, 'upcoming', 0, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 01:43:57', '2025-12-17 05:55:23');

-- --------------------------------------------------------

--
-- Table structure for table `member_admin_data`
--

CREATE TABLE `member_admin_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','inactive','visitor','alumni') NOT NULL DEFAULT 'active',
  `payment_status` enum('paid','unpaid','pending') NOT NULL DEFAULT 'pending',
  `last_updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `referral_conversion_rate` double DEFAULT NULL,
  `top_referral_partners` varchar(255) DEFAULT NULL,
  `avg_business_value_per_referral` decimal(10,2) DEFAULT NULL,
  `member_engagement_score` double DEFAULT NULL,
  `chapter_impact_rank` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_admin_data`
--

INSERT INTO `member_admin_data` (`id`, `user_id`, `status`, `payment_status`, `last_updated_by`, `remarks`, `referral_conversion_rate`, `top_referral_partners`, `avg_business_value_per_referral`, `member_engagement_score`, `chapter_impact_rank`, `created_at`, `updated_at`) VALUES
(10, 17, 'active', 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-14 10:16:59', '2025-12-14 10:21:12');

-- --------------------------------------------------------

--
-- Table structure for table `member_awards`
--

CREATE TABLE `member_awards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `member_meeting_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `award_type` enum('performance','leadership','referral','training','visitor','support','special','milestone','other') NOT NULL DEFAULT 'other',
  `description` text DEFAULT NULL,
  `month` varchar(255) DEFAULT NULL,
  `year` year(4) DEFAULT NULL,
  `business_value` decimal(12,2) DEFAULT NULL,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `certificate_file` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'approved',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_awards`
--

INSERT INTO `member_awards` (`id`, `member_id`, `chapter_id`, `member_meeting_id`, `event_id`, `title`, `award_type`, `description`, `month`, `year`, `business_value`, `points`, `certificate_file`, `status`, `approved_by`, `approved_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 3, 2, NULL, NULL, 'Winner', 'leadership', 'ok', NULL, '2025', 5000.00, 400, NULL, 'approved', NULL, NULL, 17, '2025-12-15 02:13:04', '2025-12-15 02:13:04'),
(2, 3, 2, NULL, NULL, 'ok', 'training', 'ok', 'Nov', '2025', 5000.00, 50, NULL, 'approved', NULL, NULL, 17, '2025-12-15 02:17:40', '2025-12-15 02:17:40');

-- --------------------------------------------------------

--
-- Table structure for table `member_basic_infos`
--

CREATE TABLE `member_basic_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `contact_mobile` varchar(255) DEFAULT NULL,
  `contact_whatsapp` varchar(255) DEFAULT NULL,
  `contact_office` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `social_links` varchar(255) DEFAULT NULL,
  `bni_chapter_name` varchar(255) DEFAULT NULL,
  `bni_chapter_role` varchar(255) DEFAULT NULL,
  `membership_id` varchar(255) DEFAULT NULL,
  `date_joined` date DEFAULT NULL,
  `membership_renewal_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_basic_infos`
--

INSERT INTO `member_basic_infos` (`id`, `user_id`, `full_name`, `gender`, `date_of_birth`, `photo`, `contact_mobile`, `contact_whatsapp`, `contact_office`, `email`, `linkedin`, `social_links`, `bni_chapter_name`, `bni_chapter_role`, `membership_id`, `date_joined`, `membership_renewal_date`, `created_at`, `updated_at`) VALUES
(13, 17, 'Krishna Mohan Sharma', 'male', '2025-12-16', 'member_photos/ZHuPsZHBI6nMCzdlPnWPsctSV49j5HhlWrLBVXl8.png', '07706868286', NULL, NULL, 'krishnaflutterdev@gmail.com', NULL, NULL, NULL, NULL, 'TMN-HKRBBP', '2025-12-14', NULL, '2025-12-14 10:16:59', '2025-12-14 10:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `member_brandings`
--

CREATE TABLE `member_brandings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `branding_type` enum('article','story','video_shoot','podcast','pr_activity','media_release','magazine_feature','award_mention','social_campaign','other') NOT NULL DEFAULT 'article',
  `title` varchar(255) DEFAULT NULL,
  `headline` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `theme` varchar(255) DEFAULT NULL COMMENT 'e.g. Entrepreneurship, Growth, Impact',
  `activity_date` date DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL COMMENT 'e.g. 2 days, 3 hours',
  `location` varchar(255) DEFAULT NULL,
  `collaborators` varchar(255) DEFAULT NULL COMMENT 'Other members, brands, or organizations involved',
  `sponsor_name` varchar(255) DEFAULT NULL,
  `agency_name` varchar(255) DEFAULT NULL COMMENT 'PR/Media agency that executed it',
  `media_platform` varchar(255) DEFAULT NULL COMMENT 'e.g. YouTube, Instagram, Times of India',
  `media_link` varchar(255) DEFAULT NULL COMMENT 'Direct link to published media or video',
  `media_type` varchar(255) DEFAULT NULL COMMENT 'video, article, image, pdf, podcast',
  `proof_document` varchar(255) DEFAULT NULL,
  `thumbnail_image` varchar(255) DEFAULT NULL,
  `reach_count` int(11) DEFAULT NULL COMMENT 'Estimated number of viewers/readers',
  `engagement_count` int(11) DEFAULT NULL COMMENT 'Likes, shares, comments, reactions',
  `views_count` int(11) DEFAULT NULL,
  `downloads_count` int(11) DEFAULT NULL,
  `estimated_value` decimal(12,2) DEFAULT NULL COMMENT 'PR or Media value in INR',
  `media_mentions` int(11) DEFAULT NULL COMMENT 'Times TMN or Member was mentioned',
  `featured_by_tmn` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Featured by TMN on official channels',
  `publication_name` varchar(255) DEFAULT NULL,
  `journalist_name` varchar(255) DEFAULT NULL,
  `press_contact_email` varchar(255) DEFAULT NULL,
  `press_contact_phone` varchar(255) DEFAULT NULL,
  `video_length` varchar(255) DEFAULT NULL COMMENT 'Duration e.g. 5 min 30 sec',
  `episode_number` int(11) DEFAULT NULL,
  `series_name` varchar(255) DEFAULT NULL,
  `key_highlights` text DEFAULT NULL,
  `member_quote` text DEFAULT NULL,
  `resulting_leads` varchar(255) DEFAULT NULL COMMENT 'Business or referral leads generated',
  `followup_action` text DEFAULT NULL,
  `status` enum('draft','submitted','under_review','approved','rejected') NOT NULL DEFAULT 'submitted',
  `review_notes` text DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_brandings`
--

INSERT INTO `member_brandings` (`id`, `member_id`, `chapter_id`, `event_id`, `branding_type`, `title`, `headline`, `description`, `theme`, `activity_date`, `duration`, `location`, `collaborators`, `sponsor_name`, `agency_name`, `media_platform`, `media_link`, `media_type`, `proof_document`, `thumbnail_image`, `reach_count`, `engagement_count`, `views_count`, `downloads_count`, `estimated_value`, `media_mentions`, `featured_by_tmn`, `publication_name`, `journalist_name`, `press_contact_email`, `press_contact_phone`, `video_length`, `episode_number`, `series_name`, `key_highlights`, `member_quote`, `resulting_leads`, `followup_action`, `status`, `review_notes`, `approved_by`, `approved_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 3, 2, NULL, 'article', 'xx', 'xxxx', 'xx', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'xx', 'xx', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'submitted', NULL, NULL, NULL, 3, '2025-12-18 06:25:20', '2025-12-18 06:25:20'),
(2, 3, 2, NULL, 'article', 'ww', 'www', 'ww', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ww', 'ww', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'submitted', NULL, NULL, NULL, 3, '2025-12-18 06:25:41', '2025-12-18 06:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `member_business_infos`
--

CREATE TABLE `member_business_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `company_logo` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `business_type` varchar(255) DEFAULT NULL,
  `business_description` text DEFAULT NULL,
  `office_address` text DEFAULT NULL,
  `website_url` varchar(255) DEFAULT NULL,
  `years_in_business` int(11) DEFAULT NULL,
  `target_clients` text DEFAULT NULL,
  `usp` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_business_infos`
--

INSERT INTO `member_business_infos` (`id`, `user_id`, `company_name`, `company_logo`, `industry`, `business_type`, `business_description`, `office_address`, `website_url`, `years_in_business`, `target_clients`, `usp`, `created_at`, `updated_at`) VALUES
(13, 17, 'ENIGMA TECH SOLUTIONS', NULL, NULL, NULL, 'ok', NULL, 'www.unbaiq.com', NULL, NULL, NULL, '2025-12-14 10:16:59', '2025-12-14 10:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `member_csrs`
--

CREATE TABLE `member_csrs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `csr_title` varchar(255) NOT NULL,
  `csr_description` text DEFAULT NULL,
  `csr_type` enum('donation','charity','volunteering','education','environment','health','community_support','women_empowerment','animal_welfare','disaster_relief','other') NOT NULL DEFAULT 'other',
  `amount_spent` decimal(15,2) DEFAULT NULL,
  `volunteer_hours` int(11) DEFAULT NULL,
  `beneficiary_name` varchar(255) DEFAULT NULL,
  `beneficiaries_count` int(11) DEFAULT NULL,
  `csr_date` date DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `proof_document` varchar(255) DEFAULT NULL,
  `proof_photo` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_csrs`
--

INSERT INTO `member_csrs` (`id`, `member_id`, `chapter_id`, `event_id`, `csr_title`, `csr_description`, `csr_type`, `amount_spent`, `volunteer_hours`, `beneficiary_name`, `beneficiaries_count`, `csr_date`, `location`, `proof_document`, `proof_photo`, `status`, `approved_by`, `approved_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 17, 2, NULL, 'ok', 'ok', 'education', 1000.00, 50, NULL, 10, NULL, 'Pune', NULL, NULL, 'pending', NULL, NULL, 17, '2025-12-15 02:38:49', '2025-12-15 02:39:23'),
(2, 3, 2, NULL, 'nn', 'nn', 'donation', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'rejected', NULL, NULL, 3, '2025-12-18 05:19:51', '2025-12-18 06:18:35');

-- --------------------------------------------------------

--
-- Table structure for table `member_investors`
--

CREATE TABLE `member_investors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `investor_name` varchar(255) NOT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `alternate_phone` varchar(20) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `linkedin_profile` varchar(255) DEFAULT NULL,
  `investment_focus` varchar(255) DEFAULT NULL,
  `investment_capacity` decimal(15,2) DEFAULT NULL,
  `invested_value` decimal(15,2) DEFAULT NULL,
  `preferred_stage` varchar(255) DEFAULT NULL,
  `preferred_ticket_size` varchar(255) DEFAULT NULL,
  `years_of_experience` int(11) DEFAULT NULL,
  `relationship_type` enum('personal','professional','referral') NOT NULL DEFAULT 'professional',
  `referral_source` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('potential','active','inactive') NOT NULL DEFAULT 'potential',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_investors`
--

INSERT INTO `member_investors` (`id`, `member_id`, `chapter_id`, `investor_name`, `designation`, `company_name`, `email`, `phone`, `alternate_phone`, `city`, `state`, `country`, `linkedin_profile`, `investment_focus`, `investment_capacity`, `invested_value`, `preferred_stage`, `preferred_ticket_size`, `years_of_experience`, `relationship_type`, `referral_source`, `notes`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 17, 2, 'Krishna', NULL, 'ENIGMA TECH SOLUTIONS', 'krishnaflutterdev@gmail.com', '08707049371', NULL, NULL, NULL, NULL, NULL, 'OKK', 50000.00, NULL, NULL, NULL, NULL, 'professional', NULL, NULL, 'active', 17, '2025-12-15 02:26:37', '2025-12-15 02:26:50'),
(2, 3, 2, 'Krishna Sharma', NULL, 'UnbaiqMELLC', 'krishnasharma@gmail.com', '9994500945', NULL, 'Ghaziabad', NULL, NULL, NULL, 'Technology', 80000.00, NULL, NULL, NULL, NULL, 'professional', NULL, 'Investing for technology related business growth.', 'active', 3, '2025-12-17 05:19:26', '2025-12-17 05:47:02'),
(3, 3, 2, 'Nitin Mohan', NULL, 'UnbaiqMELLC', 'nitinmohan@gmail.com', '9965004300', NULL, 'New Delhi', NULL, NULL, NULL, 'Technology', 25000.00, NULL, NULL, NULL, NULL, 'professional', NULL, 'Improving the revenue generation through technology', 'inactive', 3, '2025-12-17 05:58:30', '2025-12-17 05:58:30');

-- --------------------------------------------------------

--
-- Table structure for table `member_meetings`
--

CREATE TABLE `member_meetings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `meeting_type` enum('1to1','cluster') NOT NULL DEFAULT '1to1',
  `title` varchar(255) DEFAULT NULL,
  `agenda` text DEFAULT NULL,
  `meeting_date` date NOT NULL,
  `meeting_time` time DEFAULT NULL,
  `venue` varchar(255) DEFAULT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `key_discussion_points` text DEFAULT NULL,
  `outcomes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_meetings`
--

INSERT INTO `member_meetings` (`id`, `created_by`, `meeting_type`, `title`, `agenda`, `meeting_date`, `meeting_time`, `venue`, `chapter_id`, `key_discussion_points`, `outcomes`, `created_at`, `updated_at`) VALUES
(1, 17, 'cluster', 'Software', 'OK', '2025-12-15', '12:37:00', 'Noida', 2, NULL, NULL, '2025-12-15 01:42:29', '2025-12-15 01:42:29'),
(2, 17, '1to1', 'ok', 'ok', '2025-12-10', '14:42:00', 'Noida', 2, NULL, NULL, '2025-12-15 01:42:58', '2025-12-15 01:42:58'),
(3, 3, '1to1', 'Business Growth discussion', 'Discussion will be taken place as to increase business growth and improve the revenue generation of  the preferred business.', '2025-12-18', '17:00:00', 'Online', 2, NULL, NULL, '2025-12-17 04:18:55', '2025-12-17 04:18:55'),
(4, 3, '1to1', 'Business tycoons', 'People who have become an asset in business known as business tycoons will be providing much needed information about business generation.', '2025-12-15', '18:25:00', 'Faridabad', 2, NULL, NULL, '2025-12-17 04:24:45', '2025-12-17 04:24:45'),
(5, 3, 'cluster', 'Lead generation', 'Under this we will be covering one of the most important topics of revenue generation that is, lead generation.', '2025-12-20', '18:30:00', 'New Delhi', 2, NULL, NULL, '2025-12-17 04:31:03', '2025-12-17 04:31:03');

-- --------------------------------------------------------

--
-- Table structure for table `member_meeting_participants`
--

CREATE TABLE `member_meeting_participants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_meeting_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `attended` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_meeting_participants`
--

INSERT INTO `member_meeting_participants` (`id`, `member_meeting_id`, `user_id`, `attended`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 1, '2025-12-15 01:42:29', '2025-12-15 01:42:29'),
(2, 2, 3, 1, '2025-12-15 01:42:58', '2025-12-15 01:42:58'),
(3, 3, 17, 1, '2025-12-17 04:18:55', '2025-12-17 04:18:55'),
(4, 4, 17, 1, '2025-12-17 04:24:45', '2025-12-17 04:24:45'),
(5, 5, 17, 1, '2025-12-17 04:31:03', '2025-12-17 04:31:03');

-- --------------------------------------------------------

--
-- Table structure for table `member_networking_data`
--

CREATE TABLE `member_networking_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `referrals_given` int(11) NOT NULL DEFAULT 0,
  `referrals_received` int(11) NOT NULL DEFAULT 0,
  `closed_business_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `one_to_one_meetings` int(11) NOT NULL DEFAULT 0,
  `testimonials_given` int(11) NOT NULL DEFAULT 0,
  `testimonials_received` int(11) NOT NULL DEFAULT 0,
  `visitor_invites` int(11) NOT NULL DEFAULT 0,
  `substitute_attendance` int(11) NOT NULL DEFAULT 0,
  `weekly_attendance` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_networking_data`
--

INSERT INTO `member_networking_data` (`id`, `user_id`, `referrals_given`, `referrals_received`, `closed_business_value`, `one_to_one_meetings`, `testimonials_given`, `testimonials_received`, `visitor_invites`, `substitute_attendance`, `weekly_attendance`, `created_at`, `updated_at`) VALUES
(13, 17, 0, 0, 0.00, 0, 0, 0, 0, 0, 0, '2025-12-14 10:16:59', '2025-12-14 10:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `member_recognitions`
--

CREATE TABLE `member_recognitions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `member_id` bigint(20) UNSIGNED NOT NULL,
  `given_by` bigint(20) UNSIGNED DEFAULT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL,
  `member_meeting_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `category` enum('referral','thank_you','visitor','leadership','training','testimony','support','milestone','other') NOT NULL DEFAULT 'other',
  `description` text DEFAULT NULL,
  `evidence_file` varchar(255) DEFAULT NULL,
  `recognized_on` date NOT NULL DEFAULT '2025-12-15',
  `business_value` decimal(12,2) DEFAULT NULL,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'approved',
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_recognitions`
--

INSERT INTO `member_recognitions` (`id`, `member_id`, `given_by`, `chapter_id`, `member_meeting_id`, `title`, `category`, `description`, `evidence_file`, `recognized_on`, `business_value`, `points`, `status`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 3, 17, 2, NULL, 'TOP', 'training', 'ok', NULL, '2025-12-15', 50000.00, 6, 'approved', NULL, NULL, '2025-12-15 01:58:21', '2025-12-15 01:58:21'),
(2, 17, 3, 2, NULL, 'Most honoured', 'visitor', 'He has came out as the most honoured person of the company.', 'recognitions/qH7WFE7pz59rs0dFPwb9oB5GBX9eW6T9GCa8stPF.jpg', '2025-12-17', 40000.00, 10, 'approved', NULL, NULL, '2025-12-17 04:56:20', '2025-12-17 04:58:43');

-- --------------------------------------------------------

--
-- Table structure for table `member_relationship_intelligence`
--

CREATE TABLE `member_relationship_intelligence` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `connection_strength` enum('close','moderate','new') DEFAULT NULL,
  `collaboration_history` text DEFAULT NULL,
  `follow_up_notes` text DEFAULT NULL,
  `preferred_communication` enum('call','whatsapp','email') DEFAULT NULL,
  `interests` text DEFAULT NULL,
  `key_date_birthday` date DEFAULT NULL,
  `key_date_anniversary` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member_relationship_intelligences`
--

CREATE TABLE `member_relationship_intelligences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `connection_strength` varchar(255) DEFAULT NULL,
  `collaboration_history` text DEFAULT NULL,
  `follow_up_notes` text DEFAULT NULL,
  `preferred_communication` varchar(255) DEFAULT NULL,
  `interests` varchar(255) DEFAULT NULL,
  `key_date_birthday` date DEFAULT NULL,
  `key_date_anniversary` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_relationship_intelligences`
--

INSERT INTO `member_relationship_intelligences` (`id`, `user_id`, `connection_strength`, `collaboration_history`, `follow_up_notes`, `preferred_communication`, `interests`, `key_date_birthday`, `key_date_anniversary`, `created_at`, `updated_at`) VALUES
(12, 17, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-14 10:16:59', '2025-12-14 10:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `member_supporting_data`
--

CREATE TABLE `member_supporting_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `business_cards` varchar(255) DEFAULT NULL,
  `profile_sheet` varchar(255) DEFAULT NULL,
  `presentation_schedule` varchar(255) DEFAULT NULL,
  `recent_training` varchar(255) DEFAULT NULL,
  `awards` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `member_supporting_data`
--

INSERT INTO `member_supporting_data` (`id`, `user_id`, `business_cards`, `profile_sheet`, `presentation_schedule`, `recent_training`, `awards`, `created_at`, `updated_at`) VALUES
(12, 17, NULL, NULL, NULL, NULL, NULL, '2025-12-14 10:16:59', '2025-12-14 10:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_14_053053_create_member_basic_infos_table', 2),
(5, '2025_12_14_053103_create_member_business_infos_table', 2),
(6, '2025_12_14_053110_create_member_networking_data_table', 2),
(7, '2025_12_14_053120_create_member_relationship_intelligence_table', 2),
(8, '2025_12_14_053131_create_member_supporting_data_table', 2),
(9, '2025_12_14_053139_create_member_admin_data_table', 2),
(12, '2025_12_14_130543_create_enquiries_table', 3),
(13, '2025_12_14_144638_create_member_relationship_intelligences_table', 4),
(14, '2025_12_14_155617_create_chapters_table', 5),
(15, '2025_12_14_164242_add_chapter_id_to_users_table', 6),
(16, '2025_12_14_170127_create_events_table', 7),
(17, '2025_12_14_175200_event_attendances', 8),
(18, '2025_12_14_190807_create_event_invitations_table', 9),
(19, '2025_12_15_060335_create_business_give_takes_table', 10),
(21, '2025_12_15_062931_create_member_meetings_table', 11),
(22, '2025_12_15_071529_create_member_recognitions_table', 12),
(23, '2025_12_15_072913_create_member_awards_table', 13),
(24, '2025_12_15_074908_create_member_investors_table', 14),
(25, '2025_12_15_080003_create_member_csrs_table', 15),
(26, '2025_12_15_081959_create_member_brandings_table', 16),
(27, '2025_12_15_154759_create_insights_table', 17),
(28, '2025_12_15_161343_create_stories_table', 18),
(29, '2025_12_15_162225_create_articles_table', 19),
(30, '2025_12_15_163222_create_meetups_table', 20),
(33, '2025_12_15_165242_create_partners_table', 23),
(34, '2025_12_15_165828_create_sponsors_table', 24),
(35, '2025_12_15_164644_create_advisories_table', 25),
(36, '2025_12_15_163951_create_consultations_table', 26),
(37, '2025_12_17_123858_add_city_state_country_to_chapters_table', 27);

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `about` text DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `alternate_phone` varchar(20) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'India',
  `pincode` varchar(10) DEFAULT NULL,
  `partner_type` enum('strategic','sponsor','vendor','associate','technology') NOT NULL DEFAULT 'associate',
  `level` enum('platinum','gold','silver','bronze') NOT NULL DEFAULT 'silver',
  `partnership_duration` varchar(255) DEFAULT NULL COMMENT 'e.g. 1 Year, 3 Months',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `gallery` varchar(255) DEFAULT NULL,
  `brochure` varchar(255) DEFAULT NULL,
  `profile_link` varchar(255) DEFAULT NULL,
  `promo_video` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('pending','approved','rejected','expired') NOT NULL DEFAULT 'approved',
  `views` int(11) NOT NULL DEFAULT 0,
  `clicks` int(11) NOT NULL DEFAULT 0,
  `inquiries` int(11) NOT NULL DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `partners`
--

INSERT INTO `partners` (`id`, `name`, `slug`, `company_name`, `industry`, `designation`, `about`, `email`, `phone`, `alternate_phone`, `website`, `linkedin`, `facebook`, `instagram`, `address_line1`, `address_line2`, `city`, `state`, `country`, `pincode`, `partner_type`, `level`, `partnership_duration`, `start_date`, `end_date`, `logo`, `banner`, `gallery`, `brochure`, `profile_link`, `promo_video`, `is_featured`, `is_active`, `status`, `views`, `clicks`, `inquiries`, `meta_title`, `meta_description`, `meta_keywords`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 'Bubble Wrap', 'bubble-wrap', 'Shri Shyam JI Traders', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'India', NULL, 'strategic', 'platinum', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 'approved', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 04:04:10', '2025-12-17 05:18:54'),
(2, 'Tushar', 'tushar', 'blinkit', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'India', NULL, 'technology', 'platinum', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 'approved', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 04:04:36', '2025-12-17 04:18:57');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('8w9aepnqsYdxuZmBV9AJO1hkv2c4kx9jGwxNpCTJ', 2, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR1AwRjVmelRnT3RxVDhCR3RzWVN2bXpZVmRaamdrdzQ0S3huWHdEcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwNSI7czo1OiJyb3V0ZSI7czoxMDoidXNlci5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7fQ==', 1765916584);

-- --------------------------------------------------------

--
-- Table structure for table `sponsors`
--

CREATE TABLE `sponsors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `about` text DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `alternate_phone` varchar(20) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `address_line1` varchar(255) DEFAULT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'India',
  `pincode` varchar(10) DEFAULT NULL,
  `sponsorship_level` enum('platinum','gold','silver','bronze') NOT NULL DEFAULT 'silver',
  `sponsor_type` enum('event','chapter','network','brand') NOT NULL DEFAULT 'event',
  `duration` varchar(255) DEFAULT NULL COMMENT 'e.g. 3 Months, 1 Year',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `auto_renew` tinyint(1) NOT NULL DEFAULT 0,
  `logo` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `video_link` varchar(255) DEFAULT NULL,
  `brochure` varchar(255) DEFAULT NULL,
  `gallery` varchar(255) DEFAULT NULL,
  `profile_link` varchar(255) DEFAULT NULL,
  `promo_video` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('pending','approved','rejected','expired') NOT NULL DEFAULT 'approved',
  `views` int(11) NOT NULL DEFAULT 0,
  `clicks` int(11) NOT NULL DEFAULT 0,
  `leads` int(11) NOT NULL DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sponsors`
--

INSERT INTO `sponsors` (`id`, `name`, `slug`, `company_name`, `industry`, `designation`, `about`, `email`, `phone`, `alternate_phone`, `website`, `linkedin`, `facebook`, `instagram`, `address_line1`, `address_line2`, `city`, `state`, `country`, `pincode`, `sponsorship_level`, `sponsor_type`, `duration`, `start_date`, `end_date`, `auto_renew`, `logo`, `banner`, `video_link`, `brochure`, `gallery`, `profile_link`, `promo_video`, `is_featured`, `is_active`, `status`, `views`, `clicks`, `leads`, `meta_title`, `meta_description`, `meta_keywords`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 'Tushar', 'tushar', 'ENIGMA TECH SOLUTIONS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'India', NULL, 'platinum', 'brand', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 'pending', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-17 04:07:57', '2025-12-17 05:18:00');

-- --------------------------------------------------------

--
-- Table structure for table `stories`
--

CREATE TABLE `stories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `short_description` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `gallery` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `author_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author_name` varchar(255) DEFAULT NULL,
  `author_designation` varchar(255) DEFAULT NULL,
  `author_company` varchar(255) DEFAULT NULL,
  `chapter_name` varchar(255) DEFAULT NULL,
  `chapter_city` varchar(255) DEFAULT NULL,
  `business_generated` decimal(15,2) DEFAULT NULL COMMENT 'Value of business generated in INR',
  `referrals_received` int(11) DEFAULT 0,
  `clients_gained` int(11) DEFAULT 0,
  `team_size_growth` int(11) DEFAULT 0,
  `views` int(11) NOT NULL DEFAULT 0,
  `likes` int(11) NOT NULL DEFAULT 0,
  `shares` int(11) NOT NULL DEFAULT 0,
  `comments_count` int(11) NOT NULL DEFAULT 0,
  `status` enum('draft','review','published','archived') NOT NULL DEFAULT 'draft',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stories`
--

INSERT INTO `stories` (`id`, `title`, `slug`, `subtitle`, `short_description`, `description`, `image`, `banner`, `video_url`, `gallery`, `category`, `industry`, `tags`, `publish_date`, `author_id`, `author_name`, `author_designation`, `author_company`, `chapter_name`, `chapter_city`, `business_generated`, `referrals_received`, `clients_gained`, `team_size_growth`, `views`, `likes`, `shares`, `comments_count`, `status`, `is_featured`, `is_active`, `meta_title`, `meta_description`, `meta_keywords`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(2, 'Trade Fair 2025', 'trade-fair-2025', NULL, 'Bharat Mandapam, located at Pragati Maidan, New Delhi, is a premier convention and exhibition centre equipped with modern facilities, large exhibition spaces, and excellent connectivity—ideal for trade fairs, expos, and international events.', 'Bharat Mandapam at Pragati Maidan, New Delhi, is a state-of-the-art convention and exhibition centre. Featuring expansive exhibition halls, modern facilities, and excellent connectivity, it serves as an ideal venue for trade fairs, expos, and international events.', 'stories/PMsr3ieD3reIP3cZ7fKt0CcGyUaW0PeGg0r80Gto.jpg', 'stories/banners/BuWGXrIYbLDtlzhPAjtrMdG7V1o3VZiEfun1yQ0U.jpg', NULL, NULL, 'Convention & Exhibition', 'Trade', 'Growth', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 'published', 0, 1, NULL, NULL, NULL, NULL, NULL, '2025-12-17 01:39:58', '2025-12-17 06:33:38'),
(3, 'Campus Placement Drive at Dr. KNMIET', 'campus-placement-drive-at-dr-knmiet', NULL, 'Dr. KNMIET successfully hosted a campus placement drive, connecting students with leading companies and creating valuable career opportunities through on-campus recruitment.', 'Dr. K. N. Modi Institute of Engineering & Technology (Dr. KNMIET) organized a well-structured campus placement drive aimed at bridging the gap between academic learning and industry requirements. The event witnessed active participation from reputed companies across various sectors, offering students opportunities for internships and full-time roles.\r\n\r\nStudents from multiple disciplines took part in aptitude tests, technical assessments, group discussions, and personal interviews conducted by company representatives. The placement drive provided students with real-world exposure, helping them understand corporate expectations and recruitment processes.\r\n\r\nThe initiative reflects Dr. KNMIET’s strong commitment to student career development, industry collaboration, and enhancing employability through continuous placement support and skill-oriented training programs.', 'stories/gy7SELwm18PUf8PeXC6orxixjL8RFWXJShXMrnId.jpg', 'stories/banners/ZFqn9Zj6X6UmuGqhZ5ERnWDx81JebOrtxMCsmi3p.jpg', NULL, NULL, 'Placement Drive / Campus Recruitment', 'Software Development', 'campus placement, placement drive, MIET, campus recruitment, student placements, career opportunities, hiring drive, education and placements, job opportunities, college placements, recruitment event, skill development', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 'published', 0, 1, NULL, NULL, NULL, NULL, NULL, '2025-12-17 05:31:53', '2025-12-17 06:32:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` enum('admin','member') NOT NULL DEFAULT 'member',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `chapter_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `chapter_id`) VALUES
(1, 'Super Admin', 'superadmin@tmn.com', 'admin', NULL, '$2y$12$CWZ/UG6G8pdwx1vzUdwmtu6Vz7g5Cz4zeiq71mONxmPV2GnBuMnxi', 'OE95iO6NqO7hNWKpXhmvKeJzMranGwdKSA0KQIlIkM8FSe9QmjGCCBjoy7wr', '2025-12-14 00:11:03', '2025-12-16 11:55:30', NULL),
(2, 'Admin User', 'admin@tmn.com', 'admin', NULL, '$2y$12$9xcmhz4NFH59BycC8IIiCeTJrNAyWROlA0L9W2Uj74a9yDO2DIyzq', NULL, '2025-12-14 00:11:03', '2025-12-16 11:55:31', NULL),
(3, 'Default Member', 'member@tmn.com', 'member', NULL, '$2y$12$eDzP97JeqYEd8bgBiuNiPeqS037LVgXQWKkPSpjEeNWKPJPhbKu0S', '9PovCQbi5LQZvNjJUcvDt5FvFNK7vRKtcFG6dLDrpsCd0aWHP90Ut0ytDyTb', '2025-12-14 00:11:03', '2025-12-16 11:55:31', 2),
(17, 'Krishna Mohan Sharma', 'krishnaflutterdev@gmail.com', 'member', NULL, '$2y$12$drD9BmwdST7bTH.E.433ge655dB378dr5G0RL/vyV5qTrGBSDUY1S', 'cEqevVMbaOkjXho2oQ53yfXOj0XPIFFVHTuD1P9OZ83TiBrpG2brV4hPTwHg', '2025-12-14 10:16:59', '2025-12-15 00:53:08', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advisories`
--
ALTER TABLE `advisories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `advisories_slug_unique` (`slug`),
  ADD KEY `advisories_advisor_id_foreign` (`advisor_id`),
  ADD KEY `advisories_created_by_foreign` (`created_by`),
  ADD KEY `advisories_updated_by_foreign` (`updated_by`),
  ADD KEY `advisories_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `articles_slug_unique` (`slug`),
  ADD KEY `articles_author_id_foreign` (`author_id`),
  ADD KEY `articles_created_by_foreign` (`created_by`),
  ADD KEY `articles_updated_by_foreign` (`updated_by`),
  ADD KEY `articles_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `business_give_takes`
--
ALTER TABLE `business_give_takes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `business_give_takes_giver_id_foreign` (`giver_id`),
  ADD KEY `business_give_takes_taker_id_foreign` (`taker_id`),
  ADD KEY `business_give_takes_chapter_id_foreign` (`chapter_id`),
  ADD KEY `business_give_takes_created_by_foreign` (`created_by`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `chapters`
--
ALTER TABLE `chapters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `chapters_slug_unique` (`slug`),
  ADD UNIQUE KEY `chapters_chapter_code_unique` (`chapter_code`);

--
-- Indexes for table `consultations`
--
ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultations_key_unique` (`key`),
  ADD KEY `consultations_created_by_foreign` (`created_by`),
  ADD KEY `consultations_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `events_slug_unique` (`slug`),
  ADD KEY `events_chapter_id_foreign` (`chapter_id`),
  ADD KEY `events_organizer_id_foreign` (`organizer_id`);

--
-- Indexes for table `event_attendances`
--
ALTER TABLE `event_attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_attendances_event_id_foreign` (`event_id`),
  ADD KEY `event_attendances_member_id_foreign` (`member_id`);

--
-- Indexes for table `event_invitations`
--
ALTER TABLE `event_invitations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_invitations_inviter_id_foreign` (`inviter_id`),
  ADD KEY `event_invitations_event_id_foreign` (`event_id`),
  ADD KEY `event_invitations_converted_user_id_foreign` (`converted_user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `insights`
--
ALTER TABLE `insights`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `insights_slug_unique` (`slug`) USING HASH;

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meetups`
--
ALTER TABLE `meetups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `meetups_slug_unique` (`slug`),
  ADD KEY `meetups_organizer_id_foreign` (`organizer_id`),
  ADD KEY `meetups_created_by_foreign` (`created_by`),
  ADD KEY `meetups_updated_by_foreign` (`updated_by`),
  ADD KEY `meetups_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `member_admin_data`
--
ALTER TABLE `member_admin_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_admin_data_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_awards`
--
ALTER TABLE `member_awards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_awards_member_id_foreign` (`member_id`),
  ADD KEY `member_awards_chapter_id_foreign` (`chapter_id`),
  ADD KEY `member_awards_member_meeting_id_foreign` (`member_meeting_id`),
  ADD KEY `member_awards_event_id_foreign` (`event_id`),
  ADD KEY `member_awards_approved_by_foreign` (`approved_by`),
  ADD KEY `member_awards_created_by_foreign` (`created_by`);

--
-- Indexes for table `member_basic_infos`
--
ALTER TABLE `member_basic_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_basic_infos_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_brandings`
--
ALTER TABLE `member_brandings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_brandings_member_id_foreign` (`member_id`),
  ADD KEY `member_brandings_chapter_id_foreign` (`chapter_id`),
  ADD KEY `member_brandings_event_id_foreign` (`event_id`),
  ADD KEY `member_brandings_approved_by_foreign` (`approved_by`),
  ADD KEY `member_brandings_created_by_foreign` (`created_by`);

--
-- Indexes for table `member_business_infos`
--
ALTER TABLE `member_business_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_business_infos_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_csrs`
--
ALTER TABLE `member_csrs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_csrs_member_id_foreign` (`member_id`),
  ADD KEY `member_csrs_chapter_id_foreign` (`chapter_id`),
  ADD KEY `member_csrs_event_id_foreign` (`event_id`),
  ADD KEY `member_csrs_approved_by_foreign` (`approved_by`),
  ADD KEY `member_csrs_created_by_foreign` (`created_by`);

--
-- Indexes for table `member_investors`
--
ALTER TABLE `member_investors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_investors_member_id_foreign` (`member_id`),
  ADD KEY `member_investors_chapter_id_foreign` (`chapter_id`),
  ADD KEY `member_investors_created_by_foreign` (`created_by`);

--
-- Indexes for table `member_meetings`
--
ALTER TABLE `member_meetings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_meetings_created_by_foreign` (`created_by`),
  ADD KEY `member_meetings_chapter_id_foreign` (`chapter_id`);

--
-- Indexes for table `member_meeting_participants`
--
ALTER TABLE `member_meeting_participants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_meeting_participants_member_meeting_id_foreign` (`member_meeting_id`),
  ADD KEY `member_meeting_participants_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_networking_data`
--
ALTER TABLE `member_networking_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_networking_data_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_recognitions`
--
ALTER TABLE `member_recognitions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_recognitions_member_id_foreign` (`member_id`),
  ADD KEY `member_recognitions_given_by_foreign` (`given_by`),
  ADD KEY `member_recognitions_chapter_id_foreign` (`chapter_id`),
  ADD KEY `member_recognitions_member_meeting_id_foreign` (`member_meeting_id`),
  ADD KEY `member_recognitions_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `member_relationship_intelligence`
--
ALTER TABLE `member_relationship_intelligence`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_relationship_intelligence_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_relationship_intelligences`
--
ALTER TABLE `member_relationship_intelligences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_relationship_intelligences_user_id_foreign` (`user_id`);

--
-- Indexes for table `member_supporting_data`
--
ALTER TABLE `member_supporting_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_supporting_data_user_id_foreign` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `partners_slug_unique` (`slug`),
  ADD KEY `partners_created_by_foreign` (`created_by`),
  ADD KEY `partners_updated_by_foreign` (`updated_by`),
  ADD KEY `partners_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sponsors`
--
ALTER TABLE `sponsors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sponsors_slug_unique` (`slug`),
  ADD KEY `sponsors_created_by_foreign` (`created_by`),
  ADD KEY `sponsors_updated_by_foreign` (`updated_by`),
  ADD KEY `sponsors_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `stories`
--
ALTER TABLE `stories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stories_slug_unique` (`slug`),
  ADD KEY `stories_author_id_foreign` (`author_id`),
  ADD KEY `stories_created_by_foreign` (`created_by`),
  ADD KEY `stories_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_chapter_id_foreign` (`chapter_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `advisories`
--
ALTER TABLE `advisories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `business_give_takes`
--
ALTER TABLE `business_give_takes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `chapters`
--
ALTER TABLE `chapters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `consultations`
--
ALTER TABLE `consultations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `event_attendances`
--
ALTER TABLE `event_attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `event_invitations`
--
ALTER TABLE `event_invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `insights`
--
ALTER TABLE `insights`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meetups`
--
ALTER TABLE `meetups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `member_admin_data`
--
ALTER TABLE `member_admin_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `member_awards`
--
ALTER TABLE `member_awards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `member_basic_infos`
--
ALTER TABLE `member_basic_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `member_brandings`
--
ALTER TABLE `member_brandings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `member_business_infos`
--
ALTER TABLE `member_business_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `member_csrs`
--
ALTER TABLE `member_csrs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `member_investors`
--
ALTER TABLE `member_investors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `member_meetings`
--
ALTER TABLE `member_meetings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `member_meeting_participants`
--
ALTER TABLE `member_meeting_participants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `member_networking_data`
--
ALTER TABLE `member_networking_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `member_recognitions`
--
ALTER TABLE `member_recognitions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `member_relationship_intelligence`
--
ALTER TABLE `member_relationship_intelligence`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `member_relationship_intelligences`
--
ALTER TABLE `member_relationship_intelligences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `member_supporting_data`
--
ALTER TABLE `member_supporting_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sponsors`
--
ALTER TABLE `sponsors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stories`
--
ALTER TABLE `stories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `advisories`
--
ALTER TABLE `advisories`
  ADD CONSTRAINT `advisories_advisor_id_foreign` FOREIGN KEY (`advisor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advisories_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advisories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advisories_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `articles_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `articles_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `articles_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `business_give_takes`
--
ALTER TABLE `business_give_takes`
  ADD CONSTRAINT `business_give_takes_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `business_give_takes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `business_give_takes_giver_id_foreign` FOREIGN KEY (`giver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `business_give_takes_taker_id_foreign` FOREIGN KEY (`taker_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `consultations`
--
ALTER TABLE `consultations`
  ADD CONSTRAINT `consultations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `consultations_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `events_organizer_id_foreign` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `event_attendances`
--
ALTER TABLE `event_attendances`
  ADD CONSTRAINT `event_attendances_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `event_attendances_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `event_invitations`
--
ALTER TABLE `event_invitations`
  ADD CONSTRAINT `event_invitations_converted_user_id_foreign` FOREIGN KEY (`converted_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `event_invitations_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `event_invitations_inviter_id_foreign` FOREIGN KEY (`inviter_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meetups`
--
ALTER TABLE `meetups`
  ADD CONSTRAINT `meetups_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `meetups_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `meetups_organizer_id_foreign` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `meetups_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `member_admin_data`
--
ALTER TABLE `member_admin_data`
  ADD CONSTRAINT `member_admin_data_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_awards`
--
ALTER TABLE `member_awards`
  ADD CONSTRAINT `member_awards_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_awards_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_awards_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_awards_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_awards_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `member_awards_member_meeting_id_foreign` FOREIGN KEY (`member_meeting_id`) REFERENCES `member_meetings` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `member_basic_infos`
--
ALTER TABLE `member_basic_infos`
  ADD CONSTRAINT `member_basic_infos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_brandings`
--
ALTER TABLE `member_brandings`
  ADD CONSTRAINT `member_brandings_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_brandings_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_brandings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_brandings_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_brandings_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_business_infos`
--
ALTER TABLE `member_business_infos`
  ADD CONSTRAINT `member_business_infos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_csrs`
--
ALTER TABLE `member_csrs`
  ADD CONSTRAINT `member_csrs_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_csrs_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_csrs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `member_csrs_event_id_foreign` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_csrs_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_investors`
--
ALTER TABLE `member_investors`
  ADD CONSTRAINT `member_investors_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_investors_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `member_investors_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_meetings`
--
ALTER TABLE `member_meetings`
  ADD CONSTRAINT `member_meetings_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_meetings_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_meeting_participants`
--
ALTER TABLE `member_meeting_participants`
  ADD CONSTRAINT `member_meeting_participants_member_meeting_id_foreign` FOREIGN KEY (`member_meeting_id`) REFERENCES `member_meetings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `member_meeting_participants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_networking_data`
--
ALTER TABLE `member_networking_data`
  ADD CONSTRAINT `member_networking_data_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_recognitions`
--
ALTER TABLE `member_recognitions`
  ADD CONSTRAINT `member_recognitions_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_recognitions_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_recognitions_given_by_foreign` FOREIGN KEY (`given_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `member_recognitions_member_id_foreign` FOREIGN KEY (`member_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `member_recognitions_member_meeting_id_foreign` FOREIGN KEY (`member_meeting_id`) REFERENCES `member_meetings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_relationship_intelligence`
--
ALTER TABLE `member_relationship_intelligence`
  ADD CONSTRAINT `member_relationship_intelligence_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_relationship_intelligences`
--
ALTER TABLE `member_relationship_intelligences`
  ADD CONSTRAINT `member_relationship_intelligences_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `member_supporting_data`
--
ALTER TABLE `member_supporting_data`
  ADD CONSTRAINT `member_supporting_data_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `partners`
--
ALTER TABLE `partners`
  ADD CONSTRAINT `partners_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `partners_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `partners_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sponsors`
--
ALTER TABLE `sponsors`
  ADD CONSTRAINT `sponsors_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sponsors_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sponsors_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stories`
--
ALTER TABLE `stories`
  ADD CONSTRAINT `stories_author_id_foreign` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `stories_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_chapter_id_foreign` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
