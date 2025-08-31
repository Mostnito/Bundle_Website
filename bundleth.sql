-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 21, 2025 at 09:49 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bundleth`
--

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int(11) NOT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `year` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `genre` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `runtime_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `overview` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `poster_url` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `year`, `genre`, `runtime_time`, `overview`, `poster_url`) VALUES
(1, 'ธี่หยด', '2023', 'สยองขวัญ', '121 นาที', 'ธี่หยด โหด มัน ฮา ลูกซองพ่อตากับปลาร้าคู่ใจ', 'https://img5.pic.in.th/file/secure-sv1/imagef467528a4cf23444.png'),
(3, 'The Conjuring คนเรียกผี', '2013', 'สยองขวัญ', '92 นาที', 'ฮัลโหลๆ ผีอยู่ป่าว คนเรียกผีนะฮ่าฮ่า ติดต่อกลับด้วย ตามชื่อหนังเลย เรารอเธอ(ผี)อยู่นะ', 'https://img5.pic.in.th/file/secure-sv1/image207f91fe4b214d7a.png'),
(4, 'It โผล่จากนรก', '2017', 'สยองขวัญ', '145 นาที', 'อิท แอม อาร์ Is Am Are เอ้ย คนละอันล้ะ มันคือ It หนังผีตัวตลก โย่วๆ เอิ้กๆ', 'https://img5.pic.in.th/file/secure-sv1/imagef5cded65c1f2c0f5.png'),
(5, 'Me Before You ฉันก่อนคุณ', '2016', 'ดราม่า', '120 นาที', 'ผลงานจากนวนิยาย หนังดราม่าน้ำตาแตก ไม่เชื่อลองดูสิ อิอิคุคิอาโนเนะ', 'https://img5.pic.in.th/file/secure-sv1/image01f15cf4b28cb694.png'),
(6, 'My Tomorrow, Your Yesterday พรุ่งนี้ผมจะเดตกับเธอคนเมื่อวาน', '2560', 'ดราม่า', '121 นาที', 'หนังเศร้าระดับตับพังต้องเรื่องนี้เลย เป็นหนังแนวโลกคู่ขนานและจะได้เจอกันเพียงครั้งละ 1 เดือน ในทุกๆ 5 ปี ความรักที่ดูจะมีอุปสรรคคือกาลเวลา', 'https://img2.pic.in.th/pic/image379e14ad78386841.png'),
(7, 'Extraction คนระห่ำภารกิจเดือด', '2020', 'แอคชั่น', '175 นาที', 'หนังทหารรับจ้าง เข้าช่วยเหลือลักพาตัวเป้าหมาย แต่โดนตามล่าทั้งฝั่งตรงข้ามและรัฐบาล จะรอดได้มั้ยน้าา', 'https://img5.pic.in.th/file/secure-sv1/imageeada22c46cc7908b.png'),
(8, '12 Strong 12 ตายไม่เป็น', '2018', 'แอคชั่น', '130 นาที', 'ตามชื่อเลยฮะ หน่วยรบพิเศษ12คน ไปปฎิบัติภารกิจสู้รบกับผู้ก่อการร้าย ไม่มีใครตาย เหลือจะเชื่อ!!!', 'https://img2.pic.in.th/pic/image4a53f050b0b364c6.png'),
(9, '1917', '2019', 'แอคชั่น', '119 นาที', 'หนังลองเทคแบบไม่คัต โคตรมัน เล่าถึงสงครามครั้งที่สองอันยาวนาน สนุกมากจ้าาา', 'https://img2.pic.in.th/pic/image64a2b60a96587473.png'),
(10, 'Angel has fallen ผ่ายุทธการ ดับแผนอหังการ์', '2019', 'แอคชั่น', '121 นาที', 'พระเอกเก่ง ปกป้องประธานาธิบดีที่จะโดนลอบสังหาร โคตรโหดโคตรเก่งโคตรอันตรายมากจ้าา', 'https://img2.pic.in.th/pic/image9668a0bfabda0b6d.png'),
(11, 'Interstellar ทะยานดาวกู้โลก', '2014', 'ไซไฟ', '169 นาที', 'หนังไซไฟที่ดีที่สุดตลอดกาล แต่ยังไม่เคยดูนะ ลองไปดูกันได้ และฝากรีวิวที55555', 'https://img2.pic.in.th/pic/imageb884a7764636f38c.png'),
(12, 'Ready Player One สงครามเกมคนอัจฉริยะ', '2018', 'ไซไฟ', '140 นาที', 'หนังที่จะพาคุณเข้าสู่เกมที่รวมการ์ตูน,ตัวละครเกมต่างๆที่คุณชื่นชอบมาไว้ในโลกเสมือน สนุกมากๆ', 'https://img5.pic.in.th/file/secure-sv1/imaged21989adfcebbed3.png'),
(13, 'Edge of Tomorrow ซูเปอร์นักรบดับทัพอสูร', '2014', 'ไซไฟ', '113 นาที', 'เอเลี่ยนต่างดาวบุกโลก พระเอกมีพลังย้อนเวลาได้เมื่อสีชีวิต แล้วกลับมาแก้ไขใหม่ พระเอกจะช่วยเหลือมนุษยชาติได้หรืออาจจะยังน้าาาา', 'https://img2.pic.in.th/pic/image7f3e7ff65fc95e9d.png');

-- --------------------------------------------------------

--
-- Table structure for table `rating`
--

CREATE TABLE `rating` (
  `id` int(11) NOT NULL,
  `id_movies` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `rate` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf32 COLLATE=utf32_general_ci;

--
-- Dumping data for table `rating`
--

INSERT INTO `rating` (`id`, `id_movies`, `id_user`, `rate`) VALUES
(4, 10, 3, '1'),
(5, 8, 3, '5'),
(6, 7, 3, '4'),
(7, 9, 3, '4'),
(8, 4, 3, '5'),
(9, 3, 3, '2'),
(10, 1, 3, '1'),
(11, 4, 0, '4'),
(12, 3, 0, '5');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf32 COLLATE=utf32_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `password`, `email`) VALUES
(3, 'MrMost', '$2y$10$bV0dhk9ehTyelhRajMNyYufAWaiXjAMXzvjSvn6ltehH89oDl6J2W', 'tapanawats66@nu.ac.th'),
(4, 'test', '$2y$10$cQq8Wf.NUIAsBNHE2u7w2.rYWhORu5KCXmEnAww0L0c9IRRJ5l7ju', 'tapanawats66@nu.ac.th');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `rating`
--
ALTER TABLE `rating`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
