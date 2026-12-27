# UTM Admission Course Finder

**SECV2223 Web Programming - Group 1 Bertahan**

This repository is the basic starting point for our full-stack group project. Our case study is **UTM Admission - Course Finder**. The applicant's goal is to filter programmes by level and field, compare two programmes, read entry requirements and fees, and save a shortlist after signing in. Administrators will maintain programmes, requirements and fees.

**Current status: starter only.** The homepage, database schema, fictional sample data, shared PHP helpers and handover documents are included. The catalogue, SQL filter handlers, comparison, programme details, login, shortlist and admin CRUD still need to be built by the team. This is not the final submission.

## Start here

- [Requirements and current gaps](docs/REQUIREMENTS.md)
- [Draft journeys, sitemap and database contract](docs/DESIGN.md)
- [Work allocation and milestones](docs/TEAM-PLAN.md)
- [Part C test record template](docs/TEST-PLAN.md)
- [Starter validation and its limits](docs/VALIDATION.md)
- [Team Git workflow](CONTRIBUTING.md)
- [AI assistance and source acknowledgements](docs/AI-USAGE.md)

The lecturer's written project brief is the course requirements source. The supplied Group 1 plan and updated journey map define our chosen scope. See the source list in [REQUIREMENTS.md](docs/REQUIREMENTS.md). The Assignment 2 ZIP and recording summary were mentioned in the plan but were not supplied for this starter; their contents have not been assumed or copied.

## Stack

HTML, CSS, JavaScript, plain PHP and MySQL. Use XAMPP for the team's local setup, as specified in the team plan. The lecturer also permits MAMP. Bootstrap is allowed for styling; no styling framework is installed in this starter. Back-end frameworks such as Laravel are excluded by the brief.

Use PHP 8.1 or later with PDO MySQL enabled for this starter. This version target is an implementation choice, not a version stated by the lecturer. XAMPP distributions may label their MySQL-compatible database server as MariaDB.

## Local setup with XAMPP

1. Start **Apache** and **MySQL** in the XAMPP control panel.
2. Clone the repository into XAMPP's `htdocs` directory. For a usual Windows installation:

   ```powershell
   git clone https://github.com/aisar12897/Web-Programming-Project.git C:\xampp\htdocs\Web-Programming-Project
   ```

   Adjust the path if XAMPP is installed elsewhere. If downloading a ZIP, extract it so that `index.php` is directly inside `htdocs/Web-Programming-Project/`.
3. Copy `config/database.example.php` to `config/database.php`. Set your local database host, port, username and password in that one file. The example's empty password is only a common local XAMPP default; use your actual settings. The real configuration file is ignored by Git.
4. Open phpMyAdmin and import `database/schema.sql`, then `database/seed.sql`. These scripts target a **new local database** named `group1_course_finder`. Use a fresh database for the first import. The seed is a one-time import, not an update or reset script.
5. Open `http://localhost/Web-Programming-Project/`. This displays the starter homepage. It does not connect to MySQL, so loading it alone does not verify the database connection.
6. In phpMyAdmin, select `group1_course_finder` and run:

   ```sql
   SHOW TABLES;
   SELECT COUNT(*) AS sample_programmes FROM programme;
   SELECT level, field, COUNT(*) AS records
   FROM programme GROUP BY level, field;
   ```

   The initial import creates five tables and 20 fictional programmes, with sample faculties and entry requirements. It deliberately creates no login accounts or saved shortlists.

No Node.js build, Composer installation or external PHP framework is required.

## Test accounts

**No test login is implemented yet, and no credentials are available in this starter.** Fatin's workstream must add one public and one admin test account, hash passwords with `password_hash()`, verify them with `password_verify()`, and replace this paragraph with the local test credentials before final submission. Do not store real passwords in the repository.

## Repository layout

```text
index.php                       Starter homepage
assets/css/style.css            Responsive starter styling
assets/js/main.js               Reserved for client-side behaviour
config/database.example.php     Example for the one local DB configuration
includes/database.php           Reusable PDO connection function
includes/helpers.php            Shared HTML output escaping
database/schema.sql             Five related tables
database/seed.sql               20 fictional sample programmes
docs/                           Design drafts, requirements and handover
```

The `.htaccess` files in `config`, `includes` and `database` deny direct HTTP access under Apache 2.4 when overrides are enabled. They do not implement account authentication or admin role checks. Use `includes/database.php` for connections; do not duplicate credentials in feature pages.

## What each person adds next

| Member | Main workstream from the supplied plan |
| --- | --- |
| Aisar | Review the shared schema/configuration, verify a fresh XAMPP install, build server-side SQL filters for level and field, and maintain setup instructions. |
| Idham | Build admin programme CRUD and entry-requirement/fee editing; show that changes appear publicly. |
| Fatin | Build login/logout, role checks and account-specific saved shortlists; complete the three-level sitemap and coordinate the final ZIP. |
| Atikah | Bring in the Assignment 2 front end, build comparison and live details, update the public journey and compile the report. |

The team should review the starter table/column names together before feature work. The 20 generated examples are starter fixtures, not evidence that members have completed the plan's five-record contribution each. Review or replace them together and retain at least 20 fictional programmes.

## Before submission

Complete both journeys and the test record, integrate the Assignment 2 prototype, record changes and their reasons, and acknowledge sources and AI use. The final package needs all source/assets and SQL, this completed README with local test credentials, the design-report PDF, and a video of up to five minutes. The team proposes `Group1_CourseFinder.zip`, following the lecturer's naming convention. Exact milestone dates await confirmation in class.
