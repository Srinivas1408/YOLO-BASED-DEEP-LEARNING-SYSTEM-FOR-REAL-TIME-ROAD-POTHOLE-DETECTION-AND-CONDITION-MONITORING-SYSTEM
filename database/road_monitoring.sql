-- phpMyAdmin SQL Dump
-- version 2.11.6
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Mar 21, 2026 at 03:28 PM
-- Server version: 5.0.51
-- PHP Version: 5.2.6

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `road_monitoring`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`username`, `password`, `email`) VALUES
('admin', 'admin', 'rndittrichy@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `rm_report`
--

CREATE TABLE `rm_report` (
  `id` int(11) NOT NULL,
  `filename` varchar(30) NOT NULL,
  `lat` varchar(20) NOT NULL,
  `lon` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `dtime` timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `rm_report`
--

INSERT INTO `rm_report` (`id`, `filename`, `lat`, `lon`, `rdate`, `dtime`) VALUES
(1, 'aj8i2-ph.jpg', '10.1639', '79.6599', '13-09-2022', '2022-09-13 16:21:36'),
(2, 'bxs4rt-ph.jpg', '10.7842', '78.2267', '13-09-2022', '2022-09-13 17:21:49'),
(3, '5rt6y-ph.jpg', '10.3125', '79.5318', '13-09-2022', '2022-09-13 17:22:40'),
(4, 'dv5n2w3-ph.jpg', '11.6474', '79.5851', '08-11-2022', '2022-11-08 11:34:37'),
(5, 'hy7er-ph.jpg', '10.3559', '79.7320', '08-11-2022', '2022-11-08 11:34:51'),
(6, 'pa2ry-ph.jpg', '10.6793', '79.4825', '08-11-2022', '2022-11-08 11:35:01'),
(7, 'fsd01-ph.jpg', '11.4436', '78.4989', '08-11-2022', '2022-11-08 11:35:12');

-- --------------------------------------------------------

--
-- Table structure for table `rm_upload`
--

CREATE TABLE `rm_upload` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `filename` varchar(50) NOT NULL,
  `lat` varchar(20) NOT NULL,
  `lon` varchar(20) NOT NULL,
  `location` varchar(50) NOT NULL,
  `rdate` varchar(20) NOT NULL,
  `reply` varchar(100) NOT NULL,
  `level` varchar(20) default NULL,
  `confidence` float default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `rm_upload`
--

INSERT INTO `rm_upload` (`id`, `uname`, `filename`, `lat`, `lon`, `location`, `rdate`, `reply`, `level`, `confidence`) VALUES
(1, 'vijay', 'C1_pth8.jpg', '10.836266257752445', '78.68915942535067', 'Trichy', '21-03-2026', '', 'Large', 0.255082),
(2, 'vijay', 'C2_pth12.jpg', '10.795503', '79.131368', 'Thanjavur', '21-03-2026', '', 'Large', 0.59298),
(4, 'vijay', 'C4_pth2.jpg', '13.032919', '80.156682', 'Chennai', '21-03-2026', '', 'Large', 0.752413),
(8, 'vijay', 'C8_pth8.jpg', '10.596222', '78.780136', 'Pudukottai', '21-03-2026', '', 'Large', 0.255082);

-- --------------------------------------------------------

--
-- Table structure for table `rm_user`
--

CREATE TABLE `rm_user` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `city` varchar(20) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `pass` varchar(20) NOT NULL,
  `rdate` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `rm_user`
--

INSERT INTO `rm_user` (`id`, `name`, `city`, `mobile`, `email`, `uname`, `pass`, `rdate`) VALUES
(1, 'Vijay', 'Trichy', 9894442716, 'vijay11@gmailo.com', 'vijay', '1234', '21-03-2026');
