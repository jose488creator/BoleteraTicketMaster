-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 05-12-2026 a las 04:54:16
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bd_boletera`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asiento`
--

CREATE TABLE `asiento` (
  `id_asiento` int(11) NOT NULL,
  `id_zona` int(11) NOT NULL,
  `fila` varchar(10) NOT NULL,
  `numero` int(11) NOT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `asiento`
--

INSERT INTO `asiento` (`id_asiento`, `id_zona`, `fila`, `numero`, `estado`) VALUES
(1, 1, 'A', 1, 'activo'),
(2, 1, 'B', 1, 'activo'),
(3, 1, 'C', 1, 'activo'),
(4, 1, 'D', 1, 'activo'),
(5, 1, 'E', 1, 'activo'),
(6, 1, 'A', 2, 'activo'),
(7, 1, 'B', 2, 'activo'),
(8, 1, 'C', 2, 'activo'),
(9, 1, 'D', 2, 'activo'),
(10, 1, 'E', 2, 'activo'),
(11, 1, 'A', 3, 'activo'),
(12, 1, 'B', 3, 'activo'),
(13, 1, 'C', 3, 'activo'),
(14, 1, 'D', 3, 'activo'),
(15, 1, 'E', 3, 'activo'),
(16, 1, 'A', 4, 'activo'),
(17, 1, 'B', 4, 'activo'),
(18, 1, 'C', 4, 'activo'),
(19, 1, 'D', 4, 'activo'),
(20, 1, 'E', 4, 'activo'),
(21, 1, 'A', 5, 'activo'),
(22, 1, 'B', 5, 'activo'),
(23, 1, 'C', 5, 'activo'),
(24, 1, 'D', 5, 'activo'),
(25, 1, 'E', 5, 'activo'),
(26, 1, 'A', 6, 'activo'),
(27, 1, 'B', 6, 'activo'),
(28, 1, 'C', 6, 'activo'),
(29, 1, 'D', 6, 'activo'),
(30, 1, 'E', 6, 'activo'),
(31, 1, 'A', 7, 'activo'),
(32, 1, 'B', 7, 'activo'),
(33, 1, 'C', 7, 'activo'),
(34, 1, 'D', 7, 'activo'),
(35, 1, 'E', 7, 'activo'),
(36, 1, 'A', 8, 'activo'),
(37, 1, 'B', 8, 'activo'),
(38, 1, 'C', 8, 'activo'),
(39, 1, 'D', 8, 'activo'),
(40, 1, 'E', 8, 'activo'),
(41, 1, 'A', 9, 'activo'),
(42, 1, 'B', 9, 'activo'),
(43, 1, 'C', 9, 'activo'),
(44, 1, 'D', 9, 'activo'),
(45, 1, 'E', 9, 'activo'),
(46, 1, 'A', 10, 'activo'),
(47, 1, 'B', 10, 'activo'),
(48, 1, 'C', 10, 'activo'),
(49, 1, 'D', 10, 'activo'),
(50, 1, 'E', 10, 'activo'),
(51, 12, 'B', 1, 'activo'),
(52, 12, 'B', 2, 'activo'),
(53, 12, 'B', 3, 'activo'),
(54, 12, 'B', 4, 'activo'),
(55, 12, 'B', 5, 'activo'),
(56, 12, 'B', 6, 'activo'),
(57, 12, 'B', 7, 'activo'),
(58, 12, 'B', 8, 'activo'),
(59, 12, 'C', 1, 'activo'),
(60, 12, 'C', 2, 'activo'),
(61, 12, 'C', 3, 'activo'),
(62, 12, 'C', 4, 'activo'),
(63, 12, 'C', 5, 'activo'),
(64, 12, 'C', 6, 'activo'),
(65, 12, 'C', 7, 'activo'),
(66, 12, 'C', 8, 'activo'),
(67, 12, 'D', 1, 'activo'),
(68, 12, 'D', 2, 'activo'),
(69, 12, 'D', 3, 'activo'),
(70, 12, 'D', 4, 'activo'),
(71, 12, 'D', 5, 'activo'),
(72, 12, 'D', 6, 'activo'),
(73, 12, 'D', 7, 'activo'),
(74, 12, 'D', 8, 'activo'),
(75, 12, 'E', 1, 'activo'),
(76, 12, 'E', 2, 'activo'),
(77, 12, 'E', 3, 'activo'),
(78, 12, 'E', 4, 'activo'),
(79, 12, 'E', 5, 'activo'),
(80, 12, 'E', 6, 'activo'),
(81, 12, 'E', 7, 'activo'),
(82, 12, 'E', 8, 'activo'),
(83, 12, 'F', 1, 'activo'),
(84, 12, 'F', 2, 'activo'),
(85, 12, 'F', 3, 'activo'),
(86, 12, 'F', 4, 'activo'),
(87, 12, 'F', 5, 'activo'),
(88, 12, 'F', 6, 'activo'),
(89, 12, 'F', 7, 'activo'),
(90, 12, 'F', 8, 'activo'),
(91, 12, 'G', 1, 'activo'),
(92, 12, 'G', 2, 'activo'),
(93, 12, 'G', 3, 'activo'),
(94, 12, 'G', 4, 'activo'),
(95, 12, 'G', 5, 'activo'),
(96, 12, 'G', 6, 'activo'),
(97, 12, 'G', 7, 'activo'),
(98, 12, 'G', 8, 'activo'),
(99, 12, 'G', 9, 'activo'),
(100, 12, 'G', 10, 'activo'),
(101, 12, 'H', 1, 'activo'),
(102, 12, 'H', 2, 'activo'),
(103, 12, 'H', 3, 'activo'),
(104, 12, 'H', 4, 'activo'),
(105, 12, 'H', 5, 'activo'),
(106, 12, 'H', 6, 'activo'),
(107, 12, 'H', 7, 'activo'),
(108, 12, 'H', 8, 'activo'),
(109, 12, 'H', 9, 'activo'),
(110, 12, 'H', 10, 'activo'),
(111, 12, 'I', 1, 'activo'),
(112, 12, 'I', 2, 'activo'),
(113, 12, 'I', 3, 'activo'),
(114, 12, 'I', 4, 'activo'),
(115, 12, 'I', 5, 'activo'),
(116, 12, 'I', 6, 'activo'),
(117, 12, 'I', 7, 'activo'),
(118, 12, 'I', 8, 'activo'),
(119, 12, 'I', 9, 'activo'),
(120, 12, 'I', 10, 'activo'),
(121, 12, 'J', 1, 'activo'),
(122, 12, 'J', 2, 'activo'),
(123, 12, 'J', 3, 'activo'),
(124, 12, 'J', 4, 'activo'),
(125, 12, 'J', 5, 'activo'),
(126, 12, 'J', 6, 'activo'),
(127, 12, 'J', 7, 'activo'),
(128, 12, 'J', 8, 'activo'),
(129, 12, 'J', 9, 'activo'),
(130, 12, 'J', 10, 'activo'),
(131, 12, 'K', 1, 'activo'),
(132, 12, 'K', 2, 'activo'),
(133, 12, 'K', 3, 'activo'),
(134, 12, 'K', 4, 'activo'),
(135, 12, 'K', 5, 'activo'),
(136, 12, 'K', 6, 'activo'),
(137, 12, 'K', 7, 'activo'),
(138, 12, 'K', 8, 'activo'),
(139, 12, 'K', 9, 'activo'),
(140, 12, 'K', 10, 'activo'),
(141, 12, 'L', 1, 'activo'),
(142, 12, 'L', 2, 'activo'),
(143, 12, 'L', 3, 'activo'),
(144, 12, 'L', 4, 'activo'),
(145, 12, 'L', 5, 'activo'),
(146, 12, 'L', 6, 'activo'),
(147, 12, 'L', 7, 'activo'),
(148, 12, 'L', 8, 'activo'),
(149, 12, 'L', 9, 'activo'),
(150, 12, 'L', 10, 'activo'),
(178, 13, 'B', 1, 'activo'),
(179, 13, 'B', 2, 'activo'),
(180, 13, 'B', 3, 'activo'),
(181, 13, 'B', 4, 'activo'),
(182, 13, 'B', 5, 'activo'),
(183, 13, 'B', 6, 'activo'),
(184, 13, 'B', 7, 'activo'),
(185, 13, 'B', 8, 'activo'),
(186, 13, 'B', 9, 'activo'),
(187, 13, 'B', 10, 'activo'),
(188, 13, 'C', 1, 'activo'),
(189, 13, 'C', 2, 'activo'),
(190, 13, 'C', 3, 'activo'),
(191, 13, 'C', 4, 'activo'),
(192, 13, 'C', 5, 'activo'),
(193, 13, 'C', 6, 'activo'),
(194, 13, 'C', 7, 'activo'),
(195, 13, 'C', 8, 'activo'),
(196, 13, 'C', 9, 'activo'),
(197, 13, 'C', 10, 'activo'),
(198, 13, 'D', 1, 'activo'),
(199, 13, 'D', 2, 'activo'),
(200, 13, 'D', 3, 'activo'),
(201, 13, 'D', 4, 'activo'),
(202, 13, 'D', 5, 'activo'),
(203, 13, 'D', 6, 'activo'),
(204, 13, 'D', 7, 'activo'),
(205, 13, 'D', 8, 'activo'),
(206, 13, 'D', 9, 'activo'),
(207, 13, 'D', 10, 'activo'),
(208, 13, 'E', 1, 'activo'),
(209, 13, 'E', 2, 'activo'),
(210, 13, 'E', 3, 'activo'),
(211, 13, 'E', 4, 'activo'),
(212, 13, 'E', 5, 'activo'),
(213, 13, 'E', 6, 'activo'),
(214, 13, 'E', 7, 'activo'),
(215, 13, 'E', 8, 'activo'),
(216, 13, 'E', 9, 'activo'),
(217, 13, 'E', 10, 'activo'),
(218, 13, 'F', 1, 'activo'),
(219, 13, 'F', 2, 'activo'),
(220, 13, 'F', 3, 'activo'),
(221, 13, 'F', 4, 'activo'),
(222, 13, 'F', 5, 'activo'),
(223, 13, 'F', 6, 'activo'),
(224, 13, 'F', 7, 'activo'),
(225, 13, 'F', 8, 'activo'),
(226, 13, 'F', 9, 'activo'),
(227, 13, 'F', 10, 'activo'),
(228, 17, 'A', 1, 'activo'),
(229, 17, 'A', 2, 'activo'),
(230, 17, 'A', 3, 'activo'),
(231, 17, 'A', 4, 'activo'),
(232, 17, 'A', 5, 'activo'),
(233, 17, 'A', 6, 'activo'),
(234, 17, 'A', 7, 'activo'),
(235, 17, 'A', 8, 'activo'),
(236, 17, 'A', 9, 'activo'),
(237, 17, 'A', 10, 'activo'),
(238, 17, 'B', 1, 'activo'),
(239, 17, 'B', 2, 'activo'),
(240, 17, 'B', 3, 'activo'),
(241, 17, 'B', 4, 'activo'),
(242, 17, 'B', 5, 'activo'),
(243, 17, 'B', 6, 'activo'),
(244, 17, 'B', 7, 'activo'),
(245, 17, 'B', 8, 'activo'),
(246, 17, 'B', 9, 'activo'),
(247, 17, 'B', 10, 'activo'),
(248, 17, 'C', 1, 'activo'),
(249, 17, 'C', 2, 'activo'),
(250, 17, 'C', 3, 'activo'),
(251, 17, 'C', 4, 'activo'),
(252, 17, 'C', 5, 'activo'),
(253, 17, 'C', 6, 'activo'),
(254, 17, 'C', 7, 'activo'),
(255, 17, 'C', 8, 'activo'),
(256, 17, 'C', 9, 'activo'),
(257, 17, 'C', 10, 'activo'),
(258, 17, 'D', 1, 'activo'),
(259, 17, 'D', 2, 'activo'),
(260, 17, 'D', 3, 'activo'),
(261, 17, 'D', 4, 'activo'),
(262, 17, 'D', 5, 'activo'),
(263, 17, 'D', 6, 'activo'),
(264, 17, 'D', 7, 'activo'),
(265, 17, 'D', 8, 'activo'),
(266, 17, 'D', 9, 'activo'),
(267, 17, 'D', 10, 'activo'),
(268, 17, 'E', 1, 'activo'),
(269, 17, 'E', 2, 'activo'),
(270, 17, 'E', 3, 'activo'),
(271, 17, 'E', 4, 'activo'),
(272, 17, 'E', 5, 'activo'),
(273, 17, 'E', 6, 'activo'),
(274, 17, 'E', 7, 'activo'),
(275, 17, 'E', 8, 'activo'),
(276, 17, 'E', 9, 'activo'),
(277, 17, 'E', 10, 'activo'),
(278, 17, 'F', 1, 'activo'),
(279, 17, 'F', 2, 'activo'),
(280, 17, 'F', 3, 'activo'),
(281, 17, 'F', 4, 'activo'),
(282, 17, 'F', 5, 'activo'),
(283, 17, 'F', 6, 'activo'),
(284, 17, 'F', 7, 'activo'),
(285, 17, 'F', 8, 'activo'),
(286, 17, 'F', 9, 'activo'),
(287, 17, 'F', 10, 'activo'),
(288, 17, 'G', 1, 'activo'),
(289, 17, 'G', 2, 'activo'),
(290, 17, 'G', 3, 'activo'),
(291, 17, 'G', 4, 'activo'),
(292, 17, 'G', 5, 'activo'),
(293, 17, 'G', 6, 'activo'),
(294, 17, 'G', 7, 'activo'),
(295, 17, 'G', 8, 'activo'),
(296, 17, 'G', 9, 'activo'),
(297, 17, 'G', 10, 'activo'),
(298, 17, 'H', 1, 'activo'),
(299, 17, 'H', 2, 'activo'),
(300, 17, 'H', 3, 'activo'),
(301, 17, 'H', 4, 'activo'),
(302, 17, 'H', 5, 'activo'),
(303, 17, 'H', 6, 'activo'),
(304, 17, 'H', 7, 'activo'),
(305, 17, 'H', 8, 'activo'),
(306, 17, 'H', 9, 'activo'),
(307, 17, 'H', 10, 'activo'),
(308, 17, 'I', 1, 'activo'),
(309, 17, 'I', 2, 'activo'),
(310, 17, 'I', 3, 'activo'),
(311, 17, 'I', 4, 'activo'),
(312, 17, 'I', 5, 'activo'),
(313, 17, 'I', 6, 'activo'),
(314, 17, 'I', 7, 'activo'),
(315, 17, 'I', 8, 'activo'),
(316, 17, 'I', 9, 'activo'),
(317, 17, 'I', 10, 'activo'),
(318, 17, 'J', 1, 'activo'),
(319, 17, 'J', 2, 'activo'),
(320, 17, 'J', 3, 'activo'),
(321, 17, 'J', 4, 'activo'),
(322, 17, 'J', 5, 'activo'),
(323, 17, 'J', 6, 'activo'),
(324, 17, 'J', 7, 'activo'),
(325, 17, 'J', 8, 'activo'),
(326, 17, 'J', 9, 'activo'),
(327, 17, 'J', 10, 'activo'),
(328, 17, 'K', 1, 'activo'),
(329, 17, 'K', 2, 'activo'),
(330, 17, 'K', 3, 'activo'),
(331, 17, 'K', 4, 'activo'),
(332, 17, 'K', 5, 'activo'),
(333, 17, 'K', 6, 'activo'),
(334, 17, 'K', 7, 'activo'),
(335, 17, 'K', 8, 'activo'),
(336, 17, 'K', 9, 'activo'),
(337, 17, 'K', 10, 'activo'),
(338, 17, 'L', 1, 'activo'),
(339, 17, 'L', 2, 'activo'),
(340, 17, 'L', 3, 'activo'),
(341, 17, 'L', 4, 'activo'),
(342, 17, 'L', 5, 'activo'),
(343, 17, 'L', 6, 'activo'),
(344, 17, 'L', 7, 'activo'),
(345, 17, 'L', 8, 'activo'),
(346, 17, 'L', 9, 'activo'),
(347, 17, 'L', 10, 'activo'),
(348, 17, 'M', 1, 'activo'),
(349, 17, 'M', 2, 'activo'),
(350, 17, 'M', 3, 'activo'),
(351, 17, 'M', 4, 'activo'),
(352, 17, 'M', 5, 'activo'),
(353, 17, 'M', 6, 'activo'),
(354, 17, 'M', 7, 'activo'),
(355, 17, 'M', 8, 'activo'),
(356, 17, 'M', 9, 'activo'),
(357, 17, 'M', 10, 'activo'),
(358, 17, 'N', 1, 'activo'),
(359, 17, 'N', 2, 'activo'),
(360, 17, 'N', 3, 'activo'),
(361, 17, 'N', 4, 'activo'),
(362, 17, 'N', 5, 'activo'),
(363, 17, 'N', 6, 'activo'),
(364, 17, 'N', 7, 'activo'),
(365, 17, 'N', 8, 'activo'),
(366, 17, 'N', 9, 'activo'),
(367, 17, 'N', 10, 'activo'),
(368, 17, 'O', 1, 'activo'),
(369, 17, 'O', 2, 'activo'),
(370, 17, 'O', 3, 'activo'),
(371, 17, 'O', 4, 'activo'),
(372, 17, 'O', 5, 'activo'),
(373, 17, 'O', 6, 'activo'),
(374, 17, 'O', 7, 'activo'),
(375, 17, 'O', 8, 'activo'),
(376, 17, 'O', 9, 'activo'),
(377, 17, 'O', 10, 'activo'),
(378, 17, 'P', 1, 'activo'),
(379, 17, 'P', 2, 'activo'),
(380, 17, 'P', 3, 'activo'),
(381, 17, 'P', 4, 'activo'),
(382, 17, 'P', 5, 'activo'),
(383, 17, 'P', 6, 'activo'),
(384, 17, 'P', 7, 'activo'),
(385, 17, 'P', 8, 'activo'),
(386, 17, 'P', 9, 'activo'),
(387, 17, 'P', 10, 'activo'),
(388, 17, 'Q', 1, 'activo'),
(389, 17, 'Q', 2, 'activo'),
(390, 17, 'Q', 3, 'activo'),
(391, 17, 'Q', 4, 'activo'),
(392, 17, 'Q', 5, 'activo'),
(393, 17, 'Q', 6, 'activo'),
(394, 17, 'Q', 7, 'activo'),
(395, 17, 'Q', 8, 'activo'),
(396, 17, 'Q', 9, 'activo'),
(397, 17, 'Q', 10, 'activo'),
(398, 17, 'R', 1, 'activo'),
(399, 17, 'R', 2, 'activo'),
(400, 17, 'R', 3, 'activo'),
(401, 17, 'R', 4, 'activo'),
(402, 17, 'R', 5, 'activo'),
(403, 17, 'R', 6, 'activo'),
(404, 17, 'R', 7, 'activo'),
(405, 17, 'R', 8, 'activo'),
(406, 17, 'R', 9, 'activo'),
(407, 17, 'R', 10, 'activo'),
(408, 17, 'S', 1, 'activo'),
(409, 17, 'S', 2, 'activo'),
(410, 17, 'S', 3, 'activo'),
(411, 17, 'S', 4, 'activo'),
(412, 17, 'S', 5, 'activo'),
(413, 17, 'S', 6, 'activo'),
(414, 17, 'S', 7, 'activo'),
(415, 17, 'S', 8, 'activo'),
(416, 17, 'S', 9, 'activo'),
(417, 17, 'S', 10, 'activo'),
(418, 17, 'T', 1, 'activo'),
(419, 17, 'T', 2, 'activo'),
(420, 17, 'T', 3, 'activo'),
(421, 17, 'T', 4, 'activo'),
(422, 17, 'T', 5, 'activo'),
(423, 17, 'T', 6, 'activo'),
(424, 17, 'T', 7, 'activo'),
(425, 17, 'T', 8, 'activo'),
(426, 17, 'T', 9, 'activo'),
(427, 17, 'T', 10, 'activo'),
(428, 17, 'U', 1, 'activo'),
(429, 17, 'U', 2, 'activo'),
(430, 17, 'U', 3, 'activo'),
(431, 17, 'U', 4, 'activo'),
(432, 17, 'U', 5, 'activo'),
(433, 17, 'U', 6, 'activo'),
(434, 17, 'U', 7, 'activo'),
(435, 17, 'U', 8, 'activo'),
(436, 17, 'U', 9, 'activo'),
(437, 17, 'U', 10, 'activo'),
(438, 17, 'V', 1, 'activo'),
(439, 17, 'V', 2, 'activo'),
(440, 17, 'V', 3, 'activo'),
(441, 17, 'V', 4, 'activo'),
(442, 17, 'V', 5, 'activo'),
(443, 17, 'V', 6, 'activo'),
(444, 17, 'V', 7, 'activo'),
(445, 17, 'V', 8, 'activo'),
(446, 17, 'V', 9, 'activo'),
(447, 17, 'V', 10, 'activo'),
(448, 17, 'W', 1, 'activo'),
(449, 17, 'W', 2, 'activo'),
(450, 17, 'W', 3, 'activo'),
(451, 17, 'W', 4, 'activo'),
(452, 17, 'W', 5, 'activo'),
(453, 17, 'W', 6, 'activo'),
(454, 17, 'W', 7, 'activo'),
(455, 17, 'W', 8, 'activo'),
(456, 17, 'W', 9, 'activo'),
(457, 17, 'W', 10, 'activo'),
(458, 17, 'X', 1, 'activo'),
(459, 17, 'X', 2, 'activo'),
(460, 17, 'X', 3, 'activo'),
(461, 17, 'X', 4, 'activo'),
(462, 17, 'X', 5, 'activo'),
(463, 17, 'X', 6, 'activo'),
(464, 17, 'X', 7, 'activo'),
(465, 17, 'X', 8, 'activo'),
(466, 17, 'X', 9, 'activo'),
(467, 17, 'X', 10, 'activo'),
(468, 17, 'Y', 1, 'activo'),
(469, 17, 'Y', 2, 'activo'),
(470, 17, 'Y', 3, 'activo'),
(471, 17, 'Y', 4, 'activo'),
(472, 17, 'Y', 5, 'activo'),
(473, 17, 'Y', 6, 'activo'),
(474, 17, 'Y', 7, 'activo'),
(475, 17, 'Y', 8, 'activo'),
(476, 17, 'Y', 9, 'activo'),
(477, 17, 'Y', 10, 'activo'),
(483, 17, 'Z', 1, 'activo'),
(484, 17, 'Z', 2, 'activo'),
(485, 17, 'Z', 3, 'activo'),
(486, 17, 'Z', 4, 'activo'),
(487, 17, 'Z', 5, 'activo'),
(488, 17, 'Z', 6, 'activo'),
(489, 17, 'Z', 7, 'activo'),
(490, 17, 'Z', 8, 'activo'),
(491, 17, 'Z', 9, 'activo'),
(492, 17, 'Z', 10, 'activo'),
(493, 17, 'AA', 1, 'activo'),
(494, 17, 'AA', 2, 'activo'),
(495, 17, 'AA', 3, 'activo'),
(496, 17, 'AA', 4, 'activo'),
(497, 17, 'AA', 5, 'activo'),
(498, 17, 'AA', 6, 'activo'),
(499, 17, 'AA', 7, 'activo'),
(500, 17, 'AA', 8, 'activo'),
(501, 17, 'AA', 9, 'activo'),
(502, 17, 'AA', 10, 'activo'),
(503, 17, 'AB', 1, 'activo'),
(504, 17, 'AB', 2, 'activo'),
(505, 17, 'AB', 3, 'activo'),
(506, 17, 'AB', 4, 'activo'),
(507, 17, 'AB', 5, 'activo'),
(508, 17, 'AB', 6, 'activo'),
(509, 17, 'AB', 7, 'activo'),
(510, 17, 'AB', 8, 'activo'),
(511, 17, 'AB', 9, 'activo'),
(512, 17, 'AB', 10, 'activo'),
(513, 17, 'AC', 1, 'activo'),
(514, 17, 'AC', 2, 'activo'),
(515, 17, 'AC', 3, 'activo'),
(516, 17, 'AC', 4, 'activo'),
(517, 17, 'AC', 5, 'activo'),
(518, 17, 'AC', 6, 'activo'),
(519, 17, 'AC', 7, 'activo'),
(520, 17, 'AC', 8, 'activo'),
(521, 17, 'AC', 9, 'activo'),
(522, 17, 'AC', 10, 'activo'),
(523, 17, 'AD', 1, 'activo'),
(524, 17, 'AD', 2, 'activo'),
(525, 17, 'AD', 3, 'activo'),
(526, 17, 'AD', 4, 'activo'),
(527, 17, 'AD', 5, 'activo'),
(528, 17, 'AD', 6, 'activo'),
(529, 17, 'AD', 7, 'activo'),
(530, 17, 'AD', 8, 'activo'),
(531, 17, 'AD', 9, 'activo'),
(532, 17, 'AD', 10, 'activo'),
(533, 17, 'AE', 1, 'activo'),
(534, 17, 'AE', 2, 'activo'),
(535, 17, 'AE', 3, 'activo'),
(536, 17, 'AE', 4, 'activo'),
(537, 17, 'AE', 5, 'activo'),
(538, 17, 'AE', 6, 'activo'),
(539, 17, 'AE', 7, 'activo'),
(540, 17, 'AE', 8, 'activo'),
(541, 17, 'AE', 9, 'activo'),
(542, 17, 'AE', 10, 'activo'),
(543, 17, 'AF', 1, 'activo'),
(544, 17, 'AF', 2, 'activo'),
(545, 17, 'AF', 3, 'activo'),
(546, 17, 'AF', 4, 'activo'),
(547, 17, 'AF', 5, 'activo'),
(548, 17, 'AF', 6, 'activo'),
(549, 17, 'AF', 7, 'activo'),
(550, 17, 'AF', 8, 'activo'),
(551, 17, 'AF', 9, 'activo'),
(552, 17, 'AF', 10, 'activo'),
(553, 17, 'AG', 1, 'activo'),
(554, 17, 'AG', 2, 'activo'),
(555, 17, 'AG', 3, 'activo'),
(556, 17, 'AG', 4, 'activo'),
(557, 17, 'AG', 5, 'activo'),
(558, 17, 'AG', 6, 'activo'),
(559, 17, 'AG', 7, 'activo'),
(560, 17, 'AG', 8, 'activo'),
(561, 17, 'AG', 9, 'activo'),
(562, 17, 'AG', 10, 'activo'),
(563, 17, 'AH', 1, 'activo'),
(564, 17, 'AH', 2, 'activo'),
(565, 17, 'AH', 3, 'activo'),
(566, 17, 'AH', 4, 'activo'),
(567, 17, 'AH', 5, 'activo'),
(568, 17, 'AH', 6, 'activo'),
(569, 17, 'AH', 7, 'activo'),
(570, 17, 'AH', 8, 'activo'),
(571, 17, 'AH', 9, 'activo'),
(572, 17, 'AH', 10, 'activo'),
(573, 17, 'AI', 1, 'activo'),
(574, 17, 'AI', 2, 'activo'),
(575, 17, 'AI', 3, 'activo'),
(610, 18, 'A', 1, 'activo'),
(611, 18, 'A', 2, 'activo'),
(612, 18, 'A', 3, 'activo'),
(613, 18, 'A', 4, 'activo'),
(614, 18, 'A', 5, 'activo'),
(615, 18, 'A', 6, 'activo'),
(616, 18, 'A', 7, 'activo'),
(617, 18, 'A', 8, 'activo'),
(618, 18, 'A', 9, 'activo'),
(619, 18, 'A', 10, 'activo'),
(620, 18, 'B', 1, 'activo'),
(621, 18, 'B', 2, 'activo'),
(622, 18, 'B', 3, 'activo'),
(623, 18, 'B', 4, 'activo'),
(624, 18, 'B', 5, 'activo'),
(625, 18, 'B', 6, 'activo'),
(626, 18, 'B', 7, 'activo'),
(627, 18, 'B', 8, 'activo'),
(628, 18, 'B', 9, 'activo'),
(629, 18, 'B', 10, 'activo'),
(630, 18, 'C', 1, 'activo'),
(631, 18, 'C', 2, 'activo'),
(632, 18, 'C', 3, 'activo'),
(633, 18, 'C', 4, 'activo'),
(634, 18, 'C', 5, 'activo'),
(635, 18, 'C', 6, 'activo'),
(636, 18, 'C', 7, 'activo'),
(637, 18, 'C', 8, 'activo'),
(638, 18, 'C', 9, 'activo'),
(639, 18, 'C', 10, 'activo'),
(640, 18, 'D', 1, 'activo'),
(641, 18, 'D', 2, 'activo'),
(642, 18, 'D', 3, 'activo'),
(643, 18, 'D', 4, 'activo'),
(644, 18, 'D', 5, 'activo'),
(645, 18, 'D', 6, 'activo'),
(646, 18, 'D', 7, 'activo'),
(647, 18, 'D', 8, 'activo'),
(648, 18, 'D', 9, 'activo'),
(649, 18, 'D', 10, 'activo'),
(650, 18, 'E', 1, 'activo'),
(651, 18, 'E', 2, 'activo'),
(652, 18, 'E', 3, 'activo'),
(653, 18, 'E', 4, 'activo'),
(654, 18, 'E', 5, 'activo'),
(655, 18, 'E', 6, 'activo'),
(656, 18, 'E', 7, 'activo'),
(657, 18, 'E', 8, 'activo'),
(658, 18, 'E', 9, 'activo'),
(659, 18, 'E', 10, 'activo'),
(660, 18, 'F', 1, 'activo'),
(661, 18, 'F', 2, 'activo'),
(662, 18, 'F', 3, 'activo'),
(663, 18, 'F', 4, 'activo'),
(664, 18, 'F', 5, 'activo'),
(665, 18, 'F', 6, 'activo'),
(666, 18, 'F', 7, 'activo'),
(667, 18, 'F', 8, 'activo'),
(668, 18, 'F', 9, 'activo'),
(669, 18, 'F', 10, 'activo'),
(670, 18, 'G', 1, 'activo'),
(671, 18, 'G', 2, 'activo'),
(672, 18, 'G', 3, 'activo'),
(673, 18, 'G', 4, 'activo'),
(674, 18, 'G', 5, 'activo'),
(675, 18, 'G', 6, 'activo'),
(676, 18, 'G', 7, 'activo'),
(677, 18, 'G', 8, 'activo'),
(678, 18, 'G', 9, 'activo'),
(679, 18, 'G', 10, 'activo'),
(680, 18, 'H', 1, 'activo'),
(681, 18, 'H', 2, 'activo'),
(682, 18, 'H', 3, 'activo'),
(683, 18, 'H', 4, 'activo'),
(684, 18, 'H', 5, 'activo'),
(685, 18, 'H', 6, 'activo'),
(686, 18, 'H', 7, 'activo'),
(687, 18, 'H', 8, 'activo'),
(688, 18, 'H', 9, 'activo'),
(689, 18, 'H', 10, 'activo'),
(690, 18, 'I', 1, 'activo'),
(691, 18, 'I', 2, 'activo'),
(692, 18, 'I', 3, 'activo'),
(693, 18, 'I', 4, 'activo'),
(694, 18, 'I', 5, 'activo'),
(695, 18, 'I', 6, 'activo'),
(696, 18, 'I', 7, 'activo'),
(697, 18, 'I', 8, 'activo'),
(698, 18, 'I', 9, 'activo'),
(699, 18, 'I', 10, 'activo'),
(700, 18, 'J', 1, 'activo'),
(701, 18, 'J', 2, 'activo'),
(702, 18, 'J', 3, 'activo'),
(703, 18, 'J', 4, 'activo'),
(704, 18, 'J', 5, 'activo'),
(705, 18, 'J', 6, 'activo'),
(706, 18, 'J', 7, 'activo'),
(707, 18, 'J', 8, 'activo'),
(708, 18, 'J', 9, 'activo'),
(709, 18, 'J', 10, 'activo'),
(710, 18, 'K', 1, 'activo'),
(711, 18, 'K', 2, 'activo'),
(712, 18, 'K', 3, 'activo'),
(713, 18, 'K', 4, 'activo'),
(714, 18, 'K', 5, 'activo'),
(715, 18, 'K', 6, 'activo'),
(716, 18, 'K', 7, 'activo'),
(717, 18, 'K', 8, 'activo'),
(718, 18, 'K', 9, 'activo'),
(719, 18, 'K', 10, 'activo'),
(720, 18, 'L', 1, 'activo'),
(721, 18, 'L', 2, 'activo'),
(722, 18, 'L', 3, 'activo'),
(723, 18, 'L', 4, 'activo'),
(724, 18, 'L', 5, 'activo'),
(725, 18, 'L', 6, 'activo'),
(726, 18, 'L', 7, 'activo'),
(727, 18, 'L', 8, 'activo'),
(728, 18, 'L', 9, 'activo'),
(729, 18, 'L', 10, 'activo'),
(730, 18, 'M', 1, 'activo'),
(731, 18, 'M', 2, 'activo'),
(732, 18, 'M', 3, 'activo'),
(733, 18, 'M', 4, 'activo'),
(734, 18, 'M', 5, 'activo'),
(735, 18, 'M', 6, 'activo'),
(736, 18, 'M', 7, 'activo'),
(737, 18, 'M', 8, 'activo'),
(738, 18, 'M', 9, 'activo'),
(739, 18, 'M', 10, 'activo'),
(740, 18, 'N', 1, 'activo'),
(741, 18, 'N', 2, 'activo'),
(742, 18, 'N', 3, 'activo'),
(743, 18, 'N', 4, 'activo'),
(744, 18, 'N', 5, 'activo'),
(745, 18, 'N', 6, 'activo'),
(746, 18, 'N', 7, 'activo'),
(747, 18, 'N', 8, 'activo'),
(748, 18, 'N', 9, 'activo'),
(749, 18, 'N', 10, 'activo'),
(750, 18, 'O', 1, 'activo'),
(751, 18, 'O', 2, 'activo'),
(752, 18, 'O', 3, 'activo'),
(753, 18, 'O', 4, 'activo'),
(754, 18, 'O', 5, 'activo'),
(755, 18, 'O', 6, 'activo'),
(756, 18, 'O', 7, 'activo'),
(757, 18, 'O', 8, 'activo'),
(758, 18, 'O', 9, 'activo'),
(759, 18, 'O', 10, 'activo'),
(760, 18, 'P', 1, 'activo'),
(761, 18, 'P', 2, 'activo'),
(762, 18, 'P', 3, 'activo'),
(763, 18, 'P', 4, 'activo'),
(764, 18, 'P', 5, 'activo'),
(765, 18, 'P', 6, 'activo'),
(766, 18, 'P', 7, 'activo'),
(767, 18, 'P', 8, 'activo'),
(768, 18, 'P', 9, 'activo'),
(769, 18, 'P', 10, 'activo'),
(770, 18, 'Q', 1, 'activo'),
(771, 18, 'Q', 2, 'activo'),
(772, 18, 'Q', 3, 'activo'),
(773, 18, 'Q', 4, 'activo'),
(774, 18, 'Q', 5, 'activo'),
(775, 18, 'Q', 6, 'activo'),
(776, 18, 'Q', 7, 'activo'),
(777, 18, 'Q', 8, 'activo'),
(778, 18, 'Q', 9, 'activo'),
(779, 18, 'Q', 10, 'activo'),
(780, 18, 'R', 1, 'activo'),
(781, 18, 'R', 2, 'activo'),
(782, 18, 'R', 3, 'activo'),
(783, 18, 'R', 4, 'activo'),
(784, 18, 'R', 5, 'activo'),
(785, 18, 'R', 6, 'activo'),
(786, 18, 'R', 7, 'activo'),
(787, 18, 'R', 8, 'activo'),
(788, 18, 'R', 9, 'activo'),
(789, 18, 'R', 10, 'activo'),
(790, 18, 'S', 1, 'activo'),
(791, 18, 'S', 2, 'activo'),
(792, 18, 'S', 3, 'activo'),
(793, 18, 'S', 4, 'activo'),
(794, 18, 'S', 5, 'activo'),
(795, 18, 'S', 6, 'activo'),
(796, 18, 'S', 7, 'activo'),
(797, 18, 'S', 8, 'activo'),
(798, 18, 'S', 9, 'activo'),
(799, 18, 'S', 10, 'activo'),
(800, 18, 'T', 1, 'activo'),
(801, 18, 'T', 2, 'activo'),
(802, 18, 'T', 3, 'activo'),
(803, 18, 'T', 4, 'activo'),
(804, 18, 'T', 5, 'activo'),
(805, 18, 'T', 6, 'activo'),
(806, 18, 'T', 7, 'activo'),
(807, 18, 'T', 8, 'activo'),
(808, 18, 'T', 9, 'activo'),
(809, 18, 'T', 10, 'activo'),
(810, 18, 'U', 1, 'activo'),
(811, 18, 'U', 2, 'activo'),
(812, 18, 'U', 3, 'activo'),
(813, 18, 'U', 4, 'activo'),
(814, 18, 'U', 5, 'activo'),
(815, 18, 'U', 6, 'activo'),
(816, 18, 'U', 7, 'activo'),
(817, 18, 'U', 8, 'activo'),
(818, 18, 'U', 9, 'activo'),
(819, 18, 'U', 10, 'activo'),
(820, 18, 'V', 1, 'activo'),
(821, 18, 'V', 2, 'activo'),
(822, 18, 'V', 3, 'activo'),
(823, 18, 'V', 4, 'activo'),
(824, 18, 'V', 5, 'activo'),
(825, 18, 'V', 6, 'activo'),
(826, 18, 'V', 7, 'activo'),
(827, 18, 'V', 8, 'activo'),
(828, 18, 'V', 9, 'activo'),
(829, 18, 'V', 10, 'activo'),
(830, 18, 'W', 1, 'activo'),
(831, 18, 'W', 2, 'activo'),
(832, 18, 'W', 3, 'activo'),
(833, 18, 'W', 4, 'activo'),
(834, 18, 'W', 5, 'activo'),
(835, 18, 'W', 6, 'activo'),
(836, 18, 'W', 7, 'activo'),
(837, 18, 'W', 8, 'activo'),
(838, 18, 'W', 9, 'activo'),
(839, 18, 'W', 10, 'activo'),
(840, 18, 'X', 1, 'activo'),
(841, 18, 'X', 2, 'activo'),
(842, 18, 'X', 3, 'activo'),
(843, 18, 'X', 4, 'activo'),
(844, 18, 'X', 5, 'activo'),
(845, 18, 'X', 6, 'activo'),
(846, 18, 'X', 7, 'activo'),
(847, 18, 'X', 8, 'activo'),
(848, 18, 'X', 9, 'activo'),
(849, 18, 'X', 10, 'activo'),
(850, 18, 'Y', 1, 'activo'),
(851, 18, 'Y', 2, 'activo'),
(852, 18, 'Y', 3, 'activo'),
(853, 18, 'Y', 4, 'activo'),
(854, 18, 'Y', 5, 'activo'),
(855, 18, 'Y', 6, 'activo'),
(856, 18, 'Y', 7, 'activo'),
(857, 18, 'Y', 8, 'activo'),
(858, 18, 'Y', 9, 'activo'),
(859, 18, 'Y', 10, 'activo'),
(865, 18, 'Z', 1, 'activo'),
(866, 18, 'Z', 2, 'activo'),
(867, 18, 'Z', 3, 'activo'),
(868, 18, 'Z', 4, 'activo'),
(869, 18, 'Z', 5, 'activo'),
(870, 18, 'Z', 6, 'activo'),
(871, 18, 'Z', 7, 'activo'),
(872, 18, 'Z', 8, 'activo'),
(873, 18, 'Z', 9, 'activo'),
(874, 18, 'Z', 10, 'activo'),
(875, 18, 'AA', 1, 'activo'),
(876, 18, 'AA', 2, 'activo'),
(877, 18, 'AA', 3, 'activo'),
(878, 18, 'AA', 4, 'activo'),
(879, 18, 'AA', 5, 'activo'),
(880, 18, 'AA', 6, 'activo'),
(881, 18, 'AA', 7, 'activo'),
(882, 18, 'AA', 8, 'activo'),
(883, 18, 'AA', 9, 'activo'),
(884, 18, 'AA', 10, 'activo'),
(885, 18, 'AB', 1, 'activo'),
(886, 18, 'AB', 2, 'activo'),
(887, 18, 'AB', 3, 'activo'),
(888, 18, 'AB', 4, 'activo'),
(889, 18, 'AB', 5, 'activo'),
(890, 18, 'AB', 6, 'activo'),
(891, 18, 'AB', 7, 'activo'),
(892, 18, 'AB', 8, 'activo'),
(893, 18, 'AB', 9, 'activo'),
(894, 18, 'AB', 10, 'activo'),
(895, 18, 'AC', 1, 'activo'),
(896, 18, 'AC', 2, 'activo'),
(897, 18, 'AC', 3, 'activo'),
(898, 18, 'AC', 4, 'activo'),
(899, 18, 'AC', 5, 'activo'),
(900, 18, 'AC', 6, 'activo'),
(901, 18, 'AC', 7, 'activo'),
(902, 18, 'AC', 8, 'activo'),
(903, 18, 'AC', 9, 'activo'),
(904, 18, 'AC', 10, 'activo'),
(905, 18, 'AD', 1, 'activo'),
(906, 18, 'AD', 2, 'activo'),
(907, 18, 'AD', 3, 'activo'),
(908, 18, 'AD', 4, 'activo'),
(909, 18, 'AD', 5, 'activo'),
(910, 18, 'AD', 6, 'activo'),
(911, 18, 'AD', 7, 'activo'),
(912, 18, 'AD', 8, 'activo'),
(913, 18, 'AD', 9, 'activo'),
(914, 18, 'AD', 10, 'activo'),
(915, 18, 'AE', 1, 'activo'),
(916, 18, 'AE', 2, 'activo'),
(917, 18, 'AE', 3, 'activo'),
(918, 18, 'AE', 4, 'activo'),
(919, 18, 'AE', 5, 'activo'),
(920, 18, 'AE', 6, 'activo'),
(921, 18, 'AE', 7, 'activo'),
(922, 18, 'AE', 8, 'activo'),
(923, 18, 'AE', 9, 'activo'),
(924, 18, 'AE', 10, 'activo'),
(925, 18, 'AF', 1, 'activo'),
(926, 18, 'AF', 2, 'activo'),
(927, 18, 'AF', 3, 'activo'),
(928, 18, 'AF', 4, 'activo'),
(929, 18, 'AF', 5, 'activo'),
(930, 18, 'AF', 6, 'activo'),
(931, 18, 'AF', 7, 'activo'),
(932, 18, 'AF', 8, 'activo'),
(933, 18, 'AF', 9, 'activo'),
(934, 18, 'AF', 10, 'activo'),
(935, 18, 'AG', 1, 'activo'),
(936, 18, 'AG', 2, 'activo'),
(937, 18, 'AG', 3, 'activo'),
(938, 18, 'AG', 4, 'activo'),
(939, 18, 'AG', 5, 'activo'),
(940, 18, 'AG', 6, 'activo'),
(941, 18, 'AG', 7, 'activo'),
(942, 18, 'AG', 8, 'activo'),
(943, 18, 'AG', 9, 'activo'),
(944, 18, 'AG', 10, 'activo'),
(945, 18, 'AH', 1, 'activo'),
(946, 18, 'AH', 2, 'activo'),
(947, 18, 'AH', 3, 'activo'),
(948, 18, 'AH', 4, 'activo'),
(949, 18, 'AH', 5, 'activo'),
(950, 18, 'AH', 6, 'activo'),
(951, 18, 'AH', 7, 'activo'),
(952, 18, 'AH', 8, 'activo'),
(953, 18, 'AH', 9, 'activo'),
(954, 18, 'AH', 10, 'activo'),
(955, 18, 'AI', 1, 'activo'),
(956, 18, 'AI', 2, 'activo'),
(957, 18, 'AI', 3, 'activo'),
(958, 18, 'AI', 4, 'activo'),
(959, 18, 'AI', 5, 'activo'),
(960, 18, 'AI', 6, 'activo'),
(961, 18, 'AI', 7, 'activo'),
(962, 18, 'AI', 8, 'activo'),
(963, 18, 'AI', 9, 'activo'),
(964, 18, 'AI', 10, 'activo'),
(965, 18, 'AJ', 1, 'activo'),
(966, 18, 'AJ', 2, 'activo'),
(967, 18, 'AJ', 3, 'activo'),
(968, 18, 'AJ', 4, 'activo'),
(969, 18, 'AJ', 5, 'activo'),
(970, 18, 'AJ', 6, 'activo'),
(971, 18, 'AJ', 7, 'activo'),
(972, 18, 'AJ', 8, 'activo'),
(973, 18, 'AJ', 9, 'activo'),
(974, 18, 'AJ', 10, 'activo'),
(975, 18, 'AK', 1, 'activo'),
(976, 18, 'AK', 2, 'activo'),
(977, 18, 'AK', 3, 'activo'),
(978, 18, 'AK', 4, 'activo'),
(979, 18, 'AK', 5, 'activo'),
(980, 18, 'AK', 6, 'activo'),
(981, 18, 'AK', 7, 'activo'),
(982, 18, 'AK', 8, 'activo'),
(983, 18, 'AK', 9, 'activo'),
(984, 18, 'AK', 10, 'activo'),
(985, 18, 'AL', 1, 'activo'),
(986, 18, 'AL', 2, 'activo'),
(992, 20, 'A', 1, 'activo'),
(993, 20, 'A', 2, 'activo'),
(994, 20, 'A', 3, 'activo'),
(995, 20, 'A', 4, 'activo'),
(996, 20, 'A', 5, 'activo'),
(997, 20, 'A', 6, 'activo'),
(998, 20, 'A', 7, 'activo'),
(999, 20, 'A', 8, 'activo'),
(1000, 20, 'A', 9, 'activo'),
(1001, 20, 'A', 10, 'activo'),
(1002, 20, 'B', 1, 'activo'),
(1003, 20, 'B', 2, 'activo'),
(1004, 20, 'B', 3, 'activo'),
(1005, 20, 'B', 4, 'activo'),
(1006, 20, 'B', 5, 'activo'),
(1007, 20, 'B', 6, 'activo'),
(1008, 20, 'B', 7, 'activo'),
(1009, 20, 'B', 8, 'activo'),
(1010, 20, 'B', 9, 'activo'),
(1011, 20, 'B', 10, 'activo'),
(1012, 20, 'C', 1, 'activo'),
(1013, 20, 'C', 2, 'activo'),
(1014, 20, 'C', 3, 'activo'),
(1015, 20, 'C', 4, 'activo'),
(1016, 20, 'C', 5, 'activo'),
(1017, 20, 'C', 6, 'activo'),
(1018, 20, 'C', 7, 'activo'),
(1019, 20, 'C', 8, 'activo'),
(1020, 20, 'C', 9, 'activo'),
(1021, 20, 'C', 10, 'activo'),
(1022, 20, 'D', 1, 'activo'),
(1023, 20, 'D', 2, 'activo'),
(1024, 20, 'D', 3, 'activo'),
(1025, 20, 'D', 4, 'activo'),
(1026, 20, 'D', 5, 'activo'),
(1027, 20, 'D', 6, 'activo'),
(1028, 20, 'D', 7, 'activo'),
(1029, 20, 'D', 8, 'activo'),
(1030, 20, 'D', 9, 'activo'),
(1031, 20, 'D', 10, 'activo'),
(1032, 20, 'E', 1, 'activo'),
(1033, 20, 'E', 2, 'activo'),
(1034, 20, 'E', 3, 'activo'),
(1035, 20, 'E', 4, 'activo'),
(1036, 20, 'E', 5, 'activo'),
(1037, 20, 'E', 6, 'activo'),
(1038, 20, 'E', 7, 'activo'),
(1039, 20, 'E', 8, 'activo'),
(1040, 20, 'E', 9, 'activo'),
(1041, 20, 'E', 10, 'activo'),
(1042, 20, 'F', 1, 'activo'),
(1043, 20, 'F', 2, 'activo'),
(1044, 20, 'F', 3, 'activo'),
(1045, 20, 'F', 4, 'activo'),
(1046, 20, 'F', 5, 'activo'),
(1047, 20, 'F', 6, 'activo'),
(1048, 20, 'F', 7, 'activo'),
(1049, 20, 'F', 8, 'activo'),
(1050, 20, 'F', 9, 'activo'),
(1051, 20, 'F', 10, 'activo'),
(1052, 20, 'G', 1, 'activo'),
(1053, 20, 'G', 2, 'activo'),
(1054, 20, 'G', 3, 'activo'),
(1055, 20, 'G', 4, 'activo'),
(1056, 20, 'G', 5, 'activo'),
(1057, 20, 'G', 6, 'activo'),
(1058, 20, 'G', 7, 'activo'),
(1059, 20, 'G', 8, 'activo'),
(1060, 20, 'G', 9, 'activo'),
(1061, 20, 'G', 10, 'activo'),
(1062, 20, 'H', 1, 'activo'),
(1063, 20, 'H', 2, 'activo'),
(1064, 20, 'H', 3, 'activo'),
(1065, 20, 'H', 4, 'activo'),
(1066, 20, 'H', 5, 'activo'),
(1067, 20, 'H', 6, 'activo'),
(1068, 20, 'H', 7, 'activo'),
(1069, 20, 'H', 8, 'activo'),
(1070, 20, 'H', 9, 'activo'),
(1071, 20, 'H', 10, 'activo'),
(1072, 20, 'I', 1, 'activo'),
(1073, 20, 'I', 2, 'activo'),
(1074, 20, 'I', 3, 'activo'),
(1075, 20, 'I', 4, 'activo'),
(1076, 20, 'I', 5, 'activo'),
(1077, 20, 'I', 6, 'activo'),
(1078, 20, 'I', 7, 'activo'),
(1079, 20, 'I', 8, 'activo'),
(1080, 20, 'I', 9, 'activo'),
(1081, 20, 'I', 10, 'activo'),
(1082, 20, 'J', 1, 'activo'),
(1083, 20, 'J', 2, 'activo'),
(1084, 20, 'J', 3, 'activo'),
(1085, 20, 'J', 4, 'activo'),
(1086, 20, 'J', 5, 'activo'),
(1087, 20, 'J', 6, 'activo'),
(1088, 20, 'J', 7, 'activo'),
(1089, 20, 'J', 8, 'activo'),
(1090, 20, 'J', 9, 'activo'),
(1091, 20, 'J', 10, 'activo'),
(1092, 20, 'K', 1, 'activo'),
(1093, 20, 'K', 2, 'activo'),
(1094, 20, 'K', 3, 'activo'),
(1095, 20, 'K', 4, 'activo'),
(1096, 20, 'K', 5, 'activo'),
(1097, 20, 'K', 6, 'activo'),
(1098, 20, 'K', 7, 'activo'),
(1099, 20, 'K', 8, 'activo'),
(1100, 20, 'K', 9, 'activo'),
(1101, 20, 'K', 10, 'activo'),
(1102, 20, 'L', 1, 'activo'),
(1103, 20, 'L', 2, 'activo'),
(1104, 20, 'L', 3, 'activo'),
(1105, 20, 'L', 4, 'activo'),
(1106, 20, 'L', 5, 'activo'),
(1107, 20, 'L', 6, 'activo'),
(1108, 20, 'L', 7, 'activo'),
(1109, 20, 'L', 8, 'activo'),
(1110, 20, 'L', 9, 'activo'),
(1111, 20, 'L', 10, 'activo'),
(1112, 20, 'M', 1, 'activo'),
(1113, 20, 'M', 2, 'activo'),
(1114, 20, 'M', 3, 'activo'),
(1115, 20, 'M', 4, 'activo'),
(1116, 20, 'M', 5, 'activo'),
(1117, 20, 'M', 6, 'activo'),
(1118, 20, 'M', 7, 'activo'),
(1119, 20, 'M', 8, 'activo'),
(1120, 20, 'M', 9, 'activo'),
(1121, 20, 'M', 10, 'activo'),
(1122, 20, 'N', 1, 'activo'),
(1123, 20, 'N', 2, 'activo'),
(1124, 20, 'N', 3, 'activo'),
(1125, 20, 'N', 4, 'activo'),
(1126, 20, 'N', 5, 'activo'),
(1127, 20, 'N', 6, 'activo'),
(1128, 20, 'N', 7, 'activo'),
(1129, 20, 'N', 8, 'activo'),
(1130, 20, 'N', 9, 'activo'),
(1131, 20, 'N', 10, 'activo'),
(1132, 20, 'O', 1, 'activo'),
(1133, 20, 'O', 2, 'activo'),
(1134, 20, 'O', 3, 'activo'),
(1135, 20, 'O', 4, 'activo'),
(1136, 20, 'O', 5, 'activo'),
(1137, 20, 'O', 6, 'activo'),
(1138, 20, 'O', 7, 'activo'),
(1139, 20, 'O', 8, 'activo'),
(1140, 20, 'O', 9, 'activo'),
(1141, 20, 'O', 10, 'activo'),
(1142, 20, 'P', 1, 'activo'),
(1143, 20, 'P', 2, 'activo'),
(1144, 20, 'P', 3, 'activo'),
(1145, 20, 'P', 4, 'activo'),
(1146, 20, 'P', 5, 'activo'),
(1147, 20, 'P', 6, 'activo'),
(1148, 20, 'P', 7, 'activo'),
(1149, 20, 'P', 8, 'activo'),
(1150, 20, 'P', 9, 'activo'),
(1151, 20, 'P', 10, 'activo'),
(1152, 20, 'Q', 1, 'activo'),
(1153, 20, 'Q', 2, 'activo'),
(1154, 20, 'Q', 3, 'activo'),
(1155, 20, 'Q', 4, 'activo'),
(1156, 20, 'Q', 5, 'activo'),
(1157, 20, 'Q', 6, 'activo'),
(1158, 20, 'Q', 7, 'activo'),
(1159, 20, 'Q', 8, 'activo'),
(1160, 20, 'Q', 9, 'activo'),
(1161, 20, 'Q', 10, 'activo'),
(1162, 20, 'R', 1, 'activo'),
(1163, 20, 'R', 2, 'activo'),
(1164, 20, 'R', 3, 'activo'),
(1165, 20, 'R', 4, 'activo'),
(1166, 20, 'R', 5, 'activo'),
(1167, 20, 'R', 6, 'activo'),
(1168, 20, 'R', 7, 'activo'),
(1169, 20, 'R', 8, 'activo'),
(1170, 20, 'R', 9, 'activo'),
(1171, 20, 'R', 10, 'activo'),
(1172, 20, 'S', 1, 'activo'),
(1173, 20, 'S', 2, 'activo'),
(1174, 20, 'S', 3, 'activo'),
(1175, 20, 'S', 4, 'activo'),
(1176, 20, 'S', 5, 'activo'),
(1177, 20, 'S', 6, 'activo'),
(1178, 20, 'S', 7, 'activo'),
(1179, 20, 'S', 8, 'activo'),
(1180, 20, 'S', 9, 'activo'),
(1181, 20, 'S', 10, 'activo'),
(1182, 20, 'T', 1, 'activo'),
(1183, 20, 'T', 2, 'activo'),
(1184, 20, 'T', 3, 'activo'),
(1185, 20, 'T', 4, 'activo'),
(1186, 20, 'T', 5, 'activo'),
(1187, 20, 'T', 6, 'activo'),
(1188, 20, 'T', 7, 'activo'),
(1189, 20, 'T', 8, 'activo'),
(1190, 20, 'T', 9, 'activo'),
(1191, 20, 'T', 10, 'activo'),
(1192, 20, 'U', 1, 'activo'),
(1193, 20, 'U', 2, 'activo'),
(1194, 20, 'U', 3, 'activo'),
(1195, 20, 'U', 4, 'activo'),
(1196, 20, 'U', 5, 'activo'),
(1197, 20, 'U', 6, 'activo'),
(1198, 20, 'U', 7, 'activo'),
(1199, 20, 'U', 8, 'activo'),
(1200, 20, 'U', 9, 'activo'),
(1201, 20, 'U', 10, 'activo'),
(1202, 20, 'V', 1, 'activo'),
(1203, 20, 'V', 2, 'activo'),
(1204, 20, 'V', 3, 'activo'),
(1205, 20, 'V', 4, 'activo'),
(1206, 20, 'V', 5, 'activo'),
(1207, 20, 'V', 6, 'activo'),
(1208, 20, 'V', 7, 'activo'),
(1209, 20, 'V', 8, 'activo'),
(1210, 20, 'V', 9, 'activo'),
(1211, 20, 'V', 10, 'activo'),
(1212, 20, 'W', 1, 'activo'),
(1213, 20, 'W', 2, 'activo'),
(1214, 20, 'W', 3, 'activo'),
(1215, 20, 'W', 4, 'activo'),
(1216, 20, 'W', 5, 'activo'),
(1217, 20, 'W', 6, 'activo'),
(1218, 20, 'W', 7, 'activo'),
(1219, 20, 'W', 8, 'activo'),
(1220, 20, 'W', 9, 'activo'),
(1221, 20, 'W', 10, 'activo'),
(1222, 20, 'X', 1, 'activo'),
(1223, 20, 'X', 2, 'activo'),
(1224, 20, 'X', 3, 'activo'),
(1225, 20, 'X', 4, 'activo'),
(1226, 20, 'X', 5, 'activo'),
(1227, 20, 'X', 6, 'activo'),
(1228, 20, 'X', 7, 'activo'),
(1229, 20, 'X', 8, 'activo'),
(1230, 20, 'X', 9, 'activo'),
(1231, 20, 'X', 10, 'activo'),
(1232, 20, 'Y', 1, 'activo'),
(1233, 20, 'Y', 2, 'activo'),
(1234, 20, 'Y', 3, 'activo'),
(1235, 20, 'Y', 4, 'activo'),
(1236, 20, 'Y', 5, 'activo'),
(1237, 20, 'Y', 6, 'activo'),
(1238, 20, 'Y', 7, 'activo'),
(1239, 20, 'Y', 8, 'activo'),
(1240, 20, 'Y', 9, 'activo'),
(1241, 20, 'Y', 10, 'activo'),
(1247, 20, 'Z', 1, 'activo'),
(1248, 20, 'Z', 2, 'activo'),
(1249, 20, 'Z', 3, 'activo'),
(1250, 20, 'Z', 4, 'activo'),
(1251, 20, 'Z', 5, 'activo'),
(1252, 20, 'Z', 6, 'activo'),
(1253, 20, 'Z', 7, 'activo'),
(1254, 20, 'Z', 8, 'activo'),
(1255, 20, 'Z', 9, 'activo'),
(1256, 20, 'Z', 10, 'activo'),
(1257, 20, 'AA', 1, 'activo'),
(1258, 20, 'AA', 2, 'activo'),
(1259, 20, 'AA', 3, 'activo'),
(1260, 20, 'AA', 4, 'activo'),
(1261, 20, 'AA', 5, 'activo'),
(1262, 20, 'AA', 6, 'activo'),
(1263, 20, 'AA', 7, 'activo'),
(1264, 20, 'AA', 8, 'activo'),
(1265, 20, 'AA', 9, 'activo'),
(1266, 20, 'AA', 10, 'activo'),
(1267, 20, 'AB', 1, 'activo'),
(1268, 20, 'AB', 2, 'activo'),
(1269, 20, 'AB', 3, 'activo'),
(1270, 20, 'AB', 4, 'activo'),
(1271, 20, 'AB', 5, 'activo'),
(1272, 20, 'AB', 6, 'activo'),
(1273, 20, 'AB', 7, 'activo'),
(1274, 20, 'AB', 8, 'activo'),
(1275, 20, 'AB', 9, 'activo'),
(1276, 20, 'AB', 10, 'activo'),
(1277, 20, 'AC', 1, 'activo'),
(1278, 20, 'AC', 2, 'activo'),
(1279, 20, 'AC', 3, 'activo'),
(1280, 20, 'AC', 4, 'activo'),
(1281, 20, 'AC', 5, 'activo'),
(1282, 20, 'AC', 6, 'activo'),
(1283, 20, 'AC', 7, 'activo'),
(1284, 20, 'AC', 8, 'activo'),
(1285, 20, 'AC', 9, 'activo'),
(1286, 20, 'AC', 10, 'activo'),
(1287, 20, 'AD', 1, 'activo'),
(1288, 20, 'AD', 2, 'activo'),
(1289, 20, 'AD', 3, 'activo'),
(1290, 20, 'AD', 4, 'activo'),
(1291, 20, 'AD', 5, 'activo'),
(1292, 20, 'AD', 6, 'activo'),
(1310, 19, 'A', 1, 'activo'),
(1311, 19, 'A', 2, 'activo'),
(1312, 19, 'A', 3, 'activo'),
(1313, 19, 'A', 4, 'activo'),
(1314, 19, 'A', 5, 'activo'),
(1315, 19, 'A', 6, 'activo'),
(1316, 19, 'A', 7, 'activo'),
(1317, 19, 'A', 8, 'activo'),
(1318, 19, 'A', 9, 'activo'),
(1319, 19, 'A', 10, 'activo'),
(1320, 19, 'B', 1, 'activo'),
(1321, 19, 'B', 2, 'activo'),
(1322, 19, 'B', 3, 'activo'),
(1323, 19, 'B', 4, 'activo'),
(1324, 19, 'B', 5, 'activo'),
(1325, 19, 'B', 6, 'activo'),
(1326, 19, 'B', 7, 'activo'),
(1327, 19, 'B', 8, 'activo'),
(1328, 19, 'B', 9, 'activo'),
(1329, 19, 'B', 10, 'activo'),
(1330, 19, 'C', 1, 'activo'),
(1331, 19, 'C', 2, 'activo'),
(1332, 19, 'C', 3, 'activo'),
(1333, 19, 'C', 4, 'activo'),
(1334, 19, 'C', 5, 'activo'),
(1335, 19, 'C', 6, 'activo'),
(1336, 19, 'C', 7, 'activo'),
(1337, 19, 'C', 8, 'activo'),
(1338, 19, 'C', 9, 'activo'),
(1339, 19, 'C', 10, 'activo'),
(1340, 19, 'D', 1, 'activo'),
(1341, 19, 'D', 2, 'activo'),
(1342, 19, 'D', 3, 'activo'),
(1343, 19, 'D', 4, 'activo'),
(1344, 19, 'D', 5, 'activo'),
(1345, 19, 'D', 6, 'activo'),
(1346, 19, 'D', 7, 'activo'),
(1347, 19, 'D', 8, 'activo'),
(1348, 19, 'D', 9, 'activo'),
(1349, 19, 'D', 10, 'activo'),
(1350, 19, 'E', 1, 'activo'),
(1351, 19, 'E', 2, 'activo'),
(1352, 19, 'E', 3, 'activo'),
(1353, 19, 'E', 4, 'activo'),
(1354, 19, 'E', 5, 'activo'),
(1355, 19, 'E', 6, 'activo'),
(1356, 19, 'E', 7, 'activo'),
(1357, 19, 'E', 8, 'activo'),
(1358, 19, 'E', 9, 'activo'),
(1359, 19, 'E', 10, 'activo'),
(1360, 19, 'F', 1, 'activo'),
(1361, 19, 'F', 2, 'activo'),
(1362, 19, 'F', 3, 'activo'),
(1363, 19, 'F', 4, 'activo'),
(1364, 19, 'F', 5, 'activo'),
(1365, 19, 'F', 6, 'activo'),
(1366, 19, 'F', 7, 'activo'),
(1367, 19, 'F', 8, 'activo'),
(1368, 19, 'F', 9, 'activo'),
(1369, 19, 'F', 10, 'activo'),
(1370, 19, 'G', 1, 'activo'),
(1371, 19, 'G', 2, 'activo'),
(1372, 19, 'G', 3, 'activo'),
(1373, 19, 'G', 4, 'activo'),
(1374, 19, 'G', 5, 'activo'),
(1375, 19, 'G', 6, 'activo'),
(1376, 19, 'G', 7, 'activo'),
(1377, 19, 'G', 8, 'activo'),
(1378, 19, 'G', 9, 'activo'),
(1379, 19, 'G', 10, 'activo'),
(1380, 19, 'H', 1, 'activo'),
(1381, 19, 'H', 2, 'activo'),
(1382, 19, 'H', 3, 'activo'),
(1383, 19, 'H', 4, 'activo'),
(1384, 19, 'H', 5, 'activo'),
(1385, 19, 'H', 6, 'activo'),
(1386, 19, 'H', 7, 'activo'),
(1387, 19, 'H', 8, 'activo'),
(1388, 19, 'H', 9, 'activo'),
(1389, 19, 'H', 10, 'activo'),
(1390, 19, 'I', 1, 'activo'),
(1391, 19, 'I', 2, 'activo'),
(1392, 19, 'I', 3, 'activo'),
(1393, 19, 'I', 4, 'activo'),
(1394, 19, 'I', 5, 'activo'),
(1395, 19, 'I', 6, 'activo'),
(1396, 19, 'I', 7, 'activo'),
(1397, 19, 'I', 8, 'activo'),
(1398, 19, 'I', 9, 'activo'),
(1399, 19, 'I', 10, 'activo'),
(1400, 19, 'J', 1, 'activo'),
(1401, 19, 'J', 2, 'activo'),
(1402, 19, 'J', 3, 'activo'),
(1403, 19, 'J', 4, 'activo'),
(1404, 19, 'J', 5, 'activo'),
(1405, 19, 'J', 6, 'activo'),
(1406, 19, 'J', 7, 'activo'),
(1407, 19, 'J', 8, 'activo'),
(1408, 19, 'J', 9, 'activo'),
(1409, 19, 'J', 10, 'activo'),
(1410, 19, 'K', 1, 'activo'),
(1411, 19, 'K', 2, 'activo'),
(1412, 19, 'K', 3, 'activo'),
(1413, 19, 'K', 4, 'activo'),
(1414, 19, 'K', 5, 'activo'),
(1415, 19, 'K', 6, 'activo'),
(1416, 19, 'K', 7, 'activo'),
(1417, 19, 'K', 8, 'activo'),
(1418, 19, 'K', 9, 'activo'),
(1419, 19, 'K', 10, 'activo'),
(1420, 19, 'L', 1, 'activo'),
(1421, 19, 'L', 2, 'activo'),
(1422, 19, 'L', 3, 'activo'),
(1423, 19, 'L', 4, 'activo'),
(1424, 19, 'L', 5, 'activo'),
(1425, 19, 'L', 6, 'activo'),
(1426, 19, 'L', 7, 'activo'),
(1427, 19, 'L', 8, 'activo'),
(1428, 19, 'L', 9, 'activo'),
(1429, 19, 'L', 10, 'activo'),
(1430, 19, 'M', 1, 'activo'),
(1431, 19, 'M', 2, 'activo'),
(1432, 19, 'M', 3, 'activo'),
(1433, 19, 'M', 4, 'activo'),
(1434, 19, 'M', 5, 'activo'),
(1435, 19, 'M', 6, 'activo'),
(1436, 19, 'M', 7, 'activo'),
(1437, 19, 'M', 8, 'activo'),
(1438, 19, 'M', 9, 'activo'),
(1439, 19, 'M', 10, 'activo'),
(1440, 19, 'N', 1, 'activo'),
(1441, 19, 'N', 2, 'activo'),
(1442, 19, 'N', 3, 'activo'),
(1443, 19, 'N', 4, 'activo'),
(1444, 19, 'N', 5, 'activo'),
(1445, 19, 'N', 6, 'activo'),
(1446, 19, 'N', 7, 'activo'),
(1447, 19, 'N', 8, 'activo'),
(1448, 19, 'N', 9, 'activo'),
(1449, 19, 'N', 10, 'activo'),
(1450, 19, 'O', 1, 'activo'),
(1451, 19, 'O', 2, 'activo'),
(1452, 19, 'O', 3, 'activo'),
(1453, 19, 'O', 4, 'activo'),
(1454, 19, 'O', 5, 'activo'),
(1455, 19, 'O', 6, 'activo'),
(1456, 19, 'O', 7, 'activo'),
(1457, 19, 'O', 8, 'activo'),
(1458, 19, 'O', 9, 'activo'),
(1459, 19, 'O', 10, 'activo'),
(1460, 19, 'P', 1, 'activo'),
(1461, 19, 'P', 2, 'activo'),
(1462, 19, 'P', 3, 'activo'),
(1463, 19, 'P', 4, 'activo'),
(1464, 19, 'P', 5, 'activo'),
(1465, 19, 'P', 6, 'activo'),
(1466, 19, 'P', 7, 'activo'),
(1467, 19, 'P', 8, 'activo'),
(1468, 19, 'P', 9, 'activo'),
(1469, 19, 'P', 10, 'activo'),
(1470, 19, 'Q', 1, 'activo'),
(1471, 19, 'Q', 2, 'activo'),
(1472, 19, 'Q', 3, 'activo'),
(1473, 19, 'Q', 4, 'activo'),
(1474, 19, 'Q', 5, 'activo'),
(1475, 19, 'Q', 6, 'activo'),
(1476, 19, 'Q', 7, 'activo'),
(1477, 19, 'Q', 8, 'activo'),
(1478, 19, 'Q', 9, 'activo'),
(1479, 19, 'Q', 10, 'activo'),
(1480, 19, 'R', 1, 'activo'),
(1481, 19, 'R', 2, 'activo'),
(1482, 19, 'R', 3, 'activo'),
(1483, 19, 'R', 4, 'activo'),
(1484, 19, 'R', 5, 'activo'),
(1485, 19, 'R', 6, 'activo'),
(1486, 19, 'R', 7, 'activo'),
(1487, 19, 'R', 8, 'activo'),
(1488, 19, 'R', 9, 'activo'),
(1489, 19, 'R', 10, 'activo'),
(1490, 19, 'S', 1, 'activo'),
(1491, 19, 'S', 2, 'activo'),
(1492, 19, 'S', 3, 'activo'),
(1493, 19, 'S', 4, 'activo'),
(1494, 19, 'S', 5, 'activo'),
(1495, 19, 'S', 6, 'activo'),
(1496, 19, 'S', 7, 'activo'),
(1497, 19, 'S', 8, 'activo'),
(1498, 19, 'S', 9, 'activo'),
(1499, 19, 'S', 10, 'activo'),
(1500, 19, 'T', 1, 'activo'),
(1501, 19, 'T', 2, 'activo'),
(1502, 19, 'T', 3, 'activo'),
(1503, 19, 'T', 4, 'activo'),
(1504, 19, 'T', 5, 'activo'),
(1505, 19, 'T', 6, 'activo'),
(1506, 19, 'T', 7, 'activo'),
(1507, 19, 'T', 8, 'activo'),
(1508, 19, 'T', 9, 'activo'),
(1509, 19, 'T', 10, 'activo'),
(1510, 19, 'U', 1, 'activo'),
(1511, 19, 'U', 2, 'activo'),
(1512, 19, 'U', 3, 'activo'),
(1513, 19, 'U', 4, 'activo'),
(1514, 19, 'U', 5, 'activo'),
(1515, 19, 'U', 6, 'activo'),
(1516, 19, 'U', 7, 'activo'),
(1517, 19, 'U', 8, 'activo'),
(1518, 19, 'U', 9, 'activo'),
(1519, 19, 'U', 10, 'activo'),
(1520, 19, 'V', 1, 'activo'),
(1521, 19, 'V', 2, 'activo'),
(1522, 19, 'V', 3, 'activo'),
(1523, 19, 'V', 4, 'activo'),
(1524, 19, 'V', 5, 'activo'),
(1525, 19, 'V', 6, 'activo'),
(1526, 19, 'V', 7, 'activo'),
(1527, 19, 'V', 8, 'activo'),
(1528, 19, 'V', 9, 'activo'),
(1529, 19, 'V', 10, 'activo'),
(1530, 19, 'W', 1, 'activo'),
(1531, 19, 'W', 2, 'activo'),
(1532, 19, 'W', 3, 'activo'),
(1533, 19, 'W', 4, 'activo'),
(1534, 19, 'W', 5, 'activo'),
(1535, 19, 'W', 6, 'activo'),
(1536, 19, 'W', 7, 'activo'),
(1537, 19, 'W', 8, 'activo'),
(1538, 19, 'W', 9, 'activo'),
(1539, 19, 'W', 10, 'activo'),
(1540, 19, 'X', 1, 'activo'),
(1541, 19, 'X', 2, 'activo'),
(1542, 21, 'A', 1, 'activo'),
(1543, 21, 'A', 2, 'activo'),
(1545, 22, 'A', 1, 'activo'),
(1546, 22, 'A', 2, 'activo'),
(1547, 22, 'A', 3, 'activo'),
(1548, 22, 'A', 4, 'activo'),
(1549, 22, 'A', 5, 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boleto`
--

CREATE TABLE `boleto` (
  `id_boleto` int(11) NOT NULL,
  `id_fecha` int(11) NOT NULL,
  `id_zona` int(11) NOT NULL,
  `id_asiento` int(11) DEFAULT NULL,
  `id_tipo_boleto` int(11) NOT NULL,
  `titular_id` int(11) NOT NULL,
  `codigo` varchar(100) NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  `estado` enum('emitido','utilizado','cancelado','transferido') NOT NULL DEFAULT 'emitido'
) ;

--
-- Volcado de datos para la tabla `boleto`
--

INSERT INTO `boleto` (`id_boleto`, `id_fecha`, `id_zona`, `id_asiento`, `id_tipo_boleto`, `titular_id`, `codigo`, `precio`, `estado`) VALUES
(5, 3, 3, NULL, 1, 4, '0004350847652810999318', 700.00, 'emitido'),
(6, 3, 3, NULL, 1, 4, '0008411596630005465957', 700.00, 'emitido'),
(7, 3, 3, NULL, 1, 4, '0008350925687692282519', 700.00, 'emitido'),
(8, 3, 2, NULL, 3, 7, '0003402284413002140353', 1400.00, 'emitido'),
(9, 3, 2, NULL, 3, 7, '0001736423151064334830', 1400.00, 'emitido'),
(10, 12, 12, 51, 1, 4, '0001198001491769772621', 80.00, 'emitido'),
(11, 12, 12, 52, 1, 4, '0007732700010115121952', 80.00, 'emitido'),
(12, 15, 13, 178, 1, 7, '0003375329505334150562', 80.00, 'emitido'),
(13, 15, 13, 187, 1, 7, '0003522951812330966292', 80.00, 'emitido'),
(14, 15, 13, 212, 1, 7, '0002258040426055615122', 80.00, 'emitido'),
(15, 15, 13, 213, 1, 7, '0000505091962455017948', 80.00, 'emitido'),
(16, 15, 13, 218, 1, 7, '0008683882304840223682', 80.00, 'emitido'),
(17, 15, 13, 227, 1, 7, '0005472775966438541134', 80.00, 'emitido'),
(18, 14, 13, 178, 1, 4, '0000042764737854130667', 80.00, 'emitido'),
(19, 14, 13, 179, 1, 4, '0008790737464837033730', 80.00, 'emitido'),
(20, 14, 13, 180, 1, 4, '0002574612921352669533', 80.00, 'emitido'),
(21, 14, 13, 221, 1, 7, '0008097670331255637706', 80.00, 'emitido'),
(22, 14, 13, 222, 1, 7, '0008651881016285349585', 80.00, 'emitido'),
(23, 14, 13, 223, 1, 7, '0000850111164826994935', 80.00, 'emitido'),
(24, 14, 13, 224, 1, 7, '0005465940202963290331', 80.00, 'emitido'),
(25, 13, 13, 212, 1, 4, '0005356160499444369263', 90.00, 'emitido'),
(26, 13, 13, 213, 1, 4, '0006688652863670600320', 90.00, 'emitido'),
(27, 18, 17, 229, 2, 4, '0002869203064386831001', 1860.00, 'emitido'),
(28, 18, 17, 230, 2, 4, '0004619049702107661696', 1860.00, 'emitido'),
(29, 18, 17, 231, 2, 4, '0006006708996952178772', 1860.00, 'emitido'),
(30, 19, 21, 1542, 1, 1, '0002606063901700671798', 700.00, 'emitido'),
(31, 19, 21, 1543, 1, 1, '0003983067483741635565', 700.00, 'emitido'),
(32, 19, 22, 1545, 1, 1, '0004636975682435498675', 70000.00, 'emitido'),
(33, 19, 22, 1546, 1, 1, '0002405635326091938546', 70000.00, 'emitido'),
(34, 19, 22, 1547, 1, 1, '0004105449750090302399', 70000.00, 'emitido'),
(35, 19, 22, 1548, 1, 1, '0003053049979200030816', 70000.00, 'emitido'),
(36, 19, 22, 1549, 1, 1, '0006722885854259003772', 70000.00, 'emitido'),
(37, 22, 12, 86, 1, 1, '0004168778816182177543', 89.00, 'emitido'),
(38, 22, 12, 87, 1, 1, '0001900255095140008647', 89.00, 'emitido');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`, `estado`) VALUES
(1, 'Conciertos', 'Conciertos y presentaciones musicales', 'activo'),
(2, 'Deportes', 'Partidos y competencias deportivas', 'activo'),
(3, 'Teatro', 'Obras teatrales y espectculos escnicos', 'activo'),
(4, 'Cine', 'Proyecciones y funciones cinematogrficas', 'activo'),
(5, 'Festivales', 'Festivales musicales y culturales', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra`
--

CREATE TABLE `compra` (
  `id_compra` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_reserva` bigint(20) DEFAULT NULL,
  `fecha_compra` datetime DEFAULT current_timestamp(),
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `descuento` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cargos` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `moneda` char(3) NOT NULL DEFAULT 'MXN',
  `estado` enum('pendiente','pagada','cancelada','reembolsada') NOT NULL DEFAULT 'pendiente',
  `fecha_confirmacion` datetime DEFAULT NULL,
  `referencia_simulada` char(36) DEFAULT NULL,
  `evento_simulado` varchar(150) DEFAULT NULL,
  `seleccion_simulada` text DEFAULT NULL,
  `vence_simulado_ms` bigint(20) DEFAULT NULL,
  `cancelacion_solicitada_ms` bigint(20) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `compra`
--

INSERT INTO `compra` (`id_compra`, `id_usuario`, `id_reserva`, `fecha_compra`, `subtotal`, `descuento`, `cargos`, `total`, `moneda`, `estado`, `fecha_confirmacion`, `referencia_simulada`, `evento_simulado`, `seleccion_simulada`, `vence_simulado_ms`, `cancelacion_solicitada_ms`) VALUES
(2, 4, NULL, '2026-11-29 21:59:50', 5600.00, 0.00, 0.00, 5600.00, 'MXN', 'pagada', '2026-11-29 15:59:50', '5e2e59ca-f616-4c9d-b7f9-1cabc74f1f16', 'COCACOLA FEST', '?funcion=3&zona=1&cantidad=2', 1796075990375, NULL),
(5, 4, NULL, '2026-11-29 22:17:06', 1400.00, 0.00, 0.00, 1400.00, 'MXN', 'pagada', '2026-11-29 16:17:06', 'c0f76c78-e109-4d76-9318-7cbc29ac9a4f', 'COCACOLA FEST', '?funcion=3&zona=3&cantidad=2', 1796077026829, NULL),
(6, 4, NULL, '2026-11-29 22:24:28', 700.00, 0.00, 0.00, 700.00, 'MXN', 'pagada', '2026-11-29 16:24:28', '10612096-41bb-471a-833f-8a287aff1d38', 'COCACOLA FEST', '?funcion=3&zona=3&cantidad=1', 1796077468637, NULL),
(7, 7, NULL, '2026-11-29 22:34:50', 1400.00, 0.00, 0.00, 1400.00, 'MXN', 'pagada', '2026-11-29 16:34:50', '7d958c84-7a48-40bf-8d68-65cf849e6249', 'COCACOLA FEST', '?funcion=3&zona=2&cantidad=1', 1796078090888, 1795991962445),
(8, 7, NULL, '2026-11-29 22:39:08', 1400.00, 0.00, 0.00, 1400.00, 'MXN', 'pagada', '2026-11-29 16:39:08', '8f7cb44b-0a72-425f-aadb-bdd2f43a3e6e', 'COCACOLA FEST', '?funcion=3&zona=2&cantidad=1', 1796078348437, 1795991965688),
(9, 4, NULL, '2026-11-29 23:03:21', 1500.00, 0.00, 0.00, 1500.00, 'MXN', 'pendiente', NULL, '77ffb8ee-a3e5-4d56-bf97-e4d6a26afee8', 'Tecate Pal Norte 3 días', '?funcion=6&zona=11&cantidad=1', 1796079801846, NULL),
(10, 4, NULL, '2026-11-29 23:03:42', 1500.00, 0.00, 0.00, 1500.00, 'MXN', 'pendiente', NULL, '88dc7382-b7b6-476e-8bab-cb2f9284f5dc', 'Tecate Pal Norte 3 días', '?funcion=6&zona=11&cantidad=1', 1796079822306, NULL),
(11, 4, NULL, '2026-11-30 15:23:26', 7500.00, 0.00, 0.00, 7500.00, 'MXN', 'pendiente', NULL, 'a2f8be59-cbea-472a-a2b0-775157321f44', 'Tecate Pal Norte 3 días', '?funcion=6&zona=11&cantidad=5', 1796138606768, NULL),
(12, 4, NULL, '2026-12-01 02:33:20', 160.00, 0.00, 0.00, 160.00, 'MXN', 'pagada', '2026-11-30 20:33:20', '9e64590c-61c9-407a-9793-ea9d92a3e37e', 'Avengers: Doomsday', '?funcion=12&zona=12&asiento=51&asiento=52', 1796178800342, NULL),
(13, 4, NULL, '2026-12-01 03:57:14', 180.00, 0.00, 0.00, 180.00, 'MXN', 'pendiente', NULL, '0ba3dca5-3848-446e-bf6d-e472a8f89d27', 'La venganza del Charro Negro', '?funcion=13&zona=13&asiento=178&asiento=179', 1796183834737, NULL),
(14, 7, NULL, '2026-12-01 04:20:02', 480.00, 0.00, 0.00, 480.00, 'MXN', 'pagada', '2026-11-30 22:20:02', '7a900a6d-9ad1-4dcb-b3d8-931aa078ded2', 'La venganza del Charro Negro', '?funcion=15&zona=13&asiento=178&asiento=187&asiento=212&asiento=213&asiento=218&asiento=227', 1796185202508, 1796100245695),
(15, 4, NULL, '2026-12-01 04:37:34', 240.00, 0.00, 0.00, 240.00, 'MXN', 'pagada', '2026-11-30 22:37:34', 'c3b2ce87-ae3c-4d1a-b9ef-834fd694bbef', 'La venganza del Charro Negro', '?funcion=14&zona=13&asiento=178&asiento=179&asiento=180', 1796186254553, NULL),
(16, 7, NULL, '2026-12-01 04:43:27', 320.00, 0.00, 0.00, 320.00, 'MXN', 'pagada', '2026-11-30 22:43:27', 'b58e4f87-8e3b-431c-ae7f-874731731d5d', 'La venganza del Charro Negro', '?funcion=14&zona=13&asiento=221&asiento=222&asiento=223&asiento=224', 1796186607602, 1796100220555),
(17, 4, NULL, '2026-12-01 05:03:15', 180.00, 0.00, 0.00, 180.00, 'MXN', 'pendiente', NULL, 'ffab0e89-916a-4e52-844c-4cecd88bf608', 'La venganza del Charro Negro', '?funcion=13&zona=13&asiento=212&asiento=213', 1796187795851, NULL),
(18, 4, NULL, '2026-12-01 05:04:22', 180.00, 0.00, 0.00, 180.00, 'MXN', 'pagada', '2026-11-30 23:04:22', '17805abb-eeba-4fad-b8e4-ba862d28d143', 'La venganza del Charro Negro', '?funcion=13&zona=13&asiento=212&asiento=213', 1796187862226, NULL),
(19, 4, NULL, '2026-12-01 18:30:47', 180.00, 0.00, 0.00, 180.00, 'MXN', 'pendiente', NULL, 'cb26e59e-3743-4641-ba5a-b93bb0e66bf8', 'La venganza del Charro Negro', '?funcion=13&zona=13&asiento=178&asiento=180', 1796236247072, NULL),
(20, 4, NULL, '2026-12-01 18:41:48', 180.00, 0.00, 0.00, 180.00, 'MXN', 'pendiente', NULL, '2f4769e1-eff5-4cad-997c-9134cc25d233', 'La venganza del Charro Negro', '?funcion=13&zona=13&asiento=178&asiento=179', 1796236908339, NULL),
(21, 4, NULL, '2026-12-02 00:46:33', 5580.00, 0.00, 0.00, 5580.00, 'MXN', 'pagada', '2026-12-01 18:46:33', '749593ab-d8f3-4956-a255-b4d4325fc86f', 'El Rey León', '?funcion=18&zona=17&asiento=229&asiento=230&asiento=231', 1796258793514, NULL),
(22, 1, NULL, '2026-12-04 05:01:39', 1400.00, 0.00, 0.00, 1400.00, 'MXN', 'pagada', '2026-12-03 23:01:39', 'f24b089c-cede-42b5-bb90-15919ff6b814', 'Cruz azul Vs Toluca', '?funcion=19&zona=21&asiento=1542&asiento=1543', 1796446899933, NULL),
(23, 1, NULL, '2026-12-04 05:02:43', 350000.00, 0.00, 0.00, 350000.00, 'MXN', 'pagada', '2026-12-03 23:02:43', 'a52e8b1f-4301-4237-86ee-ac838050c093', 'Cruz azul Vs Toluca', '?funcion=19&zona=22&asiento=1545&asiento=1546&asiento=1547&asiento=1548&asiento=1549', 1796446963246, NULL),
(24, 1, NULL, '2026-12-05 02:10:46', 178.00, 0.00, 0.00, 178.00, 'MXN', 'pagada', '2026-12-04 20:10:46', '1b00fcb8-e5ad-4201-a9d7-9153592dc797', 'Spiderman un Nuevo Día.', '?funcion=22&zona=12&asiento=86&asiento=87', 1796523046024, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_compra`
--

CREATE TABLE `detalle_compra` (
  `id_detalle` int(11) NOT NULL,
  `id_compra` int(11) NOT NULL,
  `id_boleto` int(11) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL
) ;

--
-- Volcado de datos para la tabla `detalle_compra`
--

INSERT INTO `detalle_compra` (`id_detalle`, `id_compra`, `id_boleto`, `precio_unitario`) VALUES
(4, 5, 5, 700.00),
(5, 5, 6, 700.00),
(6, 6, 7, 700.00),
(7, 7, 8, 1400.00),
(8, 8, 9, 1400.00),
(9, 12, 10, 80.00),
(10, 12, 11, 80.00),
(11, 14, 12, 80.00),
(12, 14, 13, 80.00),
(13, 14, 14, 80.00),
(14, 14, 15, 80.00),
(15, 14, 16, 80.00),
(16, 14, 17, 80.00),
(17, 15, 18, 80.00),
(18, 15, 19, 80.00),
(19, 15, 20, 80.00),
(20, 16, 21, 80.00),
(21, 16, 22, 80.00),
(22, 16, 23, 80.00),
(23, 16, 24, 80.00),
(24, 18, 25, 90.00),
(25, 18, 26, 90.00),
(26, 21, 27, 1860.00),
(27, 21, 28, 1860.00),
(28, 21, 29, 1860.00),
(29, 22, 30, 700.00),
(30, 22, 31, 700.00),
(31, 23, 32, 70000.00),
(32, 23, 33, 70000.00),
(33, 23, 34, 70000.00),
(34, 23, 35, 70000.00),
(35, 23, 36, 70000.00),
(36, 24, 37, 89.00),
(37, 24, 38, 89.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_paquete`
--

CREATE TABLE `detalle_paquete` (
  `id_detalle_paquete` int(11) NOT NULL,
  `id_paquete` int(11) NOT NULL,
  `id_tipo_boleto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id_evento` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `id_organizador` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('activo','inactivo','cancelado') DEFAULT 'activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `evento`
--

INSERT INTO `evento` (`id_evento`, `id_categoria`, `id_organizador`, `nombre`, `descripcion`, `estado`) VALUES
(1, 1, 2, 'Festival de Musica 2027', 'Concierto de prueba para el sistema de boletera', 'cancelado'),
(2, 5, 1, 'COCACOLA FEST', 'FESTIVAL DE MUSICA, REGISTRAMOS PARTICIPACION DE DIFERENTES CANTANTES RECONOCIDOS, NO FALTES.', 'activo'),
(3, 5, 1, 'Tecate Pal Norte 3 días', 'Información importante\r\n\r\nLímite de edad: Todas las edades\r\n\r\nPagan boleto a partir de: Todos pagan boleto\r\n\r\nRestricciones: No ingresan cámaras fotográficas, de vídeo, profesionales, semi profesionales o con lente intercambiable, mascotas, alimentos, bebidas, armas\r\n\r\nInformación del evento\r\nSolo Admisión General', 'activo'),
(4, 5, 1, 'Tecate Pal Norte 3 días', 'Información importante\r\n\r\nLímite de edad: Todas las edades\r\n\r\nPagan boleto a partir de: Todos pagan boleto\r\n\r\nRestricciones: No ingresan cámaras fotográficas, de vídeo, profesionales, semi profesionales o con lente intercambiable, mascotas, alimentos, bebidas, armas\r\n\r\nInformación del evento\r\nSolo Admisión General\r\n\r\nTecate Pal Norte 2027', 'cancelado'),
(5, 5, 1, 'Tecate Pal Norte 3 días', 'Información importante\r\n\r\nLímite de edad: Todas las edades\r\n\r\nPagan boleto a partir de: Todos pagan boleto\r\n\r\nRestricciones: No ingresan cámaras fotográficas, de vídeo, profesionales, semi profesionales o con lente intercambiable, mascotas, alimentos, bebidas, armas\r\n\r\nInformación del evento\r\nSolo Admisión General\r\n\r\nTecate Pal Norte 2027', 'activo'),
(9, 4, 1, 'Avengers: Doomsday', 'Avengers: Doomsday ​ es una próxima película de superhéroes estadounidense basada en el equipo de superhéroes de Marvel Comics, los Vengadores.', 'activo'),
(10, 4, 1, 'La venganza del Charro Negro', 'La venganza del Charro Negro es una película animada mexicana de 2026 dirigida por Marvick Núñez y producida por Ánima Estudios y Videocine.\r\n\r\npelícula animada mexicana de 2026 dirigida por Marvick Núñez y producida por Ánima Estudios y Videocine. Es la octava entrega de la franquicia Las Leyendas.', 'activo'),
(11, 4, 1, 'Heart of the Beast', 'El veterano de las Fuerzas Especiales James Belmont y su perro de combate, Odin, deben confiar en su entrenamiento, en sus instintos y en el uno al otro para sobrevivir en la implacable naturaleza de Alaska.', 'activo'),
(12, 2, 1, 'Rayados de Monterrey vs. Chivas de Guadalajara', 'Liga Mx - Apertura 2026 (Semifinal.  Ida)', 'activo'),
(13, 3, 1, 'El Rey León', 'Información importante\r\n\r\nLímite de edad: Sin limite de edad\r\n\r\nPagan boleto a partir de: 3 años\r\n\r\nRestricciones: se prohíbe el ingreso de alimentos y/o bebidas ajenos al inmueble. Tambien se prohíbe el acceso de objetos voluminosos que puedan obstruir vista y/o pasillos al interior de la sala, cámaras fotográficas o de video.\r\n\r\nLímite de acceso: Una vez iniciada la función, se dará acceso a sala en un momento adecuado.\r\n\r\nServicios: Barras de snacks y bebidas, venta de mercancía oficial, sanitarios, stands para toma de fotos.\r\n\r\nDuración aproximada: Aproximadamente 2 horas 30 minutos.\r\n\r\nLímite de boletos: 12 boletos por persona', 'activo'),
(14, 2, 1, 'Cruz azul Vs Toluca', 'Semifinal Vuelta, Apertura 2026', 'activo'),
(15, 1, 1, 'Ricardo Arjona', '', 'cancelado'),
(16, 2, 1, 'Lucha libre AAA WorldWhide', 'Ven a disfrutar de un asombroso show de lucha libre!!!\r\n\r\nprohibo el uso para fines establecidoss en el programa...!! \r\nno faltes.', 'activo'),
(17, 4, 1, 'Spiderman un Nuevo Día.', '', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fecha_evento`
--

CREATE TABLE `fecha_evento` (
  `id_fecha` int(11) NOT NULL,
  `id_evento` int(11) NOT NULL,
  `id_sede` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `fecha_evento`
--

INSERT INTO `fecha_evento` (`id_fecha`, `id_evento`, `id_sede`, `fecha`, `hora_inicio`, `hora_fin`) VALUES
(1, 1, 1, '2027-03-20', '19:00:00', '23:00:00'),
(3, 2, 1, '2026-11-30', '09:00:00', '12:00:00'),
(4, 3, 4, '2026-01-01', '09:00:00', '23:00:00'),
(5, 4, 4, '2026-12-01', '09:00:00', '22:00:00'),
(6, 5, 4, '2026-12-01', '09:00:00', '22:00:00'),
(12, 9, 5, '2026-11-30', '11:00:00', '22:00:00'),
(13, 10, 6, '2026-12-01', '11:00:00', '13:00:00'),
(14, 10, 6, '2026-12-01', '13:00:00', '15:00:00'),
(15, 10, 6, '2026-12-01', '15:00:00', '17:00:00'),
(16, 11, 6, '2026-12-02', '13:00:00', '15:00:00'),
(17, 12, 7, '2026-12-03', '21:00:00', '22:30:00'),
(18, 13, 8, '2026-12-02', '20:00:00', '22:30:00'),
(19, 14, 9, '2026-12-05', '21:00:00', '23:00:00'),
(20, 15, 9, '2026-12-20', '21:00:00', NULL),
(21, 16, 11, '2026-12-05', '19:00:00', NULL),
(22, 17, 5, '2026-12-05', '11:00:00', '13:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_zona_fecha`
--

CREATE TABLE `inventario_zona_fecha` (
  `id_inventario` bigint(20) NOT NULL,
  `id_fecha` int(11) NOT NULL,
  `id_zona` int(11) NOT NULL,
  `capacidad_venta` int(11) NOT NULL,
  `cantidad_reservada` int(11) NOT NULL DEFAULT 0,
  `cantidad_vendida` int(11) NOT NULL DEFAULT 0,
  `precio_base` decimal(12,2) NOT NULL
) ;

--
-- Volcado de datos para la tabla `inventario_zona_fecha`
--

INSERT INTO `inventario_zona_fecha` (`id_inventario`, `id_fecha`, `id_zona`, `capacidad_venta`, `cantidad_reservada`, `cantidad_vendida`, `precio_base`) VALUES
(1, 1, 1, 500, 0, 0, 2400.00),
(2, 1, 3, 9999, 0, 0, 600.00),
(4, 1, 2, 1500, 0, 0, 1200.00),
(6, 3, 3, 10000, 0, 3, 700.00),
(7, 3, 2, 1500, 0, 2, 1400.00),
(8, 3, 1, 500, 0, 0, 2800.00),
(10, 6, 11, 50000, 0, 0, 1500.00),
(11, 12, 12, 100, 0, 2, 80.00),
(12, 13, 13, 50, 0, 2, 90.00),
(13, 14, 13, 50, 0, 7, 80.00),
(14, 15, 13, 50, 0, 6, 80.00),
(15, 17, 14, 45500, 0, 0, 1000.00),
(16, 17, 15, 4500, 0, 0, 4000.00),
(17, 17, 16, 3000, 0, 0, 50000.00),
(18, 18, 17, 343, 0, 3, 1860.00),
(19, 18, 18, 372, 0, 0, 1488.00),
(20, 18, 19, 232, 0, 0, 788.00),
(21, 18, 20, 296, 0, 0, 788.00),
(22, 16, 13, 50, 0, 0, 88.00),
(23, 19, 21, 2, 0, 2, 700.00),
(24, 19, 22, 5, 0, 5, 70000.00),
(26, 20, 21, 2, 0, 0, 0.00),
(27, 20, 22, 5, 0, 0, 0.00),
(28, 21, 23, 10500, 0, 0, 1500.00),
(29, 21, 24, 3500, 0, 0, 3500.00),
(30, 22, 12, 50, 0, 2, 89.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento_inventario`
--

CREATE TABLE `movimiento_inventario` (
  `id_movimiento` bigint(20) NOT NULL,
  `id_inventario` bigint(20) NOT NULL,
  `id_reserva` bigint(20) DEFAULT NULL,
  `id_compra` int(11) DEFAULT NULL,
  `tipo_movimiento` enum('reserva','liberacion','venta','devolucion','ajuste') NOT NULL,
  `cantidad` int(11) NOT NULL,
  `fecha_movimiento` datetime DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `movimiento_inventario`
--

INSERT INTO `movimiento_inventario` (`id_movimiento`, `id_inventario`, `id_reserva`, `id_compra`, `tipo_movimiento`, `cantidad`, `fecha_movimiento`) VALUES
(1, 1, 2, NULL, 'liberacion', 1, '2026-11-17 06:51:09');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ocupacion_asiento`
--

CREATE TABLE `ocupacion_asiento` (
  `id_ocupacion` bigint(20) NOT NULL,
  `id_fecha` int(11) NOT NULL,
  `id_asiento` int(11) NOT NULL,
  `id_reserva` bigint(20) DEFAULT NULL,
  `estado` enum('disponible','reservado','vendido') NOT NULL DEFAULT 'disponible',
  `fecha_expiracion` datetime DEFAULT NULL,
  `id_boleto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ocupacion_asiento`
--

INSERT INTO `ocupacion_asiento` (`id_ocupacion`, `id_fecha`, `id_asiento`, `id_reserva`, `estado`, `fecha_expiracion`, `id_boleto`) VALUES
(2, 1, 1, NULL, 'disponible', NULL, NULL),
(4, 12, 51, NULL, 'vendido', NULL, 10),
(5, 12, 52, NULL, 'vendido', NULL, 11),
(6, 15, 178, NULL, 'vendido', NULL, 12),
(7, 15, 187, NULL, 'vendido', NULL, 13),
(8, 15, 212, NULL, 'vendido', NULL, 14),
(9, 15, 213, NULL, 'vendido', NULL, 15),
(10, 15, 218, NULL, 'vendido', NULL, 16),
(11, 15, 227, NULL, 'vendido', NULL, 17),
(12, 14, 178, NULL, 'vendido', NULL, 18),
(13, 14, 179, NULL, 'vendido', NULL, 19),
(14, 14, 180, NULL, 'vendido', NULL, 20),
(15, 14, 221, NULL, 'vendido', NULL, 21),
(16, 14, 222, NULL, 'vendido', NULL, 22),
(17, 14, 223, NULL, 'vendido', NULL, 23),
(18, 14, 224, NULL, 'vendido', NULL, 24),
(19, 13, 212, NULL, 'vendido', NULL, 25),
(20, 13, 213, NULL, 'vendido', NULL, 26),
(21, 18, 229, NULL, 'vendido', NULL, 27),
(22, 18, 230, NULL, 'vendido', NULL, 28),
(23, 18, 231, NULL, 'vendido', NULL, 29),
(24, 19, 1542, NULL, 'vendido', NULL, 30),
(25, 19, 1543, NULL, 'vendido', NULL, 31),
(26, 19, 1545, NULL, 'vendido', NULL, 32),
(27, 19, 1546, NULL, 'vendido', NULL, 33),
(28, 19, 1547, NULL, 'vendido', NULL, 34),
(29, 19, 1548, NULL, 'vendido', NULL, 35),
(30, 19, 1549, NULL, 'vendido', NULL, 36),
(31, 22, 86, NULL, 'vendido', NULL, 37),
(32, 22, 87, NULL, 'vendido', NULL, 38);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` bigint(20) NOT NULL,
  `id_compra` int(11) NOT NULL,
  `monto` decimal(12,2) NOT NULL,
  `moneda` char(3) NOT NULL DEFAULT 'MXN',
  `metodo_pago` varchar(30) DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `referencia_externa` varchar(150) DEFAULT NULL,
  `estado` enum('pendiente','aprobado','rechazado','reembolsado') NOT NULL DEFAULT 'pendiente',
  `fecha_pago` datetime DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `id_compra`, `monto`, `moneda`, `metodo_pago`, `proveedor`, `referencia_externa`, `estado`, `fecha_pago`) VALUES
(2, 2, 5600.00, 'MXN', 'tarjeta', 'simulador', '5e2e59ca-f616-4c9d-b7f9-1cabc74f1f16', 'aprobado', '2026-11-29 21:59:50'),
(3, 5, 1400.00, 'MXN', 'tarjeta', 'simulador', 'c0f76c78-e109-4d76-9318-7cbc29ac9a4f', 'aprobado', '2026-11-29 22:17:06'),
(4, 6, 700.00, 'MXN', 'tarjeta', 'simulador', '10612096-41bb-471a-833f-8a287aff1d38', 'aprobado', '2026-11-29 22:24:28'),
(5, 7, 1400.00, 'MXN', 'tarjeta', 'simulador', '7d958c84-7a48-40bf-8d68-65cf849e6249', 'aprobado', '2026-11-29 22:34:50'),
(6, 8, 1400.00, 'MXN', 'tarjeta', 'simulador', '8f7cb44b-0a72-425f-aadb-bdd2f43a3e6e', 'aprobado', '2026-11-29 22:39:08'),
(7, 9, 1500.00, 'MXN', 'transferencia', 'simulador', '77ffb8ee-a3e5-4d56-bf97-e4d6a26afee8', 'pendiente', '2026-11-29 23:03:21'),
(8, 10, 1500.00, 'MXN', 'oxxo', 'simulador', '88dc7382-b7b6-476e-8bab-cb2f9284f5dc', 'pendiente', '2026-11-29 23:03:42'),
(9, 11, 7500.00, 'MXN', 'oxxo', 'simulador', 'a2f8be59-cbea-472a-a2b0-775157321f44', 'pendiente', '2026-11-30 15:23:26'),
(10, 12, 160.00, 'MXN', 'tarjeta', 'simulador', '9e64590c-61c9-407a-9793-ea9d92a3e37e', 'aprobado', '2026-12-01 02:33:20'),
(11, 13, 180.00, 'MXN', 'transferencia', 'simulador', '0ba3dca5-3848-446e-bf6d-e472a8f89d27', 'pendiente', '2026-12-01 03:57:14'),
(12, 14, 480.00, 'MXN', 'tarjeta', 'simulador', '7a900a6d-9ad1-4dcb-b3d8-931aa078ded2', 'aprobado', '2026-12-01 04:20:02'),
(13, 15, 240.00, 'MXN', 'tarjeta', 'simulador', 'c3b2ce87-ae3c-4d1a-b9ef-834fd694bbef', 'aprobado', '2026-12-01 04:37:34'),
(14, 16, 320.00, 'MXN', 'tarjeta', 'simulador', 'b58e4f87-8e3b-431c-ae7f-874731731d5d', 'aprobado', '2026-12-01 04:43:27'),
(15, 17, 180.00, 'MXN', 'transferencia', 'simulador', 'ffab0e89-916a-4e52-844c-4cecd88bf608', 'pendiente', '2026-12-01 05:03:15'),
(16, 18, 180.00, 'MXN', 'tarjeta', 'simulador', '17805abb-eeba-4fad-b8e4-ba862d28d143', 'aprobado', '2026-12-01 05:04:22'),
(17, 19, 180.00, 'MXN', 'transferencia', 'simulador', 'cb26e59e-3743-4641-ba5a-b93bb0e66bf8', 'pendiente', '2026-12-01 18:30:47'),
(18, 20, 180.00, 'MXN', 'oxxo', 'simulador', '2f4769e1-eff5-4cad-997c-9134cc25d233', 'pendiente', '2026-12-01 18:41:48'),
(19, 21, 5580.00, 'MXN', 'tarjeta', 'simulador', '749593ab-d8f3-4956-a255-b4d4325fc86f', 'aprobado', '2026-12-02 00:46:33'),
(20, 22, 1400.00, 'MXN', 'tarjeta', 'simulador', 'f24b089c-cede-42b5-bb90-15919ff6b814', 'aprobado', '2026-12-04 05:01:39'),
(21, 23, 350000.00, 'MXN', 'tarjeta', 'simulador', 'a52e8b1f-4301-4237-86ee-ac838050c093', 'aprobado', '2026-12-04 05:02:43'),
(22, 24, 178.00, 'MXN', 'tarjeta', 'simulador', '1b00fcb8-e5ad-4201-a9d7-9153592dc797', 'aprobado', '2026-12-05 02:10:46');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquete`
--

CREATE TABLE `paquete` (
  `id_paquete` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL,
  `condiciones` text DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promocion`
--

CREATE TABLE `promocion` (
  `id_promocion` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo_descuento` enum('porcentaje','monto_fijo','beneficio') NOT NULL,
  `valor` decimal(12,2) NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime NOT NULL,
  `condiciones` text DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promocion_evento`
--

CREATE TABLE `promocion_evento` (
  `id_promocion` int(11) NOT NULL,
  `id_evento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reserva`
--

CREATE TABLE `reserva` (
  `id_reserva` bigint(20) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_expiracion` datetime NOT NULL,
  `estado` enum('activa','confirmada','expirada','cancelada') NOT NULL DEFAULT 'activa',
  `total_estimado` decimal(12,2) NOT NULL DEFAULT 0.00
) ;

--
-- Volcado de datos para la tabla `reserva`
--

INSERT INTO `reserva` (`id_reserva`, `id_usuario`, `fecha_creacion`, `fecha_expiracion`, `estado`, `total_estimado`) VALUES
(2, 3, '2026-11-17 06:37:37', '2026-11-17 06:47:37', 'expirada', 1500.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reserva_detalle`
--

CREATE TABLE `reserva_detalle` (
  `id_reserva_detalle` bigint(20) NOT NULL,
  `id_reserva` bigint(20) NOT NULL,
  `id_fecha` int(11) NOT NULL,
  `id_zona` int(11) NOT NULL,
  `id_asiento` int(11) DEFAULT NULL,
  `id_tipo_boleto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precio_unitario` decimal(12,2) NOT NULL
) ;

--
-- Volcado de datos para la tabla `reserva_detalle`
--

INSERT INTO `reserva_detalle` (`id_reserva_detalle`, `id_reserva`, `id_fecha`, `id_zona`, `id_asiento`, `id_tipo_boleto`, `cantidad`, `precio_unitario`) VALUES
(2, 2, 1, 1, 1, 2, 1, 1500.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre`, `descripcion`) VALUES
(1, 'Administrador', 'Control total del sistema'),
(2, 'Organizador', 'Administracinnn de eventos'),
(3, 'Cliente', 'Consulta y compra de boletos'),
(4, 'Taquilla', 'Venta y validacinnn de boletos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `id_sede` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `ciudad` varchar(100) NOT NULL,
  `capacidad_total` int(11) NOT NULL,
  `eliminada_en` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sede`
--

INSERT INTO `sede` (`id_sede`, `nombre`, `direccion`, `ciudad`, `capacidad_total`, `eliminada_en`) VALUES
(1, 'Arena Central', 'Av. Principal 100', 'Ciudad de Mxico', 12000, NULL),
(2, 'Auditorio Metropolitano', 'Av. Cultura 250', 'Cuernavaca', 3500, NULL),
(3, 'Estadio del Sol', 'Blvd. Deportivo 500', 'Puebla', 25000, NULL),
(4, 'Parque Fundidora', 'Adolfo Prieto S/N, Obrera, 64010', 'Monterry, NL', 100000, NULL),
(5, 'Cinipolis Cuautla Morelos', 'Antigua Carretera México', 'Cuautla Morelos', 100, NULL),
(6, 'Cinepolis Galerias Cuernavaca', 'Cine 240, Km 87.5, Tulipán Hawaiano, Tulipanes, 62370 Cuernavaca, Mor.', 'Cuernavaca, Morelos', 50, NULL),
(7, 'Estadio BBVA', 'Av. Pablo Livas 2011, La Pastora, 67140, Guadalupe, N.L.', 'Monterry', 53500, NULL),
(8, 'Teatro Telcel CDMX', 'Dirección: Blvd. Miguel de Cervantes Saavedra 386, Amp Granada, Miguel Hidalgo, 11529 Ciudad de México, CDMX', 'Ciuadad de México', 1400, NULL),
(9, 'Estadio Banorte', 'Dirección: Calz. de Tlalpan 3465, Sta. Úrsula Coapa, Coyoacán, 04650 Ciudad de México, CDMX', 'Ciudad de México', 7, '2026-12-04 06:05:31'),
(10, 'Estadio Banorte', 'Dirección: Calz. de Tlalpan 3465, Sta. Úrsula Coapa, Coyoacán, 04650 Ciudad de México, CDMX', 'Ciuadad de México', 85000, NULL),
(11, 'Auditoria GNP Puebla', 'Dirección: Av. Unidad Deportiva No. 2202, Parque Industrial Puebla 2000, 72225 Heroica Puebla de Zaragoza, Pue.', 'Puebla', 10500, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_boleto`
--

CREATE TABLE `tipo_boleto` (
  `id_tipo_boleto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `condiciones` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_boleto`
--

INSERT INTO `tipo_boleto` (`id_tipo_boleto`, `nombre`, `descripcion`, `condiciones`) VALUES
(1, 'General', 'Entrada general', NULL),
(2, 'VIP', 'Entrada con beneficios especiales', NULL),
(3, 'Preferente', 'Entrada en zona preferencial', NULL),
(4, 'Estudiante', 'Entrada con descuento estudiantil', 'Requiere acreditar condicinnn de estudiante');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transferencia_boleto`
--

CREATE TABLE `transferencia_boleto` (
  `id_transferencia` bigint(20) NOT NULL,
  `id_boleto` int(11) NOT NULL,
  `usuario_origen` int(11) NOT NULL,
  `usuario_destino` int(11) NOT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `estado` enum('pendiente','aceptada','rechazada','cancelada') DEFAULT 'pendiente'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `correo`, `telefono`, `contrasena_hash`, `estado`, `fecha_registro`) VALUES
(1, 'Administrador General', 'admin@boletera.test', '7770000001', 'pbkdf2_sha256$EbGMMFI5Ozfdkfxe59AVSg==$oDOom131Zgo3K1BDVmyO/xiXc+oyzEAFxeAeIbN562w=', 'activo', '2026-11-17 06:08:28'),
(2, 'Organizador Principal', 'organizador@boletera.test', '7770000002', 'HASH_BCRYPT_ORGANIZADOR', 'activo', '2026-11-17 06:08:28'),
(3, 'Cliente de Prueba', 'cliente@boletera.test', '7770000003', 'HASH_BCRYPT_CLIENTE', 'activo', '2026-11-17 06:08:28'),
(4, 'Jose LIma Sanchez', 'jl0505198@gmail.com', NULL, 'pbkdf2_sha256$qDhI6tIuMrXA3jXTFDoKvw==$fxFETt4hNeJOhDJFaOmdDZwLScfynxKTYenFkaqZ0g0=', 'activo', '2026-11-29 17:42:30'),
(7, 'juan Ezequiel', 'jose.xd.lima@gmail.com', '7878786565635', 'pbkdf2_sha256$97/+wz+XWGVjrgT7YO6CKA==$hjfIBBxnYFF5fhFmjOXaU3xswvGwcUgzULGikuYUwzc=', 'activo', '2026-11-29 22:33:53');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_rol`
--

CREATE TABLE `usuario_rol` (
  `id_usuario` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `fecha_asignacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_rol`
--

INSERT INTO `usuario_rol` (`id_usuario`, `id_rol`, `fecha_asignacion`) VALUES
(1, 1, '2026-11-17 06:08:59'),
(2, 2, '2026-11-17 06:08:59'),
(3, 3, '2026-11-17 06:08:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `watchlist`
--

CREATE TABLE `watchlist` (
  `id_watchlist` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `watchlist`
--

INSERT INTO `watchlist` (`id_watchlist`, `id_usuario`, `nombre`, `fecha_creacion`) VALUES
(2, 4, 'Mi lista', '2026-11-29 23:22:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `watchlist_evento`
--

CREATE TABLE `watchlist_evento` (
  `id_watchlist_evento` int(11) NOT NULL,
  `id_watchlist` int(11) NOT NULL,
  `id_evento` int(11) NOT NULL,
  `fecha_agregado` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `watchlist_evento`
--

INSERT INTO `watchlist_evento` (`id_watchlist_evento`, `id_watchlist`, `id_evento`, `fecha_agregado`) VALUES
(3, 2, 5, '2026-11-29 23:22:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `zona`
--

CREATE TABLE `zona` (
  `id_zona` int(11) NOT NULL,
  `id_sede` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `capacidad` int(11) NOT NULL,
  `tipo_acceso` enum('numerado','general','mixto') NOT NULL,
  `numero_sala` int(11) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `zona`
--

INSERT INTO `zona` (`id_zona`, `id_sede`, `nombre`, `capacidad`, `tipo_acceso`, `numero_sala`) VALUES
(1, 1, 'VIP', 500, 'numerado', NULL),
(2, 1, 'Preferente', 1500, 'numerado', NULL),
(3, 1, 'General', 10000, 'general', NULL),
(4, 2, 'Platea', 1000, 'numerado', NULL),
(5, 2, 'Balcon', 500, 'numerado', NULL),
(6, 2, 'General', 2000, 'general', NULL),
(7, 3, 'VIP', 2000, 'numerado', NULL),
(8, 3, 'Gradas', 18000, 'numerado', NULL),
(9, 3, 'Cancha General', 5000, 'general', NULL),
(11, 4, 'General', 50000, 'general', NULL),
(12, 5, 'Sala Tradicional', 100, 'numerado', 1),
(13, 6, 'Sala tradicional', 50, 'numerado', 2),
(14, 7, 'Tribuna', 45500, 'numerado', NULL),
(15, 7, 'Club Seat (Butacas acolchadas - Planta baja)', 4500, 'numerado', NULL),
(16, 7, 'Palcos', 3000, 'numerado', NULL),
(17, 8, 'VIP', 343, 'numerado', NULL),
(18, 8, 'ORQUESTA', 372, 'numerado', NULL),
(19, 8, 'PREFERENTE 1', 232, 'numerado', NULL),
(20, 8, 'PREFERENTE 2', 296, 'numerado', NULL),
(21, 9, 'Tribuna', 2, 'numerado', NULL),
(22, 9, 'Palco Individual', 5, 'numerado', NULL),
(23, 11, 'General', 10500, 'numerado', NULL),
(24, 11, 'Vip', 3500, 'numerado', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asiento`
--
ALTER TABLE `asiento`
  ADD PRIMARY KEY (`id_asiento`),
  ADD UNIQUE KEY `uk_asiento_zona` (`id_zona`,`fila`,`numero`);

--
-- Indices de la tabla `boleto`
--
ALTER TABLE `boleto`
  ADD PRIMARY KEY (`id_boleto`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD UNIQUE KEY `uk_boleto_fecha_asiento` (`id_fecha`,`id_asiento`),
  ADD KEY `fk_boleto_zona` (`id_zona`),
  ADD KEY `fk_boleto_asiento` (`id_asiento`),
  ADD KEY `fk_boleto_tipo` (`id_tipo_boleto`),
  ADD KEY `fk_boleto_titular` (`titular_id`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`id_compra`),
  ADD UNIQUE KEY `uk_compra_reserva` (`id_reserva`),
  ADD UNIQUE KEY `uk_compra_referencia_simulada` (`referencia_simulada`),
  ADD KEY `fk_compra_usuario` (`id_usuario`);

--
-- Indices de la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD PRIMARY KEY (`id_detalle`),
  ADD UNIQUE KEY `uk_detalle_boleto` (`id_boleto`),
  ADD KEY `fk_detalle_compra` (`id_compra`);

--
-- Indices de la tabla `detalle_paquete`
--
ALTER TABLE `detalle_paquete`
  ADD PRIMARY KEY (`id_detalle_paquete`),
  ADD KEY `id_paquete` (`id_paquete`),
  ADD KEY `id_tipo_boleto` (`id_tipo_boleto`);

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id_evento`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_organizador` (`id_organizador`);

--
-- Indices de la tabla `fecha_evento`
--
ALTER TABLE `fecha_evento`
  ADD PRIMARY KEY (`id_fecha`),
  ADD UNIQUE KEY `uk_evento_fecha_sede_hora` (`id_evento`,`id_sede`,`fecha`,`hora_inicio`),
  ADD KEY `id_sede` (`id_sede`);

--
-- Indices de la tabla `inventario_zona_fecha`
--
ALTER TABLE `inventario_zona_fecha`
  ADD PRIMARY KEY (`id_inventario`),
  ADD UNIQUE KEY `uk_inventario_fecha_zona` (`id_fecha`,`id_zona`),
  ADD KEY `fk_inventario_zona` (`id_zona`);

--
-- Indices de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD PRIMARY KEY (`id_movimiento`),
  ADD KEY `fk_mov_inventario` (`id_inventario`),
  ADD KEY `fk_mov_reserva` (`id_reserva`),
  ADD KEY `fk_mov_compra` (`id_compra`);

--
-- Indices de la tabla `ocupacion_asiento`
--
ALTER TABLE `ocupacion_asiento`
  ADD PRIMARY KEY (`id_ocupacion`),
  ADD UNIQUE KEY `uk_fecha_asiento` (`id_fecha`,`id_asiento`),
  ADD KEY `fk_ocupacion_asiento` (`id_asiento`),
  ADD KEY `fk_ocupacion_reserva` (`id_reserva`),
  ADD KEY `fk_ocupacion_boleto` (`id_boleto`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD UNIQUE KEY `uk_pago_referencia` (`proveedor`,`referencia_externa`),
  ADD KEY `fk_pago_compra` (`id_compra`);

--
-- Indices de la tabla `paquete`
--
ALTER TABLE `paquete`
  ADD PRIMARY KEY (`id_paquete`);

--
-- Indices de la tabla `promocion`
--
ALTER TABLE `promocion`
  ADD PRIMARY KEY (`id_promocion`);

--
-- Indices de la tabla `promocion_evento`
--
ALTER TABLE `promocion_evento`
  ADD PRIMARY KEY (`id_promocion`,`id_evento`),
  ADD KEY `id_evento` (`id_evento`);

--
-- Indices de la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD PRIMARY KEY (`id_reserva`),
  ADD KEY `fk_reserva_usuario` (`id_usuario`);

--
-- Indices de la tabla `reserva_detalle`
--
ALTER TABLE `reserva_detalle`
  ADD PRIMARY KEY (`id_reserva_detalle`),
  ADD KEY `fk_rd_reserva` (`id_reserva`),
  ADD KEY `fk_rd_fecha` (`id_fecha`),
  ADD KEY `fk_rd_zona` (`id_zona`),
  ADD KEY `fk_rd_asiento` (`id_asiento`),
  ADD KEY `fk_rd_tipo` (`id_tipo_boleto`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`id_sede`);

--
-- Indices de la tabla `tipo_boleto`
--
ALTER TABLE `tipo_boleto`
  ADD PRIMARY KEY (`id_tipo_boleto`);

--
-- Indices de la tabla `transferencia_boleto`
--
ALTER TABLE `transferencia_boleto`
  ADD PRIMARY KEY (`id_transferencia`),
  ADD KEY `id_boleto` (`id_boleto`),
  ADD KEY `usuario_origen` (`usuario_origen`),
  ADD KEY `usuario_destino` (`usuario_destino`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD PRIMARY KEY (`id_usuario`,`id_rol`),
  ADD KEY `id_rol` (`id_rol`);

--
-- Indices de la tabla `watchlist`
--
ALTER TABLE `watchlist`
  ADD PRIMARY KEY (`id_watchlist`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `watchlist_evento`
--
ALTER TABLE `watchlist_evento`
  ADD PRIMARY KEY (`id_watchlist_evento`),
  ADD UNIQUE KEY `id_watchlist` (`id_watchlist`,`id_evento`),
  ADD KEY `id_evento` (`id_evento`);

--
-- Indices de la tabla `zona`
--
ALTER TABLE `zona`
  ADD PRIMARY KEY (`id_zona`),
  ADD KEY `fk_zona_sede` (`id_sede`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asiento`
--
ALTER TABLE `asiento`
  MODIFY `id_asiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1550;

--
-- AUTO_INCREMENT de la tabla `boleto`
--
ALTER TABLE `boleto`
  MODIFY `id_boleto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `compra`
--
ALTER TABLE `compra`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_paquete`
--
ALTER TABLE `detalle_paquete`
  MODIFY `id_detalle_paquete` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `evento`
--
ALTER TABLE `evento`
  MODIFY `id_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `fecha_evento`
--
ALTER TABLE `fecha_evento`
  MODIFY `id_fecha` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `inventario_zona_fecha`
--
ALTER TABLE `inventario_zona_fecha`
  MODIFY `id_inventario` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  MODIFY `id_movimiento` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ocupacion_asiento`
--
ALTER TABLE `ocupacion_asiento`
  MODIFY `id_ocupacion` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `paquete`
--
ALTER TABLE `paquete`
  MODIFY `id_paquete` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `promocion`
--
ALTER TABLE `promocion`
  MODIFY `id_promocion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reserva`
--
ALTER TABLE `reserva`
  MODIFY `id_reserva` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reserva_detalle`
--
ALTER TABLE `reserva_detalle`
  MODIFY `id_reserva_detalle` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `sede`
--
ALTER TABLE `sede`
  MODIFY `id_sede` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tipo_boleto`
--
ALTER TABLE `tipo_boleto`
  MODIFY `id_tipo_boleto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `transferencia_boleto`
--
ALTER TABLE `transferencia_boleto`
  MODIFY `id_transferencia` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `watchlist`
--
ALTER TABLE `watchlist`
  MODIFY `id_watchlist` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `watchlist_evento`
--
ALTER TABLE `watchlist_evento`
  MODIFY `id_watchlist_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `zona`
--
ALTER TABLE `zona`
  MODIFY `id_zona` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asiento`
--
ALTER TABLE `asiento`
  ADD CONSTRAINT `fk_asiento_zona` FOREIGN KEY (`id_zona`) REFERENCES `zona` (`id_zona`);

--
-- Filtros para la tabla `boleto`
--
ALTER TABLE `boleto`
  ADD CONSTRAINT `fk_boleto_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_boleto_fecha` FOREIGN KEY (`id_fecha`) REFERENCES `fecha_evento` (`id_fecha`),
  ADD CONSTRAINT `fk_boleto_tipo` FOREIGN KEY (`id_tipo_boleto`) REFERENCES `tipo_boleto` (`id_tipo_boleto`),
  ADD CONSTRAINT `fk_boleto_titular` FOREIGN KEY (`titular_id`) REFERENCES `usuario` (`id_usuario`),
  ADD CONSTRAINT `fk_boleto_zona` FOREIGN KEY (`id_zona`) REFERENCES `zona` (`id_zona`);

--
-- Filtros para la tabla `compra`
--
ALTER TABLE `compra`
  ADD CONSTRAINT `fk_compra_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`),
  ADD CONSTRAINT `fk_compra_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD CONSTRAINT `fk_detalle_boleto` FOREIGN KEY (`id_boleto`) REFERENCES `boleto` (`id_boleto`),
  ADD CONSTRAINT `fk_detalle_compra` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`);

--
-- Filtros para la tabla `detalle_paquete`
--
ALTER TABLE `detalle_paquete`
  ADD CONSTRAINT `detalle_paquete_ibfk_1` FOREIGN KEY (`id_paquete`) REFERENCES `paquete` (`id_paquete`),
  ADD CONSTRAINT `detalle_paquete_ibfk_2` FOREIGN KEY (`id_tipo_boleto`) REFERENCES `tipo_boleto` (`id_tipo_boleto`);

--
-- Filtros para la tabla `evento`
--
ALTER TABLE `evento`
  ADD CONSTRAINT `evento_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  ADD CONSTRAINT `evento_ibfk_2` FOREIGN KEY (`id_organizador`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `fecha_evento`
--
ALTER TABLE `fecha_evento`
  ADD CONSTRAINT `fecha_evento_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id_evento`),
  ADD CONSTRAINT `fecha_evento_ibfk_2` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`);

--
-- Filtros para la tabla `inventario_zona_fecha`
--
ALTER TABLE `inventario_zona_fecha`
  ADD CONSTRAINT `fk_inventario_fecha` FOREIGN KEY (`id_fecha`) REFERENCES `fecha_evento` (`id_fecha`),
  ADD CONSTRAINT `fk_inventario_zona` FOREIGN KEY (`id_zona`) REFERENCES `zona` (`id_zona`);

--
-- Filtros para la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD CONSTRAINT `fk_mov_compra` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  ADD CONSTRAINT `fk_mov_inventario` FOREIGN KEY (`id_inventario`) REFERENCES `inventario_zona_fecha` (`id_inventario`),
  ADD CONSTRAINT `fk_mov_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`);

--
-- Filtros para la tabla `ocupacion_asiento`
--
ALTER TABLE `ocupacion_asiento`
  ADD CONSTRAINT `fk_ocupacion_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_ocupacion_boleto` FOREIGN KEY (`id_boleto`) REFERENCES `boleto` (`id_boleto`),
  ADD CONSTRAINT `fk_ocupacion_fecha` FOREIGN KEY (`id_fecha`) REFERENCES `fecha_evento` (`id_fecha`),
  ADD CONSTRAINT `fk_ocupacion_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `fk_pago_compra` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`);

--
-- Filtros para la tabla `promocion_evento`
--
ALTER TABLE `promocion_evento`
  ADD CONSTRAINT `promocion_evento_ibfk_1` FOREIGN KEY (`id_promocion`) REFERENCES `promocion` (`id_promocion`),
  ADD CONSTRAINT `promocion_evento_ibfk_2` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id_evento`);

--
-- Filtros para la tabla `reserva`
--
ALTER TABLE `reserva`
  ADD CONSTRAINT `fk_reserva_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `reserva_detalle`
--
ALTER TABLE `reserva_detalle`
  ADD CONSTRAINT `fk_rd_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_rd_fecha` FOREIGN KEY (`id_fecha`) REFERENCES `fecha_evento` (`id_fecha`),
  ADD CONSTRAINT `fk_rd_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`),
  ADD CONSTRAINT `fk_rd_tipo` FOREIGN KEY (`id_tipo_boleto`) REFERENCES `tipo_boleto` (`id_tipo_boleto`),
  ADD CONSTRAINT `fk_rd_zona` FOREIGN KEY (`id_zona`) REFERENCES `zona` (`id_zona`);

--
-- Filtros para la tabla `transferencia_boleto`
--
ALTER TABLE `transferencia_boleto`
  ADD CONSTRAINT `transferencia_boleto_ibfk_1` FOREIGN KEY (`id_boleto`) REFERENCES `boleto` (`id_boleto`),
  ADD CONSTRAINT `transferencia_boleto_ibfk_2` FOREIGN KEY (`usuario_origen`) REFERENCES `usuario` (`id_usuario`),
  ADD CONSTRAINT `transferencia_boleto_ibfk_3` FOREIGN KEY (`usuario_destino`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD CONSTRAINT `usuario_rol_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  ADD CONSTRAINT `usuario_rol_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);

--
-- Filtros para la tabla `watchlist`
--
ALTER TABLE `watchlist`
  ADD CONSTRAINT `watchlist_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `watchlist_evento`
--
ALTER TABLE `watchlist_evento`
  ADD CONSTRAINT `watchlist_evento_ibfk_1` FOREIGN KEY (`id_watchlist`) REFERENCES `watchlist` (`id_watchlist`),
  ADD CONSTRAINT `watchlist_evento_ibfk_2` FOREIGN KEY (`id_evento`) REFERENCES `evento` (`id_evento`);

--
-- Filtros para la tabla `zona`
--
ALTER TABLE `zona`
  ADD CONSTRAINT `fk_zona_sede` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
