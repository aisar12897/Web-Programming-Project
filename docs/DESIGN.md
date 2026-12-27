# Draft system design and shared contract

This working draft follows the supplied Group 1 plan and journey map. Review it together before feature work and take the reviewed Part A items to the lecturer. Route names and column details below are starter implementation choices, not lecturer-prescribed names.

## Public journey

| Stage | Planned behaviour | Database access |
| --- | --- | --- |
| Discover | Landing page leads to Browse programmes. | None. |
| Explore | Filter by level and field on the server; see count, active filters/reset and choose two. | READ programme + faculty. |
| Evaluate | Compare two; open preferred programme; return with the same selection. | READ programme + faculty; READ requirement and programme fee for details. |
| Sign in to save | Authenticate username/password; preserve pending selection including failed login. | READ users; pending selections stay in session, not a database write. |
| Save and revisit | Save both, list this account's shortlist, remove an item, prevent duplicates. | WRITE shortlist; READ shortlist + programme. |

## Admin journey

| Stage | Planned behaviour | Database access |
| --- | --- | --- |
| Sign in | Verify account and admin role on the server. | READ users. |
| Find | List and view name, level, field, requirements and fees before editing. | READ programme + faculty + requirement. |
| Add | Validate all required fields, choose faculty, save programme and requirements. | READ faculty; WRITE programme + requirement. |
| Edit | Show current values; retain submitted values on error; save validated changes. | READ and WRITE programme + requirement. |
| Delete | Show selected programme, confirm or cancel; cancel writes nothing. | READ programme; WRITE deletion with cascading requirements and shortlist links. |

Both admin pages and mutation handlers must enforce authentication and the admin role. Hiding a link is not an access check. Use transactions when one form changes a programme and its requirements, parameterised SQL, server validation, and HTML escaping. Add CSRF protection to state-changing forms as a starter engineering recommendation; it is not listed as a separate criterion in the lecturer's PDF.

## Proposed sitemap with three menu levels

Only `index.php` exists in this starter. All other routes in this table are **planned**, not working links. Level 1 is a navigation group; levels 2-3 describe pages or actions. Feature owners may agree on different paths and then update this contract.

| Level 1 | Level 2 | Level 3 | Proposed route | Access |
| --- | --- | --- | --- | --- |
| Public | Home | - | index.php | Anyone; starter present |
| Public | Catalogue | Browse/filter | programmes/index.php | Anyone |
| Public | Catalogue | Compare two | programmes/compare.php | Anyone |
| Public | Catalogue | Programme details | programmes/show.php?id=... | Anyone |
| Account | Sign in | - | auth/login.php | Signed-out visitors |
| Account | Sign out | - | auth/logout.php | Logged-in user; POST action |
| Account | My Shortlist | View/remove saved items | shortlist/index.php | Logged-in public user |
| Admin | Sign in | - | admin/login.php | Visitor; server verifies admin role |
| Admin | Dashboard | - | admin/index.php | Admin only |
| Admin | Programmes | List/view | admin/programmes/index.php; admin/programmes/show.php?id=... | Admin only |
| Admin | Programmes | Add | admin/programmes/create.php | Admin only |
| Admin | Programmes | Edit details/requirements/fees | admin/programmes/edit.php?id=... | Admin only |
| Admin | Programmes | Confirm/delete | admin/programmes/delete.php?id=... | Admin only; deletion uses POST |

## Database table list

| Table | Purpose | Key columns and relationships |
| --- | --- | --- |
| faculty | Faculty names for programme display and selection. | id primary key; name unique. One faculty has many programme records. |
| programme | Main catalogue entity; level/field filtering and fee values. | id primary key; faculty_id references faculty.id; code unique; name, level, field, description, fee_amount, fee_currency, fee_basis. |
| requirement | One or more labelled requirements per programme. | id primary key; programme_id references programme.id; label, description. |
| users | Accounts for public users and admins. | id primary key; username unique; display_name; password_hash; role is public or admin. |
| shortlist | Saved programme links for each account. | id primary key; user_id references users.id; programme_id references programme.id; unique (user_id, programme_id). |

Deleting a programme cascades to its requirements and shortlist links, matching the admin journey. Deleting a user cascades to that user's shortlist. A faculty referenced by programmes cannot be deleted until those records are handled. These constraints do not replace authentication or input validation.

The fee's amount, currency and basis must appear together when details are implemented. Starter values are fictional totals for testing, not real tuition amounts. Level/field values and all sample names are generated fixtures. No real admissions requirements were inferred.

## Assignment 2 integration record

The actual Assignment 2 prototype was not supplied for this starter. Atikah should bring it into the agreed pages and record each real change and reason below. Do not describe this starter homepage as a reuse of the unavailable prototype.

| Original page/behaviour | Actual change | Reason | Owner | Evidence |
| --- | --- | --- | --- | --- |
| Pending prototype review | Not yet recorded | Not yet recorded | Atikah coordinates | Pending |
