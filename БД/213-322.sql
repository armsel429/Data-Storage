-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Хост: localhost
-- Время создания: Окт 27 2025 г., 16:09
-- Версия сервера: 8.0.43
-- Версия PHP: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `213-322`
--

-- --------------------------------------------------------

--
-- Структура таблицы `hub_customer`
--

CREATE TABLE `hub_customer` (
  `hub_customer_id` bigint UNSIGNED NOT NULL,
  `business_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `hub_staff`
--

CREATE TABLE `hub_staff` (
  `hub_staff_id` bigint UNSIGNED NOT NULL,
  `business_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `hub_store`
--

CREATE TABLE `hub_store` (
  `hub_store_id` bigint UNSIGNED NOT NULL,
  `business_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `hub_video`
--

CREATE TABLE `hub_video` (
  `hub_video_id` bigint UNSIGNED NOT NULL,
  `business_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `link_payment`
--

CREATE TABLE `link_payment` (
  `link_payment_id` bigint UNSIGNED NOT NULL,
  `link_rental_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `link_rental`
--

CREATE TABLE `link_rental` (
  `link_rental_id` bigint UNSIGNED NOT NULL,
  `hub_customer_id` int NOT NULL,
  `hub_video_id` int NOT NULL,
  `hub_store_id` int NOT NULL,
  `hub_staff_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_customer`
--

CREATE TABLE `sat_customer` (
  `hub_customer_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_payment`
--

CREATE TABLE `sat_payment` (
  `link_payment_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_date` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_rental`
--

CREATE TABLE `sat_rental` (
  `link_rental_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `rental_date` timestamp NULL DEFAULT NULL,
  `return_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_staff`
--

CREATE TABLE `sat_staff` (
  `hub_staff_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `staff_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `position` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_store`
--

CREATE TABLE `sat_store` (
  `hub_store_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `store_address` text COLLATE utf8mb4_general_ci,
  `store_phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sat_video`
--

CREATE TABLE `sat_video` (
  `hub_video_id` int NOT NULL,
  `load_date` timestamp NOT NULL,
  `record_source` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `genre` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `release_year` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `hub_customer`
--
ALTER TABLE `hub_customer`
  ADD PRIMARY KEY (`hub_customer_id`),
  ADD UNIQUE KEY `hub_customer_id` (`hub_customer_id`),
  ADD UNIQUE KEY `business_key` (`business_key`);

--
-- Индексы таблицы `hub_staff`
--
ALTER TABLE `hub_staff`
  ADD PRIMARY KEY (`hub_staff_id`),
  ADD UNIQUE KEY `hub_staff_id` (`hub_staff_id`),
  ADD UNIQUE KEY `business_key` (`business_key`);

--
-- Индексы таблицы `hub_store`
--
ALTER TABLE `hub_store`
  ADD PRIMARY KEY (`hub_store_id`),
  ADD UNIQUE KEY `hub_store_id` (`hub_store_id`),
  ADD UNIQUE KEY `business_key` (`business_key`);

--
-- Индексы таблицы `hub_video`
--
ALTER TABLE `hub_video`
  ADD PRIMARY KEY (`hub_video_id`),
  ADD UNIQUE KEY `hub_video_id` (`hub_video_id`),
  ADD UNIQUE KEY `business_key` (`business_key`);

--
-- Индексы таблицы `link_payment`
--
ALTER TABLE `link_payment`
  ADD PRIMARY KEY (`link_payment_id`),
  ADD UNIQUE KEY `link_payment_id` (`link_payment_id`);

--
-- Индексы таблицы `link_rental`
--
ALTER TABLE `link_rental`
  ADD PRIMARY KEY (`link_rental_id`),
  ADD UNIQUE KEY `link_rental_id` (`link_rental_id`);

--
-- Индексы таблицы `sat_customer`
--
ALTER TABLE `sat_customer`
  ADD PRIMARY KEY (`hub_customer_id`,`load_date`);

--
-- Индексы таблицы `sat_payment`
--
ALTER TABLE `sat_payment`
  ADD PRIMARY KEY (`link_payment_id`,`load_date`);

--
-- Индексы таблицы `sat_rental`
--
ALTER TABLE `sat_rental`
  ADD PRIMARY KEY (`link_rental_id`,`load_date`);

--
-- Индексы таблицы `sat_staff`
--
ALTER TABLE `sat_staff`
  ADD PRIMARY KEY (`hub_staff_id`,`load_date`);

--
-- Индексы таблицы `sat_store`
--
ALTER TABLE `sat_store`
  ADD PRIMARY KEY (`hub_store_id`,`load_date`);

--
-- Индексы таблицы `sat_video`
--
ALTER TABLE `sat_video`
  ADD PRIMARY KEY (`hub_video_id`,`load_date`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `hub_customer`
--
ALTER TABLE `hub_customer`
  MODIFY `hub_customer_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `hub_staff`
--
ALTER TABLE `hub_staff`
  MODIFY `hub_staff_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `hub_store`
--
ALTER TABLE `hub_store`
  MODIFY `hub_store_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `hub_video`
--
ALTER TABLE `hub_video`
  MODIFY `hub_video_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `link_payment`
--
ALTER TABLE `link_payment`
  MODIFY `link_payment_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `link_rental`
--
ALTER TABLE `link_rental`
  MODIFY `link_rental_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
