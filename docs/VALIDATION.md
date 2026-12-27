# Starter validation record

These checks cover the basic repository foundation. They do not mark the unfinished application or the team's Part C acceptance cases as passed.

## Requirements review

The lecturer's three-page PDF, the three-page rendered Group 1 plan, and both supplied versions of the two-page journey map were read. The requirement-to-file/gap mapping is in REQUIREMENTS.md. The chosen Course Finder case, two-programme comparison, five-table design and work allocation agree with the supplied team documents and fit the written brief. Implementation details introduced by this starter are labelled as choices. Unavailable prototype/recording contents and dates have not been inferred.

## Executed technical checks

| Check | Environment and result |
| --- | --- |
| PHP syntax | PHP 8.2 CLI: index.php, config/database.example.php, includes/database.php and includes/helpers.php all passed lint. |
| Fresh SQL import | MariaDB 10.11 in an isolated temporary test environment: schema.sql and seed.sql imported. Five tables, 20 programme records and 20 requirement records were confirmed. |
| PDO configuration/helper | PHP 8.2 with PDO MySQL connected using a separate temporary local configuration and reused the connection. No test configuration was added to the repository. |
| Escaping | Markup, ampersand and both quote types escaped correctly; UTF-8 text was preserved. |
| Sample filter data | A parameterised SQL level/field condition returned the expected fixture subset; a nonmatching condition returned zero. This verifies data/query support, not an implemented catalogue handler. |
| Database constraints | Duplicate account-programme links were rejected; deleting a programme removed its requirement and saved links for both test accounts. The test transaction was rolled back, leaving the original 20 programmes and zero accounts. |
| Starter page | Headless Chromium: HTTP 200 at 1280 px, 375 px and 320 px widths; no horizontal page overflow or JavaScript errors. CSS and JavaScript assets returned 200. Desktop/mobile screenshots were inspected. |
| Repository hygiene | Relative Markdown links resolved; real local configuration and generated outputs were ignored; example/shared files remained trackable; git diff --check passed. |

## Limits and remaining checks

- A fresh Windows XAMPP/MAMP installation was not run in this Cloud environment. Aisar must perform the team's clean XAMPP check.
- Apache-specific .htaccess rules were not exercised by the PHP development server used for the page check. Verify that direct access is denied under the team's Apache configuration.
- Login, role enforcement, server/client form validation, actual SQL filter handlers, comparison, programme details, saved shortlist and admin CRUD remain unimplemented. Their application security and end-to-end behaviour have not been tested.
- The final report PDF, recorded video, prototype change record, final test credentials and submission ZIP remain team deliverables.

Update this record when the starter or its setup changes. Keep actual application acceptance results in TEST-PLAN.md with evidence.
