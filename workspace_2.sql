-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Sep 2025 pada 14.22
-- Versi server: 10.6.21-MariaDB
-- Versi PHP: 8.0.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `workspace_2`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1000000$e7TexYYztScbOGbUf4Z2ua$YJneW6ImO6yA80JXY0smgUTy4ty78f8uqCoXZc1vKJA=', '2025-05-17 02:40:46.883250', 0, 'bintang', 'YOU', '', 'bintang@gmail.com', 0, 1, '2025-05-12 12:03:52.377794'),
(2, 'pbkdf2_sha256$1000000$CmCgJSa5bsZKbRd5lIQjya$oBEsk6eCf502BTXQzHkQWMRRHmR2Eoe0e01Q3O8t3Wc=', '2025-05-12 12:16:33.986771', 0, 'kijang', '', '', 'lompat_kijang@gmail.com', 0, 1, '2025-05-12 12:16:32.467527'),
(3, 'pbkdf2_sha256$1000000$sJ4P6suM98NxOMRXsoI7qX$v0SMvIZbwArcflaB7Nq4IS12OnuayW5iplnDdDJ3PZw=', '2025-05-17 08:02:41.503675', 0, 'star', '', '', 'satr@ss.com', 0, 1, '2025-05-12 12:39:06.086585'),
(4, 'pbkdf2_sha256$1000000$PZxQAj83OVDx0fT6W4wDw9$uRndIUaR5aH6qfUzyvAvYIbxB7Jnx2EX038f14eZUCo=', '2025-09-02 11:36:38.079541', 0, 'adG', '', '', 'adji@gg.com', 0, 1, '2025-05-15 10:09:42.587256'),
(5, 'pbkdf2_sha256$1000000$CVHJwE7KqeB1u4okGxwT5k$aGsbO3mTuIPi0ZkicpHAReQlCzVSyEwvwtfk/KfYwUo=', '2025-06-17 04:01:58.959416', 0, 'lil', '', '', 'adja@ga.com', 0, 1, '2025-05-27 16:40:26.233150'),
(7, 'pbkdf2_sha256$1000000$u5eg4D1c8o2ZC4lZeR9gnx$j+RNmpMAtGKONSRe/XQ/0aNVqyTWRfibnZHQF1+rfgo=', '2025-06-19 02:02:31.058660', 0, 'oscar', '', '', 'oscar@gmail.id', 0, 1, '2025-05-27 16:41:46.835620'),
(9, 'pbkdf2_sha256$1000000$Fkx2U1CUk91QeTeReslK6p$1zOU1qjWV+dx6UuaORu/QFcnVZ2QcbM8ISmFdrJTyog=', '2025-06-18 02:16:42.088852', 0, 'pis', '', '', 'pisapis@gmail.com', 0, 1, '2025-05-27 16:43:17.569446'),
(10, 'pbkdf2_sha256$1000000$nby4OXS0h0Flqw3GSjq77H$dltRahHxNcoZIr4ThU8SKEm4Y1QMlmLo2IcdG+sFpaA=', '2025-05-31 07:20:17.415968', 0, 'alip', '', '', 'alip@gmail.com', 0, 1, '2025-05-31 07:20:15.970213'),
(11, 'pbkdf2_sha256$1000000$RzE7fDXwiNmFH7tVS9N3uT$YptPZYJIwfMmz8KvPrb/7SKIzX4pq72hgW65XAmxUxY=', '2025-06-10 06:56:44.443324', 0, 'fikri', '', '', 'fikri_ganteng@radenwijaya.com', 0, 1, '2025-06-10 06:56:42.966259');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-05-12 11:25:05.511018'),
(2, 'auth', '0001_initial', '2025-05-12 11:25:05.950503'),
(3, 'admin', '0001_initial', '2025-05-12 11:25:06.046374'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-05-12 11:25:06.058425'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-05-12 11:25:06.070609'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-05-12 11:25:06.164269'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-05-12 11:25:06.213150'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-05-12 11:25:06.240486'),
(9, 'auth', '0004_alter_user_username_opts', '2025-05-12 11:25:06.252315'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-05-12 11:25:06.290307'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-05-12 11:25:06.293057'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-05-12 11:25:06.304483'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-05-12 11:25:06.332985'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-05-12 11:25:06.361223'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-05-12 11:25:06.402291'),
(16, 'auth', '0011_update_proxy_permissions', '2025-05-12 11:25:06.412756'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-05-12 11:25:06.439912'),
(18, 'sessions', '0001_initial', '2025-05-12 11:25:06.477859');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('0hcau3ciyskxnyt69cjk133yi2in50cj', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uZT11:f-JwDe9wJqjKDcCGEXHRnfDmscMmUd2T9QQZffA_2y0', '2025-07-23 11:31:07.764678'),
('0itjfv4ykqm1ntx9q04hlpmdghv20a17', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uQ3xu:HHJzUhCv19GtWFTsA0ZPf-oXCTif2kBDJpuzLYtLoUY', '2025-06-27 12:57:02.737821'),
('13phtprlwweberwoepial0vmj4ofuf2s', '.eJxVjDsOwjAQBe_iGln-rO01JT1nsNY_HECOFCcV4u4QKQW0b2beiwXa1ha2UZYwZXZmmp1-t0jpUfoO8p36beZp7usyRb4r_KCDX-dcnpfD_TtoNNq3hoTR25pL8hUESStjVtpqbRQ4dIgIUnjlazVGOGu1dFjBK-MLREPE3h_Fnjan:1uFR1D:nZBimEcioCZElh2Ng2CHivAYQ5Hdxvk3_jrXzit0WuU', '2025-05-29 05:20:31.345534'),
('3l1tyd4emgtzrbihxh1l8dchcovklqps', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uR0nZ:gbenavWnm8TQmG0VefthlNvB_CoEO_wPXncHW1P4HxI', '2025-06-30 03:46:17.418623'),
('3uih25qrs1mm5vpbq4ld50l4cct9um4b', '.eJxVjEEOwiAQRe_C2hCkMBSX7j0DGZhBqgaS0q6Md7dNutDtf-_9twi4LiWsnecwkbgII06_W8T05LoDemC9N5laXeYpyl2RB-3y1ohf18P9OyjYy1Z7HoYYz1kZRYb8AECObUarR0Kr2KXoFWg2mkZOCQAd8FZktjqCV-LzBfH2OGk:1uGCZR:BZD7qeVvWFB5luKT4yYGZIgJ0fJ42IAbw5Nyk2-3ZQc', '2025-05-31 08:07:01.119191'),
('4sfckmvbozfttbmkm7egwrbgve7v2oct', '.eJxVjEEOwiAQRe_C2hDoAKMu3XsGwsyAVA1NSrsy3l2bdKHb_977LxXTutS49jzHUdRZWasOvyMlfuS2Ebmndps0T22ZR9Kbonfa9XWS_Lzs7t9BTb1-60CACQMYz-SZDZkAAQqgOD94B2DRUfZpILGmIJ0oeDkW6zCwCIJ6fwDs7zeY:1uOsua:V_G9fphE-JVClaqkhRWBagS3DS0NYIwlrduNM4jG-DM', '2025-06-24 06:56:44.446013'),
('58cgk9qcxendlzy85u5omwnf8yxcg1qz', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uOdhx:x8d4nQL-QXi37iOQw41dpRoexxGZ_yDpYeKEzoY1B7c', '2025-06-23 14:42:41.760124'),
('6bfnf8j23pp6ffz5gsat4wfnlds5t97u', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uKvuc:grJZ2aE-b3wZdsOQ91hnVZsMKglOlg6c9OMp5AICtR0', '2025-06-13 09:20:26.164733'),
('7qottg6xv88f6qbycbi5ndm1nfje8yjn', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uNbdZ:UAh0PH3uVFRvloQFBMf8W18NvmyWgw8PWFmKHmfBamk', '2025-06-20 18:17:53.959212'),
('9dke28m4lth5nczz7wxtvl26pa06f5wy', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uOsus:GROynBFp1I-bQh5Ya7jB0w9-18zVvldWk4gAGAQzEFY', '2025-06-24 06:57:02.174013'),
('ap5r249q4ythm7mdhdm68fnhfqzbwz0l', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1utPJW:L17VxEwuYSHxE4DOnV9zXpXjGmMY_SNN9u5er8DwooM', '2025-09-16 11:36:38.087568'),
('apowr7id22tqeirj3a0krfbrgjawcdrr', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uRiLy:DC7UaFKzqv_D584UeVmIj7bbcrDs4dts3W8oAICJzOQ', '2025-07-02 02:16:42.091851'),
('b6q5tketpnspow9xpdx9fnfi1wd61ed0', '.eJxVjEEOwiAQRe_C2hCHCsO4dO8ZGmYAqRpISrsy3l2bdKHb_977LzWGdSnj2tM8TlGdFarD78ZBHqluIN5DvTUtrS7zxHpT9E67vraYnpfd_TsooZdv7YBDsJyd8TYDJMIEllDQwyl5R0cajGcrwNl4cjgYcSzg0YkhIlTvD9AqNuQ:1uPj6F:ipKPRmzAbPRkT1c-utjU60UH1eYXpbPGgcKpSgj-GIo', '2025-06-26 14:40:15.353719'),
('bge2txzfdqgpkfclluafnoczuc0anaqe', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uRBjT:E0a-C1eUV9vcjIxAsf0ZwU5KyyzmWzGRgqkXomuSDwU', '2025-06-30 15:26:47.721226'),
('c0ymc8m59b9r247svsu3245juuso7se3', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uMpMd:dE3iFxEzIhpqi_SA9pE_KUhCbmdK4bOWYNfTbmmoCh0', '2025-06-18 14:45:11.594110'),
('drsqzg6b469yoy580zguo83ues5rywkl', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uPMCo:lOgniiwStxH-TdtsfW9QvKxzsdxqsADyUOKa0mKUI9E', '2025-06-25 14:13:30.009365'),
('febtuh7clu0lqp1b2w50o19ibr94nr44', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uLGX8:B60AeWzzeY-9__Q-ebt5cpB2GMv7f8XRp3-bzQMSLTE', '2025-06-14 07:21:34.534577'),
('g823mbq7vysgtxr8vwcxgpup7ya9jwqb', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uRNVo:DNAwcC40p2v7F0zUrjtf8YgMZqUZ1XZ8zE2G2C0acTI', '2025-07-01 04:01:28.459690'),
('gcm48cz9zdmgupq42t31s45tr2vsrpgj', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uN1tu:FA1roG9heK5jBvpd2owO16EQvITrc-PlE5jlZQoOdnk', '2025-06-19 04:08:22.546445'),
('gp5p4ihyguodix6o3tuv3brmfab6g6ml', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uPP6w:b4bR2JBd-85AvbEqBmT9z4067DeJIkbrCIBHU6U2Eqc', '2025-06-25 17:19:38.401885'),
('hytxweuma4sfwcigdvxozkl0j8rk0qsg', '.eJxVjDsOwjAQBe_iGln-rO01JT1nsNY_HECOFCcV4u4QKQW0b2beiwXa1ha2UZYwZXZmmp1-t0jpUfoO8p36beZp7usyRb4r_KCDX-dcnpfD_TtoNNq3hoTR25pL8hUESStjVtpqbRQ4dIgIUnjlazVGOGu1dFjBK-MLREPE3h_Fnjan:1uFYmF:EaY8meFYCxgIlle4pYf2eUM5IY_tTxnsCIyQ1SnOzZw', '2025-05-29 13:37:35.370571'),
('iq26kf4bgas9u9mh0gc2h1oil6d8yhgz', '.eJxVjDsOwjAQBe_iGln-rO01JT1nsNY_HECOFCcV4u4QKQW0b2beiwXa1ha2UZYwZXZmmp1-t0jpUfoO8p36beZp7usyRb4r_KCDX-dcnpfD_TtoNNq3hoTR25pL8hUESStjVtpqbRQ4dIgIUnjlazVGOGu1dFjBK-MLREPE3h_Fnjan:1uFfhq:apO6ey-5HtKIYgMKjBnJYeG4glaY0dYhWWhHEs1ljto', '2025-05-29 21:01:30.226455'),
('jn5fj4seluxwmaq79evwapwrihikl872', '.eJxVjEEOwiAQRe_C2hCkMBSX7j0DGZhBqgaS0q6Md7dNutDtf-_9twi4LiWsnecwkbgII06_W8T05LoDemC9N5laXeYpyl2RB-3y1ohf18P9OyjYy1Z7HoYYz1kZRYb8AECObUarR0Kr2KXoFWg2mkZOCQAd8FZktjqCV-LzBfH2OGk:1uFVX6:aj6GVrncZo9guse8NJdKfHatdmifLotsuyjhnxAHaqM', '2025-05-29 10:09:44.100391'),
('l1p69h07ubjk2pwoeblo12g8998i77r5', 'e30:1uJxN5:7u4TZs-oIYBtMnIPX9BCy6_aSPy2Ngjr9BTS1YT1LkY', '2025-06-10 16:41:47.569275'),
('lhzuur84j5ryfjwubs9vzriwyy5rwsiz', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uMmqA:6dzYP_xO2dA3hLNougwI2M2I2SzVdB6zm5j-4AlT1qw', '2025-06-18 12:03:30.499457'),
('lmwm34wnf6u3r1hfw1tbrn14mudsc6m6', '.eJxVjDsOwjAQBe_iGln-kXUo6TmDtV6vcQDZUpxUiLuTSCmgfTPz3iLgupSwdp7DlMRFnMXpd4tIT647SA-s9yap1WWeotwVedAuby3x63q4fwcFe9lqIM7eAKOLaWBnrFUjqNEjOpfRArJOYMl4rzIMJlpil9nruAWcQYvPF_HvOGo:1uRNWI:I3zLltbUhQbrTKXPC4I9hfAPLfbYF1in8xSS66q8Lz8', '2025-07-01 04:01:58.961585'),
('m1xvrykk6lqwlto723hxfqok2lbs6gcq', 'e30:1uJxLm:HFWcL8sBugGHcwT4tJq3LvyCWSumDCHwquIMdLP804c', '2025-06-10 16:40:26.999575'),
('mbq7cijriw3wj6cqzhhutp7opxp0l3tv', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uMhsb:xZLyqFd9OMfU6cVziRhHUrKzET7t6Sx4_GfxdxjH5Js', '2025-06-18 06:45:41.629740'),
('mtrolu3qfvpot39dk0wod0w0g5f0hfwa', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uZVeO:Q5d569g0GPkgFNjA3-Y4sGMOKftcY5aPiG9wrCkzTaA', '2025-07-23 14:19:56.591800'),
('n5lgyshop64ml7zprmh9nhh8qi94zm8c', '.eJxVjDsOwjAQBe_iGlnxn1DS5wzWrneNA8iW4qRC3B0ipYD2zcx7iQjbWuLWeYkziYtQ4vS7IaQH1x3QHeqtydTquswod0UetMupET-vh_t3UKCXb-0IFeo0eNR-UMawz96roNGFTGw05TAm61iNls-EllmR04yaHAK4LN4f45I4hw:1uG7Ti:pPcmkgqYQV8NUCeVDyLB0gyFvz46JinreJpzbctAqbc', '2025-05-31 02:40:46.888403'),
('nlsprnla6awaio6dq1mdej5rylg8tuwq', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uRiC9:-e8wL9Wck5xhFTYq9Dv0U6SR1X2T1E3_Lr3b0-iS20M', '2025-07-02 02:06:33.654931'),
('nxfuwnkh70fp80yjo76efxy8dbj42fzq', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uWgAs:ffZQuPH_F-TDRNJ9WHLVmOhw_xp02LDhRXllGGQCHNE', '2025-07-15 18:57:46.879700'),
('ox9rp28dw80bzodyo31hwnvz8vz1twqg', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uR4hk:m8PINMZmPJ_cJ2Voet_bOGDusPHaBMZD6K0dvmPPyvM', '2025-06-30 07:56:32.414357'),
('pkzpqfeisvrq9in6a6wqarc5tpqjxqy9', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uPP6h:vg8oxZA6de8A4czvTkH9mKzFlU2_3p2_XvTVwMiz5yo', '2025-06-25 17:19:23.744540'),
('q2uqmyzboarz53jj2hyqflbctjr1pq28', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uMqk9:-TyJw6QTfc4tfAs7tl89ErGRxIsTW8Mvo3P8P8Bo4cI', '2025-06-18 16:13:33.151291'),
('r4rsslpaa9wxv1947ijtkubxxhg9nuca', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uQoTx:VIIrK7ED1fVBYv0BeSOPw2-cF5E0TGErEV5LdwovzaM', '2025-06-29 14:37:13.421820'),
('rm3ylcm49e2wnjqkt7y33sge5v3fhkq0', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uMffR:eRn-jqgNJGloyEBs74tnLtLtzam2_roQ7YTeUTHt_io', '2025-06-18 04:23:57.478883'),
('sgjky5kobiy5ronzvf8geylm5kzole78', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uPisK:EQqDUHtGKSEU7-G3LoVjGDJEldfANHz81PtrOLF2REA', '2025-06-26 14:25:52.983845'),
('txt2mfk68905usduqcgeui7mpz23i15f', '.eJxVjDEOwyAUQ-_CXCFCgEDH7jkD4vM_JW0FUkimqncvkTK0i2X52X4zH_Yt-73R6hdkVzYIdvkNIcQnlYPgI5R75bGWbV2AHxV-0sbnivS6nd2_gxxa7mtjwKFTiYKVJMVo0KJAnbScuh0EIURrXSIlMSrnAoAYMULqMkmd2OcLGcE5BQ:1uLGVt:EOh6W9QF1ghGmSA-ApkYY9mI8bD253LC1fozDXVhSJA', '2025-06-14 07:20:17.418980'),
('vg19k8mg0ubii357mrgzqwgaxk7kxb1h', '.eJxVjDsOwjAQBe_iGln-rO01JT1nsNY_HECOFCcV4u4QKQW0b2beiwXa1ha2UZYwZXZmmp1-t0jpUfoO8p36beZp7usyRb4r_KCDX-dcnpfD_TtoNNq3hoTR25pL8hUESStjVtpqbRQ4dIgIUnjlazVGOGu1dFjBK-MLREPE3h_Fnjan:1uFUmv:pmpNkKb9gBRjDR_Cm5scGkzKfojc_gIMdSFUF5WFKHM', '2025-05-29 09:22:01.617794'),
('wgqa1xerazyz332hgd6sadzvfgg0u5he', '.eJxVjDsOwjAQBe_iGln-rO01JT1nsNY_HECOFCcV4u4QKQW0b2beiwXa1ha2UZYwZXZmmp1-t0jpUfoO8p36beZp7usyRb4r_KCDX-dcnpfD_TtoNNq3hoTR25pL8hUESStjVtpqbRQ4dIgIUnjlazVGOGu1dFjBK-MLREPE3h_Fnjan:1uFjJr:czurN-0iaC41Cn73J680Yry3LA6GVkeL7Pgm7W0wi0A', '2025-05-30 00:52:59.365128'),
('wswaup7q44iw7zzxgx3u8l69by97g0yn', '.eJxVjEEOwiAQRe_C2hCkMBSX7j0DGZhBqgaS0q6Md7dNutDtf-_9twi4LiWsnecwkbgII06_W8T05LoDemC9N5laXeYpyl2RB-3y1ohf18P9OyjYy1Z7HoYYz1kZRYb8AECObUarR0Kr2KXoFWg2mkZOCQAd8FZktjqCV-LzBfH2OGk:1uGYVH:lvK3CF5y4gcg21Jp1vmLGyZns8joM2zAmrM9NZCmUqI', '2025-06-01 07:32:11.075733'),
('x3pw71hg85bitr24qvggmzu8pewyyxe2', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uR5kx:UgjJfsdkKs6WoyTsKPS7_R17rnbBLY4_-tZtw4mfP0k', '2025-06-30 09:03:55.049972'),
('xklcd1t4rtxaqurshahl4s5gt6y40osj', '.eJxVjDsOwjAQBe_iGln-BMdLSc8ZrLW9iwPIkeKkQtydWEoBzStmRu8tAm5rCVujJUxZXASI0y-LmJ5Uu8gPrPdZprmuyxRlT-Rhm7zNmV7Xo_07KNhKv0XPxjhLYzQUHcC-I3hWpNExKO0SDCYa69hnS2rIaIl4R5yUPpP4fAHqHjhE:1uR4i3:ziaooETc3389sYPG15RgLP0uqRFsQsT5ZoJV1O-t77o', '2025-06-30 07:56:51.086844'),
('ysirq9ii90k1k5p7pnm0orto7pjsiprf', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uR8YJ:E0u-xax_Kd1sLoe-edhWvwze0AyoVS8c1X2vCSM1T0Y', '2025-06-30 12:03:03.244662'),
('zigz5zcoq5qc1s1ok2phyg0b01a7ovjl', '.eJxVjDsOwjAQBe_iGlnxn1DS5wzWrneNA8iW4qRC3B0ipYD2zcx7iQjbWuLWeYkziYtQ4vS7IaQH1x3QHeqtydTquswod0UetMupET-vh_t3UKCXb-0IFeo0eNR-UMawz96roNGFTGw05TAm61iNls-EllmR04yaHAK4LN4f45I4hw:1uERsv:r964t7UWD0BnLHhGRSpbPO3cA23FKqJ1bioB8XhGOHU', '2025-05-26 12:03:53.897281'),
('zjl7hexe2xyl7hq7m9nk1wiob061sod1', '.eJxVjEEOwiAQRe_C2hCkMBSX7j0DGZhBqgaS0q6Md7dNutDtf-_9twi4LiWsnecwkbgII06_W8T05LoDemC9N5laXeYpyl2RB-3y1ohf18P9OyjYy1Z7HoYYz1kZRYb8AECObUarR0Kr2KXoFWg2mkZOCQAd8FZktjqCV-LzBfH2OGk:1uGJqF:7Kh75AsnpO0r28kNtunfRMbLMVgD89jnQakDxplq3io', '2025-05-31 15:52:51.240955'),
('zvj6vkuq2ppe8wz1uxq5t7yaqbykzc36', '.eJxVjEEOwiAQRe_C2hCkyIBL956hmWEGqRpISrsy3l2bdKHb_977LzXiupRx7TKPE6uzcurwuxGmh9QN8B3rrenU6jJPpDdF77Tra2N5Xnb376BgL9_axOCiSMwUTwQOmJNxhiQTS-CE7ONAVsANTlK29uiBBITFZ08QUL0_Djg5Qw:1uMpQi:rVgMoBMOe2gJp6b8DXeLcR32cOvOMzaMNEwRm6niBnM', '2025-06-18 14:49:24.979195');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `workspace_id` int(11) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by_id` int(11) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'to_do',
  `task_type` varchar(20) NOT NULL DEFAULT 'misc',
  `priority` varchar(10) NOT NULL DEFAULT 'medium',
  `due_date` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tasks`
--

INSERT INTO `tasks` (`id`, `workspace_id`, `parent_id`, `title`, `description`, `created_by_id`, `status`, `task_type`, `priority`, `due_date`, `created_at`, `updated_at`, `is_deleted`) VALUES
(1, 1, NULL, 'WebSite 1.0 (RPL)', 'Tugas Nyelesaikan Website', 4, 'done', 'personal', 'medium', '2025-06-05 16:27:00', '2025-06-04 16:27:37', '2025-07-09 14:25:29', 0),
(2, 1, NULL, 'APSI', 'Tugas Buat Rancangan dan Analisis dari WEB ini', 4, 'done', 'academic', 'high', '2025-06-06 17:38:00', '2025-06-04 17:39:05', '2025-06-18 02:07:08', 0),
(3, 1, NULL, 'IMK', 'Buat Tugas UI UX', 4, 'done', 'professional', 'low', '2025-06-11 14:43:00', '2025-06-09 14:43:34', '2025-06-16 08:20:18', 0),
(4, 2, NULL, 'Cari sesuati', '', 4, 'in_progress', 'misc', 'medium', '2025-06-18 06:25:00', '2025-06-10 06:25:50', '2025-06-10 06:25:50', 0),
(5, 1, NULL, 'Tugas Apakeek', '', 4, 'in_progress', 'misc', 'low', '2025-06-20 14:34:00', '2025-06-12 14:34:44', '2025-06-12 14:34:44', 1),
(6, 4, NULL, 'A', '', 7, 'todo', 'misc', 'medium', '2025-07-04 14:41:00', '2025-06-12 14:41:23', '2025-06-12 14:41:23', 0),
(7, 4, NULL, 'B', '', 7, 'todo', 'misc', 'medium', '2025-06-21 14:41:00', '2025-06-12 14:41:36', '2025-06-12 14:41:36', 1),
(8, 2, NULL, 'High', '', 4, 'todo', 'misc', 'high', '2025-06-25 15:36:00', '2025-06-12 15:36:15', '2025-06-12 15:36:15', 0),
(9, 2, NULL, 'low', '', 4, 'done', 'misc', 'medium', '2025-06-26 15:36:00', '2025-06-12 15:36:46', '2025-06-12 15:36:46', 0),
(10, 2, NULL, 'low2', '', 4, 'todo', 'misc', 'low', '2025-06-10 15:37:00', '2025-06-12 15:37:11', '2025-06-12 15:37:11', 0),
(11, 4, NULL, 'S', '', 7, 'todo', 'professional', 'high', '2025-06-18 15:42:00', '2025-06-12 15:43:00', '2025-06-12 15:43:00', 0),
(12, 1, NULL, 'Tugas Untuk Hapis', 'Tugas bbabu lahhh', 4, 'in_progress', 'personal', 'high', '2025-06-21 08:22:00', '2025-06-16 08:22:29', '2025-06-16 14:27:04', 1),
(13, 1, NULL, 'A', '', 4, 'todo', 'misc', 'low', '2025-06-26 13:36:00', '2025-06-16 13:36:53', '2025-06-16 14:26:34', 1),
(14, 6, NULL, 'Desain Feed', 'Desain Feed untuk Instagram', 4, 'todo', 'personal', 'medium', '2025-06-30 16:59:00', '2025-06-16 16:47:27', '2025-06-16 16:47:35', 0),
(15, 6, NULL, 'Naskah Konten', 'buat naskah untuk konten', 4, 'todo', 'misc', 'high', '2025-06-23 16:53:00', '2025-06-16 16:53:31', '2025-06-16 16:53:31', 0),
(16, 7, NULL, 'joki jihan (t3mporer)', 'joki tugas artikel ilmiah jihan', 4, 'done', 'academic', 'medium', '2025-06-30 08:00:00', '2025-06-29 10:41:43', '2025-06-29 13:02:03', 0),
(17, 8, NULL, 'Bikin Web Profile Nisa', '', 4, 'todo', 'misc', 'medium', '2025-07-02 19:00:00', '2025-07-01 19:00:35', '2025-07-01 19:00:35', 0),
(18, 8, NULL, 'Belajar nodeJs dasar (javaScript)', '', 4, 'todo', 'personal', 'high', '2025-07-04 16:01:00', '2025-07-01 19:01:46', '2025-07-01 19:01:46', 0),
(19, 9, NULL, 'Belajar Laravel', '', 4, 'in_progress', 'misc', 'medium', NULL, '2025-07-09 14:20:47', '2025-07-09 14:21:32', 0),
(20, 10, NULL, 'Express js', 'Express js sampai jadi aplikasi seperti workspace manager dll.', 4, 'todo', 'professional', 'high', '2025-11-10 11:37:00', '2025-09-02 11:38:05', '2025-09-02 11:38:05', 0),
(21, 10, NULL, 'Basis Data', '', 4, 'todo', 'misc', 'medium', '2025-10-31 11:39:00', '2025-09-02 11:39:21', '2025-09-02 11:39:21', 0),
(22, 10, NULL, 'Backend engineering', '', 4, 'todo', 'misc', 'medium', NULL, '2025-09-02 11:40:34', '2025-09-02 11:40:34', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `task_assignees`
--

CREATE TABLE `task_assignees` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `task_assignees`
--

INSERT INTO `task_assignees` (`id`, `task_id`, `user_id`, `is_deleted`) VALUES
(1, 1, 4, 0),
(2, 2, 4, 0),
(3, 3, 4, 0),
(4, 4, 4, 0),
(5, 5, 4, 0),
(6, 6, 7, 0),
(7, 6, 4, 0),
(8, 7, 7, 0),
(9, 7, 4, 0),
(10, 8, 4, 0),
(11, 9, 4, 0),
(12, 10, 4, 0),
(13, 11, 4, 0),
(14, 12, 9, 0),
(16, 14, 5, 0),
(17, 15, 5, 0),
(18, 16, 4, 0),
(19, 17, 4, 0),
(20, 18, 4, 0),
(21, 19, 4, 0),
(22, 20, 4, 0),
(23, 21, 4, 0),
(24, 22, 4, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `task_attachments`
--

CREATE TABLE `task_attachments` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `file` varchar(255) NOT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT current_timestamp(),
  `original_filename` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `task_attachments`
--

INSERT INTO `task_attachments` (`id`, `task_id`, `file`, `uploaded_by`, `uploaded_at`, `original_filename`) VALUES
(1, 2, 'Tugas_Perkuliahan/APSI/identifikasi_PIECES.xlsx', 4, '2025-06-06 18:27:49', 'identifikasi PIECES.xlsx'),
(2, 4, 'Acara_Organisasi/Cari_sesuati/data_anggota.png', 4, '2025-06-10 06:26:08', 'data_anggota.png'),
(3, 2, 'Tugas_Perkuliahan_Semester_4/APSI/Laporan_Bintang_Adji_Pratama.pdf', 4, '2025-06-17 03:17:02', 'Laporan Bintang Adji Pratama.pdf'),
(4, 16, 'Upgrade_Liburan/joki_jihan_(t3mporer)/ARTIKEL_IDENTITAS_NASIONAL_DI_ERA_DIGITAL.pdf', 4, '2025-06-29 13:02:13', 'ARTIKEL IDENTITAS NASIONAL DI ERA DIGITAL.pdf'),
(5, 1, 'Tugas_Perkuliahan_Semester_4/WebSite_1.0_(RPL)/Screenshot_2025-07-02_124843.png', 4, '2025-07-09 14:25:48', 'Screenshot 2025-07-02 124843.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `task_comments`
--

CREATE TABLE `task_comments` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `commented_by` int(11) DEFAULT NULL,
  `commented_at` datetime DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `task_comments`
--

INSERT INTO `task_comments` (`id`, `task_id`, `comment`, `commented_by`, `commented_at`, `is_deleted`) VALUES
(1, 1, 'Semangat Bintang\r\n', 4, '2025-06-04 16:43:14', 0),
(2, 3, 'Nanti kalo udah kasih link figmanya yaaa\r\n', 4, '2025-06-09 14:44:07', 0),
(3, 3, 'udahh selesaiii\r\n', 4, '2025-06-12 17:39:32', 0),
(4, 12, 'untuk Hapis wajib nurut\r\n', 4, '2025-06-16 12:04:06', 0),
(5, 2, 'mantap tang\r\n', 4, '2025-06-16 14:27:37', 1),
(6, 2, 'Bismillah Lancar', 4, '2025-06-16 15:43:13', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `task_notes`
--

CREATE TABLE `task_notes` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `heading` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `task_notes`
--

INSERT INTO `task_notes` (`id`, `task_id`, `heading`, `content`, `created_by`, `created_at`, `is_deleted`) VALUES
(1, 1, 'PRO KELAM AMAT SI', 'Era Prabowo Sangat Kelam', 4, '2025-06-05 04:10:36', 1),
(2, 4, 'BAB I LAtaran', 'Bkshdagdyfga', 4, '2025-06-10 06:26:46', 0),
(3, 2, 'KOn', 'TOL', 4, '2025-06-12 14:46:50', 1),
(4, 3, 'Mantap', 'MAnn', 4, '2025-06-12 17:31:59', 1),
(5, 2, 'Judullnya apah', 'Apaaa yaaaa', 4, '2025-06-16 14:44:08', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `task_todos`
--

CREATE TABLE `task_todos` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `is_done` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `task_todos`
--

INSERT INTO `task_todos` (`id`, `task_id`, `title`, `is_done`, `created_at`, `is_deleted`) VALUES
(1, 1, 'Bagusin Tampilan', 1, '2025-06-04 16:38:09', 0),
(2, 1, 'tambah attachment', 1, '2025-06-04 16:38:51', 0),
(3, 2, 'Buat UML yg dibutuhkan', 1, '2025-06-04 17:39:30', 0),
(4, 1, 'buat fitur hapus task, dan edit task', 1, '2025-06-05 04:09:12', 0),
(5, 1, 'tambah fitur edit workspace dan hapus', 1, '2025-06-05 04:09:46', 0),
(6, 1, 'buat fitur hapus komen untuk usernya', 1, '2025-06-06 18:34:45', 0),
(7, 4, 'a', 1, '2025-06-10 06:26:19', 0),
(8, 1, 'Kelola Anggota', 1, '2025-06-10 06:27:28', 0),
(9, 2, 'selesaikan ppt (html)', 1, '2025-06-16 07:39:38', 0),
(10, 1, 'edit task', 1, '2025-06-16 07:45:43', 0),
(11, 1, 'kelola assignees task', 1, '2025-06-16 07:46:01', 0),
(12, 1, 'hapus todo, note, comment, attachment di task', 1, '2025-06-16 07:47:10', 0),
(13, 12, 'Buatin Kopi tiap bangun tidur', 0, '2025-06-16 08:22:44', 0),
(14, 12, 'Tiap laper belikan makan', 0, '2025-06-16 08:23:00', 0),
(15, 2, 'unjanganinggggg', 0, '2025-06-16 14:46:16', 1),
(16, 2, 'presentasi', 1, '2025-06-17 03:17:48', 0),
(17, 1, 'presentasi', 0, '2025-06-17 03:18:11', 0),
(18, 16, 'cari refernsi', 1, '2025-06-29 10:41:53', 0),
(19, 16, 'tentukan topik', 1, '2025-06-29 10:41:59', 0),
(20, 16, 'selesaikan artikel', 1, '2025-06-29 12:50:27', 0),
(21, 19, 'Install laravel', 1, '2025-07-09 14:21:12', 0),
(22, 20, 'ORM prisma', 0, '2025-09-02 11:38:27', 0),
(23, 20, 'express session', 0, '2025-09-02 11:38:38', 0),
(24, 20, 'JWT', 0, '2025-09-02 11:38:45', 0),
(25, 21, 'Notasi Barker sampai tuntas', 0, '2025-09-02 11:39:35', 0),
(26, 21, 'Normalisasi sampai tuntas', 0, '2025-09-02 11:39:44', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `workspaces`
--

CREATE TABLE `workspaces` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `owner` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `workspaces`
--

INSERT INTO `workspaces` (`id`, `name`, `description`, `owner`, `created_at`, `is_deleted`) VALUES
(1, 'Tugas Perkuliahan Semester 4', 'Selesaikan Semua Tugas Kuliah', 4, '2025-06-04 06:42:18', 0),
(2, 'Acara Organisasi', 'Organisasi SUKaSUKaGue', 4, '2025-06-10 06:25:11', 1),
(3, 'Alburub', '', 11, '2025-06-10 06:57:13', 1),
(4, 'Hereuy', '', 7, '2025-06-12 14:40:31', 0),
(5, 'Ruang Kerja A', '', 4, '2025-06-16 16:36:25', 1),
(6, 'Konten Kreator (contoh)', 'Konten media sosial, video, desain, dan copywriting untuk kebutuhan organisasi.', 4, '2025-06-16 16:44:23', 1),
(7, 'Upgrade Liburan', 'Tingkatkan skill saat liburan', 4, '2025-06-29 10:40:39', 0),
(8, 'Project Iseng', '', 4, '2025-07-01 18:59:50', 0),
(9, 'KKKKK', '', 4, '2025-07-09 14:20:08', 0),
(10, 'BELAJAR SMT 5', '', 4, '2025-09-02 11:36:51', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `workspace_members`
--

CREATE TABLE `workspace_members` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `workspace_id` int(11) NOT NULL,
  `role` enum('leader','member') NOT NULL,
  `joined_at` datetime NOT NULL DEFAULT current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `workspace_members`
--

INSERT INTO `workspace_members` (`id`, `user_id`, `workspace_id`, `role`, `joined_at`, `is_deleted`) VALUES
(1, 4, 1, 'leader', '2025-06-04 06:42:18', 1),
(3, 4, 2, 'leader', '2025-06-10 06:25:11', 1),
(4, 11, 3, 'leader', '2025-06-10 06:57:13', 0),
(5, 4, 3, 'member', '2025-06-10 06:57:28', 0),
(6, 7, 4, 'leader', '2025-06-12 14:40:31', 0),
(7, 4, 4, 'member', '2025-06-12 14:40:41', 0),
(15, 5, 1, 'member', '2025-06-16 04:09:57', 1),
(17, 7, 1, 'member', '2025-06-16 11:03:08', 1),
(18, 4, 5, 'leader', '2025-06-16 16:36:25', 1),
(19, 4, 6, 'leader', '2025-06-16 16:44:23', 1),
(20, 5, 6, 'member', '2025-06-16 16:45:27', 1),
(21, 9, 6, 'member', '2025-06-16 16:45:29', 1),
(22, 9, 1, 'member', '2025-06-18 02:21:19', 0),
(23, 4, 7, 'leader', '2025-06-29 10:40:39', 0),
(24, 4, 8, 'leader', '2025-07-01 18:59:50', 0),
(25, 4, 9, 'leader', '2025-07-09 14:20:08', 0),
(26, 4, 10, 'leader', '2025-09-02 11:36:51', 0);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeks untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indeks untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indeks untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indeks untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indeks untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indeks untuk tabel `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workspace_id` (`workspace_id`),
  ADD KEY `created_by_id` (`created_by_id`),
  ADD KEY `fk_task_parent` (`parent_id`);

--
-- Indeks untuk tabel `task_assignees`
--
ALTER TABLE `task_assignees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workspace_id` (`task_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indeks untuk tabel `task_comments`
--
ALTER TABLE `task_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `commented_by` (`commented_by`);

--
-- Indeks untuk tabel `task_notes`
--
ALTER TABLE `task_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indeks untuk tabel `task_todos`
--
ALTER TABLE `task_todos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_task` (`task_id`);

--
-- Indeks untuk tabel `workspaces`
--
ALTER TABLE `workspaces`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner` (`owner`);

--
-- Indeks untuk tabel `workspace_members`
--
ALTER TABLE `workspace_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `workspace_id` (`workspace_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT untuk tabel `task_assignees`
--
ALTER TABLE `task_assignees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `task_attachments`
--
ALTER TABLE `task_attachments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `task_comments`
--
ALTER TABLE `task_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `task_notes`
--
ALTER TABLE `task_notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `task_todos`
--
ALTER TABLE `task_todos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT untuk tabel `workspaces`
--
ALTER TABLE `workspaces`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `workspace_members`
--
ALTER TABLE `workspace_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `fk_task_parent` FOREIGN KEY (`parent_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`workspace_id`) REFERENCES `workspaces` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `task_assignees`
--
ALTER TABLE `task_assignees`
  ADD CONSTRAINT `assign_user` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `assign_wp` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`);

--
-- Ketidakleluasaan untuk tabel `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD CONSTRAINT `task_attachments_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_attachments_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `auth_user` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_ibfk_2` FOREIGN KEY (`commented_by`) REFERENCES `auth_user` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `task_notes`
--
ALTER TABLE `task_notes`
  ADD CONSTRAINT `task_notes_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_notes_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `auth_user` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `task_todos`
--
ALTER TABLE `task_todos`
  ADD CONSTRAINT `fk_task` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `workspaces`
--
ALTER TABLE `workspaces`
  ADD CONSTRAINT `wokspace_fk` FOREIGN KEY (`owner`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `workspace_members`
--
ALTER TABLE `workspace_members`
  ADD CONSTRAINT `user_wp_fk` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `wp_wp_fk` FOREIGN KEY (`workspace_id`) REFERENCES `workspaces` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
