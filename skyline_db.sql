-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 26, 2026 at 04:24 PM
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
-- Database: `skyline_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `all_enquiry`
--

CREATE TABLE `all_enquiry` (
  `ENQUIRY_ID` int(11) NOT NULL,
  `FNAME` varchar(20) NOT NULL,
  `LNAME` varchar(20) NOT NULL,
  `EMAIL` varchar(100) NOT NULL,
  `PHONE_NO` varchar(10) NOT NULL,
  `PROPERTY` varchar(30) NOT NULL,
  `MAX_BUDGET` varchar(20) NOT NULL,
  `MIN_BUDGET` varchar(20) NOT NULL,
  `STATUS` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `all_enquiry`
--

INSERT INTO `all_enquiry` (`ENQUIRY_ID`, `FNAME`, `LNAME`, `EMAIL`, `PHONE_NO`, `PROPERTY`, `MAX_BUDGET`, `MIN_BUDGET`, `STATUS`) VALUES
(1, 'Ella ', 'Varma', 'ella@gmail.com', '8877995544', '1-BHK', '8000000', '500000', 'Lead'),
(2, 'Samir', 'Pande', 'sr@gmail.com', '9877995544', '2-BHK', '9000000', '600000', 'Not Interested'),
(3, 'Akash', 'Mane', 'akash@gmail.com', '889955662', '2-BHK', '8000000', '600000', 'Follow Up'),
(4, 'Amol', 'Pande', 'amol@gmail.com', '7894563214', '1-BHK', '4000000', '2500000', 'Lead'),
(5, 'Yogesh', 'Paranjape', 'yogesh@gmail.com', '8574961475', '3-BHK', '8000000', '600000', 'Not Interested'),
(6, 'Kishor', 'Sarjerav', 'koshor@gmail.com', '9977445588', '1-BHK', '4000000', '3000000', 'Lead'),
(7, 'Deepak', 'Sahani', 'deepak@gmail.com', '7894561238', '2-BHK', '8000000', '600000', 'Follow Up'),
(8, 'Akshay', 'Dhage', 'akshay@gmail.com', '7458968547', '3-BHK', '9000000', '600000', 'Follow Up'),
(9, 'Om', 'Joshi', 'om@gmail.com', '8585749674', '1-BHK', '4000000', '2500000', 'Lead'),
(10, 'Rahul', 'Kale', 'rahul@gmail.com', '7474859685', '1-BHK', '4000000', '2500000', 'Follow Up'),
(11, 'Puja', 'Rathod', 'puja@gmail.com', '9874859685', '1-BHK', '4000000', '2500000', 'Follow Up'),
(12, 'Piyush', 'Sanas', 'piyush@gmail.com', '9974859685', '1-BHK', '4000000', '2500000', 'Lead'),
(13, 'Ramesh', 'Sutar', 'ramesh@gmail.com', '7974859685', '3-BHK', '9000000', '6500000', 'Follow Up'),
(14, 'Mahesh', 'Patil', 'mahesh@gmail.com', '7874859685', '3-BHK', '9000000', '6500000', 'Lead'),
(15, 'Amrapali', 'Shelar', 'amrapali@gmail.com', '9874569854', '3-BHK', '9000000', '8000000', 'Lead'),
(16, 'Abhishek', 'Hosmani', 'abhishek@gmail.com', '7788994455', '3-BHK', '8000000', '2500000', 'Lead'),
(17, 'Snehal', 'Rathod', 'srathod@gmail.com', '8899774455', '3-BHK', '8000000', '600000', 'Follow Up'),
(18, 'Sarika', 'Rathod', 'sarika@gmail.com', '8799774455', '3-BHK', '8000000', '600000', 'Lead'),
(19, 'Sanika', 'Rathod', 'sarika@gmail.com', '9799774455', '3-BHK', '8000000', '600000', 'Not Interested');

-- --------------------------------------------------------

--
-- Table structure for table `client_pay`
--

CREATE TABLE `client_pay` (
  `CLIENT_ID` int(11) NOT NULL,
  `C_NAME` varchar(20) NOT NULL,
  `C_PHONENO` varchar(10) NOT NULL,
  `C_EMAIL` varchar(50) NOT NULL,
  `C_PAYMENT` varchar(20) NOT NULL,
  `PAYMENT_BY` varchar(30) NOT NULL,
  `PROPERTY` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_pay`
--

INSERT INTO `client_pay` (`CLIENT_ID`, `C_NAME`, `C_PHONENO`, `C_EMAIL`, `C_PAYMENT`, `PAYMENT_BY`, `PROPERTY`) VALUES
(1, 'MEERA', '8790897765', 'meera@gmail.com', '70000', 'SNEHAL', '1-BHK'),
(2, 'KETAN', '8790897780', 'ketan2@gmail.com', '95000', 'SNEHAL', '2-BHK'),
(3, 'Amit Sharma', '9876543210', 'amit.sharma@gmail.com', '125000', 'Bank Transfer', 'Commercial Office'),
(4, 'Rahul Mehta', '9876543211', 'rahul.mehta@gmail.com', '85000', 'UPI', 'Residential Flat'),
(5, 'Priya Patil', '9876543212', 'priya.patil@gmail.com', '150000', 'Bank Transfer', 'Commercial Shop'),
(6, 'Neha Kulkarni', '9876543213', 'neha.kulkarni@gmail.com', '95000', 'Cheque', 'Residential Flat'),
(7, 'Vikram Joshi', '9876543214', 'vikram.joshi@gmail.com', '210000', 'Bank Transfer', 'Office Building'),
(8, 'Sneha Deshmukh', '9876543215', 'sneha.deshmukh@gmail.com', '75000', 'UPI', 'Residential House'),
(9, 'Rohit Pawar', '9876543216', 'rohit.pawar@gmail.com', '180000', 'Cheque', 'Commercial Property'),
(10, 'Pooja Shah', '9876543217', 'pooja.shah@gmail.com', '110000', 'Bank Transfer', 'Retail Shop'),
(11, 'Karan Gupta', '9876543218', 'karan.gupta@gmail.com', '135000', 'UPI', 'Residential Apartment'),
(12, 'Anjali More', '9876543219', 'anjali.more@gmail.com', '160000', 'Bank Transfer', 'Commercial Office'),
(13, 'Vedant Omkar Chavan', '7666618732', 'malharchavan111@gmail.com', '10000000', 'UPI', '2-BHK');

-- --------------------------------------------------------

--
-- Table structure for table `employee_pay`
--

CREATE TABLE `employee_pay` (
  `EMPLOYEE_ID` int(11) NOT NULL,
  `PAYMENT_DATE` varchar(20) NOT NULL,
  `FNAME` varchar(20) NOT NULL,
  `LNAME` varchar(20) NOT NULL,
  `WAGES` varchar(10) NOT NULL,
  `WORKING_DAYS` varchar(10) NOT NULL,
  `INCENTIVE` varchar(20) NOT NULL,
  `TOTAL_PAYMENT` varchar(20) NOT NULL,
  `MODE` varchar(20) NOT NULL,
  `PAYMENT_BY` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_pay`
--

INSERT INTO `employee_pay` (`EMPLOYEE_ID`, `PAYMENT_DATE`, `FNAME`, `LNAME`, `WAGES`, `WORKING_DAYS`, `INCENTIVE`, `TOTAL_PAYMENT`, `MODE`, `PAYMENT_BY`) VALUES
(1, '2026-08-01', 'Sanjay', 'Verma', '2500', '26', '5000', '70000', 'Bank Transfer', 'Accounts'),
(2, '2026-08-01', 'Kavita', 'Nair', '2200', '25', '4000', '59000', 'Bank Transfer', 'Accounts'),
(3, '2026-08-02', 'Manish', 'Reddy', '2000', '24', '3500', '51500', 'UPI', 'Accounts'),
(4, '2026-08-02', 'Swati', 'Desai', '2300', '26', '4500', '64300', 'Bank Transfer', 'Accounts'),
(5, '2026-08-03', 'Deepak', 'Malhotra', '2800', '26', '6000', '78800', 'Bank Transfer', 'Accounts'),
(6, '2026-08-03', 'Ritu', 'Kapoor', '2100', '25', '3000', '55500', 'UPI', 'Accounts'),
(7, '2026-08-04', 'Nitin', 'Bhosale', '1900', '24', '2500', '48100', 'Cash', 'Admin'),
(8, '2026-08-04', 'Meena', 'Iyer', '2400', '26', '4000', '66400', 'Bank Transfer', 'Accounts'),
(9, '2026-08-05', 'Arvind', 'Chauhan', '2600', '25', '5500', '70500', 'Bank Transfer', 'Accounts'),
(10, '2026-08-05', 'Shalini', 'Menon', '2150', '26', '3500', '59400', 'UPI', 'Accounts');

-- --------------------------------------------------------

--
-- Table structure for table `petty_cash`
--

CREATE TABLE `petty_cash` (
  `P_ID` int(11) NOT NULL,
  `DEPT_NAME` varchar(20) NOT NULL,
  `PRODUCT_NAME` varchar(20) NOT NULL,
  `PRODUCT_RATE` varchar(20) NOT NULL,
  `PRODUCT_QUANTITY` varchar(20) NOT NULL,
  `BILL_AMOUNT` varchar(20) NOT NULL,
  `DESCRIPTION` varchar(50) NOT NULL,
  `PURCHASED_BY` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `petty_cash`
--

INSERT INTO `petty_cash` (`P_ID`, `DEPT_NAME`, `PRODUCT_NAME`, `PRODUCT_RATE`, `PRODUCT_QUANTITY`, `BILL_AMOUNT`, `DESCRIPTION`, `PURCHASED_BY`) VALUES
(1, 'Administration', 'Printer Paper A4', '320', '5', '1600', 'Office printing paper', 'Sanjay Verma'),
(2, 'IT Department', 'USB Keyboard', '650', '3', '1950', 'Keyboard for office computers', 'Kavita Nair'),
(3, 'Training', 'Whiteboard Marker', '45', '20', '900', 'Markers for training rooms', 'Manish Reddy'),
(4, 'HR Department', 'File Folder', '35', '30', '1050', 'Employee documentation files', 'Swati Desai'),
(5, 'Accounts', 'Calculator', '450', '4', '1800', 'Calculators for accounts team', 'Deepak Malhotra'),
(6, 'Administration', 'Office Register', '180', '10', '1800', 'Daily office registers', 'Ritu Kapoor'),
(7, 'IT Department', 'LAN Cable', '120', '15', '1800', 'Network cable replacement', 'Nitin Bhosale'),
(8, 'Marketing', 'Visiting Cards', '850', '5', '4250', 'Marketing team visiting cards', 'Meena Iyer'),
(9, 'Training', 'Notebook', '75', '25', '1875', 'Training participant notebooks', 'Arvind Chauhan'),
(10, 'HR Department', 'Printer Cartridge', '2200', '2', '4400', 'Printer cartridge replacement', 'Shalini Menon'),
(11, 'Administration', 'Cleaning Supplies', '550', '6', '3300', 'Office cleaning materials', 'Sanjay Verma'),
(12, 'Marketing', 'Promotional Flyers', '1200', '3', '3600', 'Promotional campaign material', 'Kavita Nair'),
(13, 'Accounts', 'Stapler Machine', '280', '5', '1400', 'Office stationery requirement', 'Manish Reddy'),
(14, 'IT Department', 'Mouse', '550', '6', '3300', 'Computer mouse replacement', 'Nitin Bhosale'),
(15, 'Training', 'Project File', '95', '20', '1900', 'Project documentation files', 'Arvind Chauhan');

-- --------------------------------------------------------

--
-- Table structure for table `request`
--

CREATE TABLE `request` (
  `REQ_ID` int(11) NOT NULL,
  `DNAME` varchar(50) NOT NULL,
  `DESCRIPTION` varchar(500) NOT NULL,
  `STATUS` varchar(20) NOT NULL,
  `REQ_RAISE_BY` varchar(20) NOT NULL,
  `REQUEST_DATE_TIME` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `request`
--

INSERT INTO `request` (`REQ_ID`, `DNAME`, `DESCRIPTION`, `STATUS`, `REQ_RAISE_BY`, `REQUEST_DATE_TIME`) VALUES
(1, 'IT Department', 'Request for new laptop for software development work', 'Pending', 'Rahul Sharma', '2026-08-01 04:00:00'),
(2, 'HR Department', 'Request for employee attendance report', 'Approved', 'Neha Kulkarni', '2026-08-01 04:45:00'),
(3, 'Finance Department', 'Request for monthly expense statement', 'Completed', 'Amit Patil', '2026-08-02 05:30:00'),
(4, 'Training Department', 'Request for projector installation in training room', 'Pending', 'Sneha Joshi', '2026-08-02 06:50:00'),
(5, 'Admin Department', 'Request for office stationery supplies', 'Approved', 'Vikas More', '2026-08-03 04:15:00'),
(6, 'IT Department', 'Request for database backup and maintenance', 'In Progress', 'Rohan Deshmukh', '2026-08-03 08:40:00'),
(7, 'HR Department', 'Request for new employee ID cards', 'Completed', 'Pooja Shinde', '2026-08-04 05:00:00'),
(8, 'Sales Department', 'Request for updated client contact list', 'Pending', 'Karan Mehta', '2026-08-04 09:30:00'),
(9, 'Training Department', 'Request for additional training materials', 'Approved', 'Priya Verma', '2026-08-05 05:55:00'),
(10, 'Finance Department', 'Request for payment verification report', 'In Progress', 'Suresh Pawar', '2026-08-05 10:40:00'),
(11, 'Admin Department', 'Request for office chair replacement', 'Pending', 'Anjali Gupta', '2026-08-06 03:50:00'),
(12, 'IT Department', 'Request for software installation on system', 'Completed', 'Nikhil Jadhav', '2026-08-06 08:10:00'),
(13, 'HR Department', 'Request for recruitment candidate database', 'Approved', 'Meera Nair', '2026-08-07 05:20:00'),
(14, 'Sales Department', 'Request for customer follow-up report', 'In Progress', 'Akash Singh', '2026-08-07 09:00:00'),
(15, 'Training Department', 'Request for additional classroom computers', 'Pending', 'Divya Rane', '2026-08-08 05:45:00'),
(16, 'Finance Department', 'Request for employee salary summary', 'Completed', 'Manish Kulkarni', '2026-08-08 10:15:00'),
(17, 'Admin Department', 'Request for maintenance of office equipment', 'Approved', 'Komal Desai', '2026-08-09 04:35:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `USER_ID` int(11) NOT NULL,
  `FNAME` varchar(20) NOT NULL,
  `LNAME` varchar(20) NOT NULL,
  `EMAILID` varchar(50) NOT NULL,
  `PHONENO` varchar(10) NOT NULL,
  `USERNAME` varchar(20) NOT NULL,
  `PASSWORD` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`USER_ID`, `FNAME`, `LNAME`, `EMAILID`, `PHONENO`, `USERNAME`, `PASSWORD`) VALUES
(1, 'Vedant', 'Chavan', 'malharchavan111@gmail.com', '7666618735', 'malhar', 'admin'),
(2, 'Shivam', 'Pampatwar', 'shivam@gmail.com', '7865214589', 'shivam', 'shivam@123'),
(3, 'Aaryan', 'Jadhav', 'aaryan@gmail.com', '8654796325', 'aaryan', 'aaryan@123'),
(4, 'Atharva', 'Patil', 'artharva@gmail.com', '9658741235', 'atharva', 'atharva@123');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_pay`
--

CREATE TABLE `vendor_pay` (
  `VENDOR_ID` int(11) NOT NULL,
  `V_NAME` varchar(20) NOT NULL,
  `V_COMPANY` varchar(20) NOT NULL,
  `V_SERVICE` varchar(50) NOT NULL,
  `V_PAYMENT` varchar(20) NOT NULL,
  `PAYMENT_BY` varchar(30) NOT NULL,
  `MODE` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor_pay`
--

INSERT INTO `vendor_pay` (`VENDOR_ID`, `V_NAME`, `V_COMPANY`, `V_SERVICE`, `V_PAYMENT`, `PAYMENT_BY`, `MODE`) VALUES
(1, 'Rajesh Kumar', 'Tech Solutions Pvt L', 'Software Maintenance', '25000', 'Amit Sharma', 'Bank Transfer'),
(2, 'Priya Mehta', 'Office Mart', 'Office Stationery', '8500', 'Neha Patil', 'UPI'),
(3, 'Suresh Pawar', 'CleanCare Services', 'Office Cleaning', '12000', 'Rahul Joshi', 'Cash'),
(4, 'Anjali Desai', 'Digital Print Hub', 'Printing Services', '6500', 'Sneha Kulkarni', 'UPI'),
(5, 'Vikas Shah', 'NetConnect Systems', 'Internet Services', '18000', 'Rohan Patil', 'Bank Transfer'),
(6, 'Meena Joshi', 'SecureGuard Agency', 'Security Services', '32000', 'Pooja Sharma', 'Cheque'),
(7, 'Karan Singh', 'CoolTech Services', 'AC Maintenance', '9500', 'Vivek More', 'Bank Transfer'),
(8, 'Sunita Rane', 'Furniture World', 'Office Furniture', '27500', 'Priya Nair', 'UPI'),
(9, 'Manoj Verma', 'Quick Courier Pvt Lt', 'Courier Services', '7200', 'Akash Jadhav', 'Cash'),
(10, 'Deepa Kulkarni', 'EventPro Solutions', 'Event Management', '45000', 'Nikhil Deshmukh', 'Bank Transfer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `all_enquiry`
--
ALTER TABLE `all_enquiry`
  ADD PRIMARY KEY (`ENQUIRY_ID`);

--
-- Indexes for table `client_pay`
--
ALTER TABLE `client_pay`
  ADD PRIMARY KEY (`CLIENT_ID`);

--
-- Indexes for table `employee_pay`
--
ALTER TABLE `employee_pay`
  ADD PRIMARY KEY (`EMPLOYEE_ID`);

--
-- Indexes for table `petty_cash`
--
ALTER TABLE `petty_cash`
  ADD PRIMARY KEY (`P_ID`);

--
-- Indexes for table `request`
--
ALTER TABLE `request`
  ADD PRIMARY KEY (`REQ_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`USER_ID`);

--
-- Indexes for table `vendor_pay`
--
ALTER TABLE `vendor_pay`
  ADD PRIMARY KEY (`VENDOR_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `all_enquiry`
--
ALTER TABLE `all_enquiry`
  MODIFY `ENQUIRY_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `client_pay`
--
ALTER TABLE `client_pay`
  MODIFY `CLIENT_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `employee_pay`
--
ALTER TABLE `employee_pay`
  MODIFY `EMPLOYEE_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `petty_cash`
--
ALTER TABLE `petty_cash`
  MODIFY `P_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `request`
--
ALTER TABLE `request`
  MODIFY `REQ_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `USER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `vendor_pay`
--
ALTER TABLE `vendor_pay`
  MODIFY `VENDOR_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
