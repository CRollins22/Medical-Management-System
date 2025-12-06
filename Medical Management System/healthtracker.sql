-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 26, 2025 at 05:07 PM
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
-- Database: `healthtracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `appointment_time`, `reason`) VALUES
(1, 1, 2, '2025-01-10', '10:00:00', 'Routine checkup'),
(2, 2, 1, '2025-01-12', '14:30:00', 'Chest pain consultation'),
(3, 3, 3, '2025-01-15', '09:00:00', 'Diabetes follow-up'),
(4, 4, 4, '2025-01-16', '11:30:00', 'Prenatal checkup'),
(5, 5, 5, '2025-01-18', '15:00:00', 'Skin rash evaluation'),
(6, 6, 6, '2025-01-20', '08:45:00', 'Mental health consultation'),
(7, 7, 1, '2025-01-22', '13:15:00', 'Hypertension monitoring'),
(8, 8, 2, '2025-01-25', '10:30:00', 'Annual physical exam'),
(9, 9, 3, '2025-01-28', '14:00:00', 'Blood sugar review'),
(10, 10, 4, '2025-02-01', '16:20:00', 'Postpartum check'),
(11, 11, 7, '2025-02-03', '09:30:00', 'Child vaccination'),
(12, 12, 8, '2025-02-05', '11:00:00', 'Migraine treatment'),
(13, 13, 9, '2025-02-08', '15:45:00', 'Knee pain assessment'),
(14, 14, 10, '2025-02-10', '08:00:00', 'Cancer screening'),
(15, 15, 5, '2025-02-12', '12:30:00', 'Acne treatment'),
(16, 1, 1, '2025-12-12', '11:30:00', 'Migraine');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_backup`
--

CREATE TABLE `appointment_backup` (
  `appointment_id` int(11) NOT NULL DEFAULT 0,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_backup`
--

INSERT INTO `appointment_backup` (`appointment_id`, `patient_id`, `doctor_id`, `appointment_date`, `appointment_time`, `reason`) VALUES
(1, 1, 2, '2025-01-10', '10:00:00', 'Routine checkup'),
(2, 2, 1, '2025-01-12', '14:30:00', 'Chest pain consultation'),
(5, 4, 2, '2025-12-12', '10:30:00', 'Migraine'),
(7, 5, 1, '2025-11-25', '13:46:59', 'Migraine'),
(8, 7, 1, '2025-11-25', '13:51:39', 'Diarrhoea');

-- --------------------------------------------------------

--
-- Table structure for table `billing`
--

CREATE TABLE `billing` (
  `billing_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_status` enum('Pending','Paid','Cancelled') DEFAULT NULL,
  `date_issued` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billing`
--

INSERT INTO `billing` (`billing_id`, `patient_id`, `appointment_id`, `amount`, `payment_status`, `date_issued`) VALUES
(1, 1, 1, 5000.00, 'Paid', '2025-01-10'),
(2, 2, 2, 3000.00, 'Pending', '2025-01-12'),
(3, 3, 3, 4500.00, 'Paid', '2025-01-15'),
(4, 4, 4, 6000.00, 'Paid', '2025-01-16'),
(5, 5, 5, 3500.00, 'Pending', '2025-01-18'),
(6, 6, 6, 8000.00, 'Paid', '2025-01-20'),
(7, 7, 7, 2500.00, 'Cancelled', '2025-01-22'),
(8, 8, 8, 4000.00, 'Paid', '2025-01-25'),
(9, 9, 9, 4700.00, 'Pending', '2025-01-28'),
(10, 10, 10, 5500.00, 'Paid', '2025-02-01'),
(11, 11, 11, 2800.00, 'Paid', '2025-02-03'),
(12, 12, 12, 5200.00, 'Pending', '2025-02-05'),
(13, 13, 13, 6800.00, 'Paid', '2025-02-08'),
(14, 14, 14, 7500.00, 'Paid', '2025-02-10'),
(15, 15, 15, 3200.00, 'Pending', '2025-02-12');

-- --------------------------------------------------------

--
-- Table structure for table `billing_backup`
--

CREATE TABLE `billing_backup` (
  `billing_id` int(11) NOT NULL DEFAULT 0,
  `patient_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_status` enum('Pending','Paid','Cancelled') DEFAULT NULL,
  `date_issued` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billing_backup`
--

INSERT INTO `billing_backup` (`billing_id`, `patient_id`, `appointment_id`, `amount`, `payment_status`, `date_issued`) VALUES
(1, 1, 1, 5000.00, 'Paid', '2025-01-10'),
(2, 2, 2, 3000.00, 'Pending', '2025-01-12');

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `doctor_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`doctor_id`, `name`, `specialty`, `contact`) VALUES
(1, 'Dr. Amina Hassan', 'Cardiologist', '0733445566'),
(2, 'Dr. Peter Kamau', 'General Physician', '0788994455'),
(3, 'Dr. Sarah Chemutai', 'Endocrinologist', '0722334455'),
(4, 'Dr. Jane Muthoni', 'Gynecologist', '0744556677'),
(5, 'Dr. Brian Maina', 'Dermatologist', '0766778899'),
(6, 'Dr. Lucy Wanjiru', 'Psychiatrist', '0788990011'),
(7, 'Dr. Mark Otieno', 'Pediatrician', '0733669988'),
(8, 'Dr. Faith Atieno', 'Neurologist', '0755887744'),
(9, 'Dr. Charles Kipkorir', 'Orthopedic Surgeon', '0777996633'),
(10, 'Dr. Nancy Wambui', 'Oncologist', '0799115522');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_backup`
--

CREATE TABLE `doctor_backup` (
  `doctor_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_backup`
--

INSERT INTO `doctor_backup` (`doctor_id`, `name`, `specialty`, `contact`) VALUES
(1, 'Dr. Amina Hassan', 'Cardiologist', '0733445566'),
(2, 'Dr. Peter Kamau', 'General Physician', '0788994455');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `patient_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`patient_id`, `name`, `age`, `gender`, `contact`) VALUES
(1, 'John Mwangi', 32, 'Male', '0712345678'),
(2, 'Mary Wanjiku', 27, 'Other', '0798765432'),
(3, 'David Ochieng', 45, 'Male', '0723456789'),
(4, 'Susan Akinyi', 29, 'Female', '0734567890'),
(5, 'James Kipchoge', 38, 'Male', '0745678901'),
(6, 'Grace Wambui', 52, 'Female', '0756789012'),
(7, 'Robert Mutua', 61, 'Male', '0767890123'),
(8, 'Elizabeth Njeri', 34, 'Female', '0778901234'),
(9, 'Michael Odhiambo', 41, 'Male', '0789012345'),
(10, 'Sarah Auma', 26, 'Other', '0790123456'),
(11, 'Pauline Adhiambo', 33, 'Male', '0701122334'),
(12, 'Samuel Gitonga', 55, 'Male', '0702233445'),
(13, 'Rebecca Nyong\'o', 28, 'Female', '07033445566'),
(14, 'Daniel Mbugua', 47, 'Male', '0704455667'),
(15, 'Esther Wairimu', 39, 'Other', '0705566778');

-- --------------------------------------------------------

--
-- Table structure for table `patient_backup`
--

CREATE TABLE `patient_backup` (
  `patient_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_backup`
--

INSERT INTO `patient_backup` (`patient_id`, `name`, `age`, `gender`, `contact`) VALUES
(1, 'John Mwangi', 32, 'Male', '0712345678'),
(2, 'Mary Wanjiku', 27, 'Female', '0798765432'),
(3, 'Test Patient', 25, 'Female', '0711223344'),
(4, 'Jane Doe', 30, 'Female', '0722334455'),
(5, 'Maya Alea', 25, 'Female', '0711223344'),
(6, 'Michael Sheen', 23, 'Male', '0768418181'),
(7, 'Test Patient', 25, 'Male', '0711223344'),
(8, 'Liam Kamau', 23, 'Male', '0712345678'),
(9, 'Karama Ali', 16, 'Other', '0711111111');

-- --------------------------------------------------------

--
-- Table structure for table `record`
--

CREATE TABLE `record` (
  `record_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment` text DEFAULT NULL,
  `date_created` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `record`
--

INSERT INTO `record` (`record_id`, `patient_id`, `doctor_id`, `diagnosis`, `treatment`, `date_created`) VALUES
(1, 1, 2, 'Healthy, normal vitals', 'Exercise and balanced diet', '2025-01-10'),
(2, 2, 1, 'Mild angina', 'Nitroglycerin prescription and rest', '2025-01-12'),
(3, 3, 3, 'Type 2 Diabetes', 'Metformin 500mg twice daily', '2025-01-15'),
(4, 4, 4, 'Healthy pregnancy - 24 weeks', 'Prenatal vitamins and regular checkups', '2025-01-16'),
(5, 5, 5, 'Contact dermatitis', 'Hydrocortisone cream application', '2025-01-18'),
(6, 6, 6, 'Generalized anxiety disorder', 'Cognitive behavioral therapy and relaxation techniques', '2025-01-20'),
(7, 7, 1, 'Stage 1 Hypertension', 'Lisinopril 10mg daily', '2025-01-22'),
(8, 8, 2, 'Healthy with slightly elevated cholesterol', 'Diet modification and exercise', '2025-01-25'),
(9, 9, 3, 'Prediabetes', 'Lifestyle changes and monitoring', '2025-01-28'),
(10, 10, 4, 'Normal postpartum recovery', 'Continue iron supplements', '2025-02-01'),
(11, 11, 7, 'Healthy child development', 'Completed vaccination schedule', '2025-02-03'),
(12, 12, 8, 'Chronic migraines', 'Sumatriptan 50mg as needed', '2025-02-05'),
(13, 13, 9, 'Mild osteoarthritis in right knee', 'Physical therapy and ibuprofen', '2025-02-08'),
(14, 14, 10, 'Benign skin lesion', 'No treatment needed, monitor annually', '2025-02-10'),
(15, 15, 5, 'Moderate acne vulgaris', 'Topical retinoid and antibiotic cream', '2025-02-12'),
(16, 7, 1, 'Hypertension', 'Blood Thinners, Change Diet', '2025-11-26'),
(17, 9, 1, 'Hypertension', 'Blood thinners', '2025-11-26'),
(18, 3, 8, 'Brain Tumor', 'Ray Treatment', '2025-11-26');

-- --------------------------------------------------------

--
-- Table structure for table `record_backup`
--

CREATE TABLE `record_backup` (
  `record_id` int(11) NOT NULL DEFAULT 0,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment` text DEFAULT NULL,
  `date_created` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `record_backup`
--

INSERT INTO `record_backup` (`record_id`, `patient_id`, `doctor_id`, `diagnosis`, `treatment`, `date_created`) VALUES
(1, 1, 2, 'Healthy', 'Exercise and balanced diet', '2025-01-10'),
(2, 2, 1, 'Mild angina', 'Medication and rest', '2025-01-12'),
(3, 8, 1, 'HIV', 'ARV', '2025-11-25');

-- --------------------------------------------------------

--
-- Table structure for table `visit`
--

CREATE TABLE `visit` (
  `visit_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  `diagnosis` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visit`
--

INSERT INTO `visit` (`visit_id`, `patient_id`, `doctor_id`, `visit_date`, `diagnosis`, `notes`) VALUES
(1, 1, 2, '2025-01-10', 'Healthy', 'Recommended regular exercise and annual checkups'),
(2, 2, 1, '2025-01-12', 'Mild angina', 'Scheduled follow-up in 2 weeks, avoid strenuous activity'),
(3, 3, 3, '2025-01-15', 'Type 2 Diabetes', 'Educated on blood sugar monitoring and diet control'),
(4, 4, 4, '2025-01-16', 'Normal pregnancy', 'Discussed nutrition and prenatal care, next visit in 4 weeks'),
(5, 5, 5, '2025-01-18', 'Contact dermatitis', 'Identified potential allergens, avoid nickel jewelry'),
(6, 6, 6, '2025-01-20', 'Anxiety disorder', 'Patient responding well to therapy techniques'),
(7, 7, 1, '2025-01-22', 'Hypertension', 'Blood pressure improved with medication, continue monitoring'),
(8, 8, 2, '2025-01-25', 'Hypercholesterolemia', 'Recommended Mediterranean diet, follow up in 3 months'),
(9, 9, 3, '2025-01-28', 'Prediabetes', 'Lifestyle intervention successful, continue current plan'),
(10, 10, 4, '2025-02-01', 'Postpartum care', 'Mother and baby doing well, breastfeeding established'),
(11, 11, 7, '2025-02-03', 'Well-child visit', 'Child meeting all developmental milestones appropriately'),
(12, 12, 8, '2025-02-05', 'Migraine', 'Trigger identification helpful, medication effective'),
(13, 13, 9, '2025-02-08', 'Osteoarthritis', 'Physical therapy exercises demonstrated, good compliance'),
(14, 14, 10, '2025-02-10', 'Benign lesion', 'Patient relieved, no further action required'),
(15, 15, 5, '2025-02-12', 'Acne', 'Skin showing improvement with current treatment regimen');

-- --------------------------------------------------------

--
-- Table structure for table `visit_backup`
--

CREATE TABLE `visit_backup` (
  `visit_id` int(11) NOT NULL DEFAULT 0,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `visit_date` date DEFAULT NULL,
  `diagnosis` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visit_backup`
--

INSERT INTO `visit_backup` (`visit_id`, `patient_id`, `doctor_id`, `visit_date`, `diagnosis`, `notes`) VALUES
(1, 1, 2, '2025-01-10', 'Healthy', 'Recommended regular exercise'),
(2, 2, 1, '2025-01-12', 'Mild angina', 'Scheduled follow-up in 2 weeks');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `idx_appointment_patient_id` (`patient_id`);

--
-- Indexes for table `billing`
--
ALTER TABLE `billing`
  ADD PRIMARY KEY (`billing_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `appointment_id` (`appointment_id`),
  ADD KEY `idx_billing_patient_id` (`patient_id`);

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`doctor_id`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `record`
--
ALTER TABLE `record`
  ADD PRIMARY KEY (`record_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `idx_record_patient_id` (`patient_id`);

--
-- Indexes for table `visit`
--
ALTER TABLE `visit`
  ADD PRIMARY KEY (`visit_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `idx_visit_patient_id` (`patient_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `billing`
--
ALTER TABLE `billing`
  MODIFY `billing_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `doctor`
--
ALTER TABLE `doctor`
  MODIFY `doctor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `patient`
--
ALTER TABLE `patient`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `record`
--
ALTER TABLE `record`
  MODIFY `record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `visit`
--
ALTER TABLE `visit`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointment`
--
ALTER TABLE `appointment`
  ADD CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  ADD CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`);

--
-- Constraints for table `billing`
--
ALTER TABLE `billing`
  ADD CONSTRAINT `billing_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  ADD CONSTRAINT `billing_ibfk_2` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`appointment_id`);

--
-- Constraints for table `record`
--
ALTER TABLE `record`
  ADD CONSTRAINT `record_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  ADD CONSTRAINT `record_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`);

--
-- Constraints for table `visit`
--
ALTER TABLE `visit`
  ADD CONSTRAINT `visit_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  ADD CONSTRAINT `visit_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
