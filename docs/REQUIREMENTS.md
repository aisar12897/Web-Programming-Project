# Requirements and starter status

This checklist distinguishes the assignment requirements from the starter files. A schema or a helper is not evidence that a user journey works.

## Sources read

1. **Lecturer's brief:** `shared 20 dec 2026 SECV2223 Group Project - Full-Stack Website (1).pdf`, 3 pages. The original title uses a dash before Full-Stack. Course: SECV2223; lecturer: Professor Dr Nor Azman Ismail; project weight: 20%.
2. **Team plan:** `SECV2223 Group 1 - End-to-End Project Plan.docx`, 3 rendered pages. Confirms Group 1 Bertahan, Course Finder, team responsibilities, five tables and a two-programme comparison.
3. **Updated journey map:** `SECV2223 Group 1 - Updated User Journey Map.docx` and the supplied PDF version, 2 PDF pages. Both versions were read and their public/admin steps agree.

The documents refer to an Assignment 2 ZIP, a master journey map and a lecturer recording summary. Those materials were not supplied here. This starter does not claim to reproduce them. Exact dates, real admissions information and additional grading criteria have not been invented.

## Required course work

| Requirement | Source | Starter status / next work |
| --- | --- | --- |
| Keep Assignment 2 case study and user goal | Brief p. 1; plan p. 1 | Course Finder scope recorded. Integrate and review the actual Assignment 2 prototype when supplied. |
| Complete public and admin journeys | Brief p. 1; journey pp. 1-2 | Documented as planned; feature handlers are not implemented. |
| Updated journey map with DB reads/writes | Brief p. 2 | Source map supplied; summary in DESIGN.md. Include the reviewed map in the final report. |
| Sitemap with public/admin and login boundaries | Brief p. 2 | Proposed sitemap in DESIGN.md. Fatin reviews/finishes it; three menu levels come from the team plan, not an added claim about the written brief. |
| At least four related tables including users | Brief p. 2 | Five-table starter schema and table list supplied. |
| At least 20 fictional/sample main-table records | Brief p. 2 | 20 clearly fictional programme fixtures supplied. Team reviews/replaces them. |
| HTML, CSS, JavaScript, PHP and MySQL; no Laravel | Brief p. 2 | Plain starter files; no back-end framework. |
| Responsive layout, client validation and clear feedback | Brief p. 2 | Responsive starter homepage only; form validation and feature feedback pending. |
| Admin CRUD for programmes, requirements and fees | Brief pp. 1-2 | Schema supports these records; Idham implements browser CRUD. |
| Server-side SQL search/filter | Brief p. 2 | Indexes supplied; Aisar implements and tests actual level/field filter queries. |
| One database configuration file | Brief p. 2 | Example configuration and shared PDO helper supplied; each member creates one ignored local configuration. |
| Public/admin roles; reject unauthorised admin access | Brief p. 2 | Role field supplied. Login, sessions and server role checks pending; no admin routes shipped. |
| Server validation and htmlspecialchars output escaping | Brief p. 2 | Escaping helper supplied; input validation must be added to each future form/handler. |
| Compare two or three; shortlist after login | Brief p. 1 | Team chooses two, as recorded in plan/map. Both features pending. |
| Local server: XAMPP or MAMP | Brief p. 3 | XAMPP setup documented; fresh Windows XAMPP acceptance remains a team check. |
| Part C test table | Brief p. 3 submission; team plan pp. 2-3 | Eight assigned test cases supplied as NOT RUN, with fields for actual results and retests. |
| Complete README with admin/public test credentials | Brief p. 3 | Setup and scope documented; credentials remain pending until login/accounts exist. |
| Design-report PDF with Part A, Assignment 2 changes and test table | Brief p. 3 | Markdown working notes supplied; final PDF not produced. Record actual prototype changes when integrating it. |
| Source/assets, README, report and video in one ZIP | Brief p. 3 | Final packaging pending. Proposed team filename: Group1_CourseFinder.zip. |
| Video no longer than 5 minutes | Brief p. 3 | Pending; both journeys must appear. |
| 10-minute live demo plus 5-minute Q&A; everyone speaks | Brief p. 3 | Team timing plan recorded; demonstration pending. |
| Credit sources/assets and disclose AI tool/use/affected files | Brief p. 3 | Initial AI/source record supplied in AI-USAGE.md; team must keep it current. |

## Journey details to preserve

- Browse, compare and read details without login; login is needed to save/revisit shortlists.
- Keep two selections when opening details, returning to comparison, or failing/signing in to save.
- Show active filters and a reset/empty-result recovery action.
- Prevent duplicate shortlist entries and show only the current account's saved records.
- Admin forms validate before writing. Rejected input or a cancelled deletion does not change records.
- Confirm deletion; deleted programmes also disappear from their requirements and saved links.
- Reopen public pages after admin changes to confirm new records, updated fees/requirements and deletions are reflected.
- Applying and application tracking are outside the supplied journey's boundary.

These details come from the team journey map; they are planned acceptance criteria, not completed starter features.

## Optional extensions

The brief lists checked file/image uploads, pagination, sorting and charts as optional innovation work. The team plan also treats generated images as optional. None is required or implemented by this starter. No deadline is stated in the supplied written brief; dates must be confirmed in class.
