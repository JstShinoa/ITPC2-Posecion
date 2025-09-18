-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 18, 2025 at 04:24 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `amen`
--

-- --------------------------------------------------------

--
-- Table structure for table `customertable`
--

DROP TABLE IF EXISTS `customertable`;
CREATE TABLE IF NOT EXISTS `customertable` (
  `costumerID` int NOT NULL,
  `name` varchar(122) NOT NULL,
  `email` varchar(122) NOT NULL,
  `mobile` int NOT NULL,
  `address` varchar(122) NOT NULL,
  PRIMARY KEY (`costumerID`),
  UNIQUE KEY `costumerID` (`costumerID`),
  UNIQUE KEY `costumerID_2` (`costumerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customertable`
--

INSERT INTO `customertable` (`costumerID`, `name`, `email`, `mobile`, `address`) VALUES
(111, 'john revy', 'revy@gmail.com', 9678686, 'iloilo city'),
(112, 'jane doe', 'doe@gmail.com', 9556634, 'oton');

-- --------------------------------------------------------

--
-- Table structure for table `orderstable`
--

DROP TABLE IF EXISTS `orderstable`;
CREATE TABLE IF NOT EXISTS `orderstable` (
  `orderID` int NOT NULL AUTO_INCREMENT,
  `costumerID` int NOT NULL,
  `productID` int NOT NULL,
  `paymentID` int NOT NULL,
  `orderdate` date NOT NULL,
  `totalamount` int NOT NULL,
  `status` varchar(122) NOT NULL,
  PRIMARY KEY (`orderID`),
  UNIQUE KEY `orderID` (`orderID`),
  UNIQUE KEY `productID` (`productID`),
  UNIQUE KEY `paymentID` (`paymentID`),
  UNIQUE KEY `totalamount` (`totalamount`),
  UNIQUE KEY `costumerID` (`costumerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `paymentstable`
--

DROP TABLE IF EXISTS `paymentstable`;
CREATE TABLE IF NOT EXISTS `paymentstable` (
  `paymentID` int NOT NULL,
  `orderID` int NOT NULL,
  `paymentdate` date NOT NULL,
  `amount` int NOT NULL,
  `paymentMethod` varchar(122) NOT NULL,
  PRIMARY KEY (`paymentID`),
  UNIQUE KEY `paymentID` (`paymentID`),
  UNIQUE KEY `orderID` (`orderID`),
  UNIQUE KEY `amount` (`amount`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `ProductID` int NOT NULL,
  `name` varchar(122) NOT NULL,
  `price` int NOT NULL,
  `category` varchar(122) NOT NULL,
  `stocks` int NOT NULL,
  PRIMARY KEY (`ProductID`),
  UNIQUE KEY `ProductID` (`ProductID`),
  UNIQUE KEY `price` (`price`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`ProductID`, `name`, `price`, `category`, `stocks`) VALUES
(1000, 'paper', 50, 'school supply', 100),
(1100, 'pencil', 15, 'school supply', 100);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orderstable`
--
ALTER TABLE `orderstable`
  ADD CONSTRAINT `orderstable_ibfk_1` FOREIGN KEY (`productID`) REFERENCES `products` (`ProductID`),
  ADD CONSTRAINT `orderstable_ibfk_2` FOREIGN KEY (`costumerID`) REFERENCES `customertable` (`costumerID`),
  ADD CONSTRAINT `orderstable_ibfk_3` FOREIGN KEY (`paymentID`) REFERENCES `paymentstable` (`paymentID`);

--
-- Constraints for table `paymentstable`
--
ALTER TABLE `paymentstable`
  ADD CONSTRAINT `paymentstable_ibfk_1` FOREIGN KEY (`orderID`) REFERENCES `orderstable` (`orderID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
