# NEWYOU Gym Management System — Project Documentation

**Repository:** [ChristianSupremo/wordle123-gym](https://github.com/ChristianSupremo/wordle123-gym)  
**Application:** NEWYOU Gym Management System  
**Framework Used:** Native PHP (no full-stack PHP framework)  
**Database:** MySQL

## 1. Introduction

NEWYOU is a web-based Gym Management System designed to help gym administrators and staff manage the daily operations of a fitness center in one application. It provides tools for managing member records, staff accounts, membership plans, subscriptions, payments, and attendance. It also includes a separate member portal where members can view their own gym information.

The system was created to reduce manual record-keeping, make gym information easier to access, and help staff monitor memberships, payments, and member visits. The application uses PHP for server-side processing and MySQL for persistent data storage.

### Main Objectives

- Understand how to develop a dynamic web application using PHP, HTML, CSS, and JavaScript.
- Apply server-side programming and connect a web application to a MySQL relational database.
- Practice CRUD (Create, Read, Update, Delete) operations for members, staff, plans, memberships, and payments.
- Understand database tables, primary keys, foreign keys, and relationships.
- Implement authentication, session handling, role-based access control, and permission checks.
- Build a member-facing portal with access restricted to the authenticated member's own records.
- Implement attendance recording and membership monitoring.
- Handle manual GCash payment submissions with staff review and approval.
- Use Git and GitHub for source-code management and collaboration.

## 2. Project Structure

The repository is organized into PHP page files, reusable includes, controllers, API endpoints, assets, database scripts, and supporting documentation.

```text
wordle123-gym/
├── api/                         # AJAX/JSON endpoints for retrieving and updating data
├── assets/
│   ├── css/style/               # Main stylesheets, page styles, and logos
│   ├── js/                      # Client-side JavaScript
│   └── uploads/                 # Member and staff profile images
├── config/
│   └── db.php                   # MySQL/PDO database connection
├── controllers/                 # Form handlers and member/staff operations
├── database-uploads/
│   ├── ay2025-2026/             # Earlier database snapshots
│   ├── ay2026-2027/             # Current academic-year database scripts
│   └── migrations/              # Additive database migrations
├── docs/                        # Feature and implementation documentation
├── includes/
│   ├── components/              # Reusable interface components
│   ├── helpers/                 # Permission, CSRF, modal, and table helpers
│   └── *.php                    # Shared layouts, functions, and modal files
├── member/                      # Member login and member portal pages
├── tests/                       # Available checks and test scripts
├── attendance.php               # Staff attendance/check-in management
├── dashboard.php                # Staff dashboard and summary information
├── gcash_proof.php              # Authorized delivery of private payment proofs
├── gcash_submissions.php        # Staff GCash submission review queue
├── index.php                    # Staff login page
├── insights.php                 # Reports and gym insights
├── members.php                  # Member management
├── memberships.php              # Membership management
├── payments.php                 # Staff payment management
├── plans.php                    # Membership plan management
├── staff.php                    # Staff account management
├── logout.php                   # Staff logout
└── README.md                    # Repository overview and setup notes
```

### Important folders and files

- **config/db.php** – creates the PDO connection to the MySQL database named `gym_db`.
- **includes/functions.php** – shared staff-side functions, authentication checks, and common utilities.
- **includes/helpers/permission_helper.php** – role and permission checks for protected staff actions.
- **includes/helpers/csrf_helper.php** – CSRF token generation and validation for state-changing requests.
- **controllers/** – processes member and staff creation, updates, invitations, and account-status changes.
- **api/** – provides endpoints used by the interface to retrieve details and perform selected updates.
- **member/** – contains the separate member login, dashboard, attendance, membership, payment, QR, and profile pages.
- **database-uploads/** – contains the base database scripts, sample data, and migrations required by the application.
- **docs/** – contains additional documentation for the member portal and manual GCash payment workflow.

## 3. Setup and Installation

### Prerequisites

Install the following before running the project:

- **XAMPP** – provides Apache, PHP, MySQL/MariaDB, and phpMyAdmin.
- **PHP** – a version compatible with the installed XAMPP release, with PDO MySQL enabled.
- **MySQL or MariaDB** – relational database server (included in XAMPP).
- **Visual Studio Code** or another code editor.
- **Git** – to clone the repository and manage source-code changes.
- **Web browser** – Chrome, Firefox, Edge, or another modern browser.

The application also uses JavaScript and CSS in the browser. Some interface resources, including Chart.js and Bootstrap Icons, are loaded from public CDNs, so an internet connection may be needed for those resources.

### Installation Steps

1. **Start XAMPP.** Open the XAMPP Control Panel and start Apache and MySQL.

2. **Clone the repository.** Open a terminal and run:

   ```bash
   git clone https://github.com/ChristianSupremo/wordle123-gym.git
   ```

3. **Move the project into the web directory.** Place the `wordle123-gym` folder inside XAMPP's `htdocs` directory. On a typical Windows installation, this is:

   ```text
   C:\\xampp\\htdocs\\wordle123-gym
   ```

4. **Create the database.** Open [http://localhost/phpmyadmin](http://localhost/phpmyadmin), create a database named `gym_db`, and select it.

5. **Import the base schema.** Import the database structure file:

   `database-uploads/ay2026-2027/10-26/create_gym_db.sql`

6. **Import sample data if needed.** For a demonstration environment, import:

   `database-uploads/ay2026-2027/10-26/insert_gym_db.sql`

   **Warning:** This is a sample-data script. It deletes existing rows from several application tables before inserting demonstration records. Do not run it against a database containing data you need to keep.

7. **Apply the additional database scripts in order.** With `gym_db` selected in phpMyAdmin, run the following scripts:

   - `attendance_migration.sql`
   - `database-uploads/migrations/rbac_manager_role_description.sql`
   - `database-uploads/migrations/member_accounts.sql`
   - `database-uploads/migrations/member_portal_phase_2.sql`
   - `database-uploads/migrations/member_gcash_payment_submissions.sql`

   These scripts add attendance, member portal accounts, login-attempt tracking, and manual GCash submission/review support. Back up the database before applying migrations. The migrations are intended to be applied to the matching base schema.

8. **Check the database connection.** Open `config/db.php`. The default local settings in the repository are:

   - Host: `localhost`
   - Database: `gym_db`
   - Username: `root`
   - Password: empty

   Change these values if your local MySQL configuration is different. Do not use the sample credentials in a production deployment.

9. **Configure GCash proof uploads if testing the member payment workflow.** The application requires a writable private upload directory outside the public web root. Configure the `NEWYOU_PRIVATE_UPLOAD_DIR` environment variable with an absolute path and ensure the PHP/Apache process can write to it. Configure the actual recipient name and mobile number in `GcashPaymentSettings`; do not leave sample or blank recipient details for real use. PHP upload limits should allow at least 6 MB per uploaded file and an 8 MB POST request; the application enforces a 5 MB proof-image limit.

10. **Open the application.** Visit:

    - Staff login: [http://localhost/wordle123-gym/index.php](http://localhost/wordle123-gym/index.php)
    - Member login: [http://localhost/wordle123-gym/member/login.php](http://localhost/wordle123-gym/member/login.php)

11. **Sign in.** Use the demonstration staff account details supplied with the sample database, if that sample data has been imported. Change demonstration passwords before using the application beyond local testing. Member accounts must be activated through the member invitation process before members can sign in.

## 4. Software Requirement Specifications

The system provides the following main features.

### Staff and Administration

- **Staff Login and Logout:** Allows authorized staff to sign in and securely end their sessions.
- **Role-Based Access Control:** Restricts pages and actions according to assigned roles and permissions, such as Admin, Manager, and Receptionist.
- **Dashboard:** Displays summary information such as total members, active and expired memberships, monthly revenue, members per plan, new members, and upcoming membership expirations.
- **Member Management:** Allows authorized staff to add, view, search, filter, and update member records.
- **Staff Management:** Allows authorized users to view, add, edit, and activate or deactivate staff accounts according to their permissions.
- **Membership Plan Management:** Allows staff with the required permissions to maintain available plans, descriptions, durations, and rates.
- **Membership Management:** Allows staff to create and manage member subscriptions, view membership details, and process renewals.
- **Payment Management:** Allows staff to record and manage payments associated with memberships, including payment method, amount, date, reference number, and status.
- **Attendance Management:** Records member check-ins and check-outs and provides visit history for monitoring gym attendance.
- **Reports and Insights:** Provides summaries and visual information to help staff review gym operations.
- **Member QR Code:** Provides a member-specific QR code that can be used by the gym's check-in process.

### Member Portal

- **Member Account Activation:** Allows a member to activate an account using a staff-created invitation link.
- **Member Login and Logout:** Provides a separate authentication flow for gym members.
- **Member Dashboard:** Shows the member's membership status, remaining membership time, attendance summary, payment totals, recent activity, and expiry notices.
- **Membership Viewing:** Allows members to view their current plan and membership history. Membership records are read-only for members.
- **Payment History:** Allows members to view their recorded payment history.
- **Attendance History:** Allows members to view their visits, including check-in/check-out information and attendance summaries.
- **Member QR Code:** Displays the member's own QR code for gym check-in.
- **Profile Management:** Allows members to view account information, update selected contact and emergency-contact details, and change their password.
- **Portal Access Control:** Allows authorized staff to enable or disable a member's portal account.

### Manual GCash Payment Submission

- **GCash Payment Instructions:** Displays the gym's configured GCash recipient details and payment instructions.
- **Payment Submission:** Allows a logged-in member to select an eligible membership, enter the amount and GCash reference number, and upload a proof-of-payment image.
- **Submission Status:** Keeps a submission marked as Pending until staff review. Members can view the status and staff remarks.
- **Staff Review:** Allows authorized staff to inspect submitted details and proof, then approve or reject a submission.
- **Payment Record Creation on Approval:** Creates the corresponding completed payment record only after staff approval. Rejection does not create a payment record.
- **Manual Verification:** The workflow is staff-reviewed. It does not connect to the GCash API or automatically verify a transfer.

## 5. Technologies Used

- **PHP (Native PHP)** – handles server-side logic, authentication, sessions, form processing, database operations, and page rendering.
- **MySQL / MariaDB** – stores staff, member, plan, membership, payment, attendance, account, and GCash submission records.
- **HTML5** – structures the pages and forms.
- **CSS3** – styles the administrative interface and member portal.
- **JavaScript (Vanilla JavaScript)** – provides client-side interactions, dynamic forms, filters, modal behavior, and asynchronous requests.
- **PDO (PHP Data Objects)** – connects PHP to MySQL and executes prepared database queries.
- **Chart.js** – displays dashboard charts and visual summaries.
- **Bootstrap Icons** – supplies interface icons.
- **XAMPP** – provides the local Apache and MySQL development environment.
- **phpMyAdmin** – supports local database creation, importing, and administration.
- **Git and GitHub** – support version control, source-code hosting, and collaboration.
- **Visual Studio Code** – serves as the development editor.

## 6. Contributions

The project is organized into functional areas so that development and maintenance work can be divided among contributors. The contribution descriptions below identify the main areas of work represented in the application; add or adjust contributor names based on your group's actual work.

- **System Design and Integration:** Planning the application structure and integrating the staff management system with the member portal.
- **Database Design:** Creating and maintaining the MySQL schema, table relationships, and database migrations.
- **Backend Development:** Implementing PHP pages, controllers, API endpoints, authentication, permissions, and database operations.
- **Frontend Development:** Building the administrative dashboard, forms, tables, modals, member portal pages, and responsive styling.
- **Gym Operations Features:** Implementing member, staff, membership, plan, payment, attendance, and reporting features.
- **Member Portal and Payment Workflow:** Implementing member account activation, member-specific access, QR code viewing, and manual GCash submission with staff review.
- **Testing and Documentation:** Checking application workflows, preparing setup instructions, documenting features, and maintaining the project repository.

**Project contributors:** Add the names of the actual group members and the specific modules each person handled before submitting this document.

---

*Documentation is based on the repository's current source code and database scripts. Local configuration, sample data, and deployment settings may need to be adjusted for each development environment.*
