-- ============================================================================
-- NEWYOU Gym Management System (wordle123-gym) — Self-Contained Demo Seed
-- ============================================================================
-- Safe reset & seed for live panelist demos.
-- Does NOT alter table schemas; only truncates and inserts clean demo records.
-- All relative dates use CURDATE() / NOW() so dashboard metrics, expiring-soon
-- badges, and insights charts stay populated on any presentation date.
--
-- Import into gym_db (after backing up):
--   C:\xampp\mysql\bin\mysql.exe -uroot gym_db < database-uploads\demo-seed.sql
-- ============================================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+08:00";

-- 1. Clean reset in reverse FK order (child -> parent)
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE `membergcashpaymentsubmissions`;
TRUNCATE TABLE `payment`;
TRUNCATE TABLE `attendance`;
TRUNCATE TABLE `agreement`;
TRUNCATE TABLE `memberaccountinvitations`;
TRUNCATE TABLE `memberaccounts`;
TRUNCATE TABLE `membership`;
TRUNCATE TABLE `member`;
TRUNCATE TABLE `staff`;
TRUNCATE TABLE `memberloginattempts`;
TRUNCATE TABLE `gcashpaymentsettings`;
TRUNCATE TABLE `paymentmethods`;
TRUNCATE TABLE `plan`;
TRUNCATE TABLE `roles`;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 2. Reference / Lookup Data
-- ============================================================================

-- Roles (includes corrected Manager description from rbac_manager_role_description.sql)
INSERT INTO `roles` (`RoleID`, `RoleName`, `Description`, `AccessLevel`, `IsDefault`, `CreatedAt`) VALUES
(1, 'Admin', 'Full system access with all privileges', 100, 0, NOW()),
(2, 'Manager', 'Manages gym operations, members, memberships, payments, plans, attendance, and reports. Cannot manage staff accounts or role permissions.', 50, 0, NOW()),
(3, 'Receptionist', 'Handles memberships, check-ins, and basic operations', 20, 1, NOW());

-- Plans
INSERT INTO `plan` (`PlanID`, `PlanName`, `Description`, `PlanType`, `Duration`, `Rate`, `IsActive`) VALUES
(1, 'Walk-In / Daily', 'Single-day full gym access including free weights and cardio zone', 'Days', 1, 150.00, 1),
(2, 'Standard 1 Month', '30-day unlimited gym access during regular operating hours', 'Months', 1, 800.00, 1),
(3, 'Premium 3 Months', 'Quarterly unlimited gym access with complimentary locker use', 'Months', 3, 2100.00, 1),
(4, 'Annual VIP', '12-month all-access VIP membership with priority locker and assessment', 'Months', 12, 7200.00, 1);

-- Payment Methods
INSERT INTO `paymentmethods` (`PaymentMethodID`, `MethodName`, `IsActive`, `Description`) VALUES
(1, 'Cash', 1, 'Over-the-counter cash payment'),
(2, 'GCash', 1, 'Mobile wallet transfer via GCash'),
(3, 'Card', 1, 'Debit or credit card terminal payment');

-- GCash Payment Settings (Singleton SettingsID = 1)
INSERT INTO `gcashpaymentsettings` (`SettingsID`, `RecipientName`, `MobileNumber`, `Instructions`, `UpdatedAt`) VALUES
(1, 'NEWYOU FITNESS GYM (DEMO)', '09170001234', 'Send the exact amount via GCash, copy your 13-digit Reference Number, and upload a clear screenshot of your receipt for manual staff verification.', NOW());

-- ============================================================================
-- 3. Staff Accounts (Admin, Manager, Receptionist — all Active)
-- ============================================================================
INSERT INTO `staff` (`StaffID`, `FirstName`, `LastName`, `Email`, `Phone`, `Photo`, `RoleID`, `Username`, `PasswordHash`, `HireDate`, `Status`, `LastLogin`, `CreatedAt`, `UpdatedAt`, `CreatedBy`, `UpdatedBy`) VALUES
(1, 'Christian', 'Supremo', 'christian.supremo@newyou.demo', '09171000001', NULL, 1, 'demo_admin', '$2y$10$2IfBi2vn35D6llfvPJ1czuzPxiWMTcB5KRCZRaKTbq6E5PWf2ZLye', DATE_SUB(CURDATE(), INTERVAL 400 DAY), 'Active', DATE_SUB(NOW(), INTERVAL 1 DAY), NOW(), NOW(), NULL, NULL),
(2, 'Dean', 'Mata', 'dean.mata@newyou.demo', '09171000002', NULL, 2, 'demo_manager', '$2y$10$2IfBi2vn35D6llfvPJ1czuzPxiWMTcB5KRCZRaKTbq6E5PWf2ZLye', DATE_SUB(CURDATE(), INTERVAL 260 DAY), 'Active', DATE_SUB(NOW(), INTERVAL 2 DAY), NOW(), NOW(), 1, 1),
(3, 'Ira', 'Flores', 'ira.flores@newyou.demo', '09171000003', NULL, 3, 'demo_reception', '$2y$10$2IfBi2vn35D6llfvPJ1czuzPxiWMTcB5KRCZRaKTbq6E5PWf2ZLye', DATE_SUB(CURDATE(), INTERVAL 120 DAY), 'Active', DATE_SUB(NOW(), INTERVAL 1 DAY), NOW(), NOW(), 1, 1);

-- ============================================================================
-- 4. Filipino Demo Members (7 members, all with active Member Portal accounts)
-- ============================================================================
INSERT INTO `member` (`MemberID`, `FirstName`, `LastName`, `Address`, `City`, `Province`, `Zipcode`, `Gender`, `DateOfBirth`, `PhoneNo`, `Email`, `JoinDate`, `EmergencyContactName`, `EmergencyContactNumber`, `MembershipStatus`, `Photo`, `CreatedBy`, `CreatedAt`) VALUES
(1, 'Juan', 'Dela Cruz', '128 Katipunan Ave', 'Quezon City', 'Metro Manila', '1108', 'Male', '1996-04-14', '09172000001', 'juan.delacruz@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 180 DAY), 'Elena Dela Cruz', '09173000001', 'Active', NULL, 1, DATE_SUB(NOW(), INTERVAL 180 DAY)),
(2, 'Maria Clara', 'Villanueva', '45 Shaw Blvd', 'Mandaluyong', 'Metro Manila', '1552', 'Female', '1998-09-22', '09172000002', 'maria.villanueva@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 140 DAY), 'Roberto Villanueva', '09173000002', 'Active', NULL, 2, DATE_SUB(NOW(), INTERVAL 140 DAY)),
(3, 'Carlo', 'Mendoza', '89 Taft Ave', 'Manila', 'Metro Manila', '1004', 'Male', '1995-01-30', '09172000003', 'carlo.mendoza@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 45 DAY), 'Liza Mendoza', '09173000003', 'Active', NULL, 3, DATE_SUB(NOW(), INTERVAL 45 DAY)),
(4, 'Bianca', 'Soriano', '210 Marcos Highway', 'Antipolo', 'Rizal', '1870', 'Female', '1999-07-11', '09172000004', 'bianca.soriano@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 90 DAY), 'Dante Soriano', '09173000004', 'Active', NULL, 2, DATE_SUB(NOW(), INTERVAL 90 DAY)),
(5, 'Miguel', 'Tan', '14 Banawe St', 'Quezon City', 'Metro Manila', '1114', 'Male', '1993-11-05', '09172000005', 'miguel.tan@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 120 DAY), 'Grace Tan', '09173000005', 'Inactive', NULL, 3, DATE_SUB(NOW(), INTERVAL 120 DAY)),
(6, 'Andrea', 'Lim', '77 Ortigas Ave', 'Pasig', 'Metro Manila', '1605', 'Female', '1997-03-19', '09172000006', 'andrea.lim@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 25 DAY), 'Henry Lim', '09173000006', 'Active', NULL, 1, DATE_SUB(NOW(), INTERVAL 25 DAY)),
(7, 'Rafael', 'Navarro', '33 Alabang-Zapote Rd', 'Las Pinas', 'Metro Manila', '1740', 'Male', '2000-06-08', '09172000007', 'rafael.navarro@newyou.demo', DATE_SUB(CURDATE(), INTERVAL 3 DAY), 'Teresa Navarro', '09173000007', 'Pending', NULL, 3, DATE_SUB(NOW(), INTERVAL 3 DAY));

-- Activated Member Portal Accounts (Username = lowercase email for member/login.php)
INSERT INTO `memberaccounts` (`MemberAccountID`, `MemberID`, `Username`, `PasswordHash`, `AccountStatus`, `LastLogin`, `CreatedAt`, `UpdatedAt`) VALUES
(1, 1, 'juan.delacruz@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 1 DAY), NOW(), NOW()),
(2, 2, 'maria.villanueva@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 2 DAY), NOW(), NOW()),
(3, 3, 'carlo.mendoza@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 3 DAY), NOW(), NOW()),
(4, 4, 'bianca.soriano@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 16 DAY), NOW(), NOW()),
(5, 5, 'miguel.tan@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 20 DAY), NOW(), NOW()),
(6, 6, 'andrea.lim@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', DATE_SUB(NOW(), INTERVAL 1 DAY), NOW(), NOW()),
(7, 7, 'rafael.navarro@newyou.demo', '$2y$10$Yz/Iu6yM1W9RBLzwmySFgOWWNeUvyMNYd.8n4LfeSKyibGnp2RaVC', 'Active', NULL, NOW(), NOW());

-- ============================================================================
-- 5. Memberships & Agreements
-- ============================================================================
-- Member 1 (Juan): historical + current Active Annual VIP through 2027-12-31 (QR demo)
-- Member 2 (Maria Clara): historical + current Active Premium 3 Months through 2027-06-30 (QR + Renewal demo)
-- Member 3 (Carlo): current Active Standard 1 Month, NO pending GCash submission (Act 1 GCash demo)
-- Member 4 (Bianca): Expiring Soon in 4 days + idle >14 days (Dashboard Upcoming Expirations + Insights At-Risk)
-- Member 5 (Miguel): Expired 12 days ago (Expired badge + Dashboard Expired count)
-- Member 6 (Andrea): current Active Standard 1 Month (New member / active chart)
-- Member 7 (Rafael): Pending Standard 1 Month, NO pending GCash submission (Pending badge / alt GCash demo)
INSERT INTO `membership` (`MembershipID`, `MemberID`, `PlanID`, `StaffID`, `StartDate`, `EndDate`, `RenewalDate`, `Status`) VALUES
(1, 1, 2, 1, DATE_SUB(CURDATE(), INTERVAL 180 DAY), DATE_SUB(CURDATE(), INTERVAL 150 DAY), NULL, 'Expired'),
(2, 1, 4, 1, DATE_SUB(CURDATE(), INTERVAL 15 DAY), '2027-12-31', DATE_SUB(CURDATE(), INTERVAL 15 DAY), 'Active'),
(3, 2, 2, 2, DATE_SUB(CURDATE(), INTERVAL 140 DAY), DATE_SUB(CURDATE(), INTERVAL 110 DAY), NULL, 'Expired'),
(4, 2, 3, 2, DATE_SUB(CURDATE(), INTERVAL 10 DAY), '2027-06-30', DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Active'),
(5, 3, 2, 3, DATE_SUB(CURDATE(), INTERVAL 10 DAY), DATE_ADD(CURDATE(), INTERVAL 20 DAY), NULL, 'Active'),
(6, 4, 3, 2, DATE_SUB(CURDATE(), INTERVAL 86 DAY), DATE_ADD(CURDATE(), INTERVAL 4 DAY), NULL, 'Active'),
(7, 5, 2, 3, DATE_SUB(CURDATE(), INTERVAL 42 DAY), DATE_SUB(CURDATE(), INTERVAL 12 DAY), NULL, 'Expired'),
(8, 6, 2, 1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), DATE_ADD(CURDATE(), INTERVAL 25 DAY), NULL, 'Active'),
(9, 7, 2, 3, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 30 DAY), NULL, 'Pending');

INSERT INTO `agreement` (`AgreementID`, `MemberID`, `MembershipID`, `AgreementDate`, `Terms`, `PhysicalConditionDetails`) VALUES
(1, 1, 2, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'Fit for strength and cardio training'),
(2, 2, 4, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'No medical restrictions reported'),
(3, 3, 5, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'Cleared for regular workouts'),
(4, 4, 6, DATE_SUB(CURDATE(), INTERVAL 86 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'No known conditions'),
(5, 5, 7, DATE_SUB(CURDATE(), INTERVAL 42 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'Mild knee soreness; avoids heavy squats'),
(6, 6, 8, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'Good general fitness'),
(7, 7, 9, CURDATE(), 'Standard NEWYOU gym safety, locker, and membership terms accepted.', 'Pending orientation session');

-- ============================================================================
-- 6. Historical Completed Payments (12 records across recent weeks & this month)
-- ============================================================================
INSERT INTO `payment` (`PaymentID`, `MembershipID`, `PaymentMethodID`, `StaffID`, `PaymentDate`, `AmountPaid`, `ReferenceNumber`, `PaymentStatus`, `Remarks`) VALUES
(1,  1, 1, 1, DATE_SUB(NOW(), INTERVAL 180 DAY),  800.00, NULL,            'Completed', 'Initial 1-month walk-in cash payment'),
(2,  3, 2, 2, DATE_SUB(NOW(), INTERVAL 140 DAY),  800.00, '1001234567890', 'Completed', 'Initial GCash payment'),
(3,  6, 3, 2, DATE_SUB(NOW(), INTERVAL 86 DAY),  2100.00, 'CARD-884210',   'Completed', 'Quarterly plan via debit card'),
(4,  7, 1, 3, DATE_SUB(NOW(), INTERVAL 42 DAY),   800.00, NULL,            'Completed', 'Walk-in cash payment'),
(5,  2, 2, 1, DATE_SUB(NOW(), INTERVAL 15 DAY),  7200.00, '2001987654321', 'Completed', 'Annual VIP renewal via GCash'),
(6,  4, 3, 2, DATE_SUB(NOW(), INTERVAL 10 DAY),  2100.00, 'CARD-991045',   'Completed', 'Premium 3-month renewal via card'),
(7,  5, 1, 3, DATE_SUB(NOW(), INTERVAL 10 DAY),   800.00, NULL,            'Completed', 'Standard 1-month cash payment'),
(8,  8, 2, 1, DATE_SUB(NOW(), INTERVAL 5 DAY),    800.00, '3001122334455', 'Completed', 'New member GCash payment'),
(9,  2, 1, 3, DATE_SUB(NOW(), INTERVAL 3 DAY),    150.00, NULL,            'Completed', 'Guest day pass add-on'),
(10, 4, 2, 2, DATE_SUB(NOW(), INTERVAL 2 DAY),    300.00, '4005566778899', 'Completed', 'Personal training intro session'),
(11, 6, 1, 3, DATE_SUB(NOW(), INTERVAL 1 DAY),    150.00, NULL,            'Completed', 'Walk-in locker rental fee'),
(12, 8, 1, 1, NOW(),                               150.00, NULL,            'Completed', 'Day guest pass');

-- ============================================================================
-- 7. Historical Attendance Logs (18 records across peak & off-peak hours)
--    All historical visits have CheckOut set so live QR check-in of GYM-1 / GYM-2
--    during the demo starts cleanly as a fresh Check-In.
-- ============================================================================
INSERT INTO `attendance` (`AttendanceID`, `MemberID`, `MembershipID`, `CheckIn`, `CheckOut`, `StaffID`) VALUES
-- Peak morning (07:00 - 09:00)
(1,  1, 2, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 12 DAY), '07:15:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 12 DAY), '08:40:00'), 3),
(2,  2, 4, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 11 DAY), '07:30:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 11 DAY), '08:55:00'), 3),
(3,  6, 8, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 9 DAY),  '08:05:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 9 DAY),  '09:20:00'), 3),
(4,  1, 2, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 7 DAY),  '07:20:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 7 DAY),  '08:45:00'), 3),
(5,  3, 5, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 5 DAY),  '08:15:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 5 DAY),  '09:30:00'), 2),
(6,  2, 4, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 2 DAY),  '07:45:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 2 DAY),  '09:10:00'), 3),
-- Off-peak midday (13:00 - 15:00)
(7,  3, 5, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '13:10:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 10 DAY), '14:25:00'), 3),
(8,  6, 8, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 6 DAY),  '14:00:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 6 DAY),  '15:15:00'), 2),
(9,  1, 2, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 4 DAY),  '13:30:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 4 DAY),  '14:50:00'), 3),
-- Peak evening (17:00 - 20:00)
(10, 1, 2, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 13 DAY), '18:05:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 13 DAY), '19:35:00'), 3),
(11, 2, 4, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 8 DAY),  '18:20:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 8 DAY),  '19:45:00'), 3),
(12, 3, 5, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 8 DAY),  '18:40:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 8 DAY),  '20:00:00'), 3),
(13, 6, 8, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 5 DAY),  '17:50:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 5 DAY),  '19:15:00'), 3),
(14, 1, 2, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 3 DAY),  '18:10:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 3 DAY),  '19:30:00'), 2),
(15, 2, 4, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 3 DAY),  '18:30:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 3 DAY),  '19:50:00'), 2),
(16, 3, 5, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY),  '18:15:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY),  '19:40:00'), 3),
(17, 6, 8, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY),  '19:00:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 1 DAY),  '20:15:00'), 3),
-- Older visit for Bianca (18 days ago) so Insights flags her as At-Risk (idle >= 14d + expiring in 4d)
(18, 4, 6, TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 18 DAY), '17:30:00'), TIMESTAMP(DATE_SUB(CURDATE(), INTERVAL 18 DAY), '18:45:00'), 3);
