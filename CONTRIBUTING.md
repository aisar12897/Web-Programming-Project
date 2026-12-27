# Working together

`main` holds the shared project baseline. Make feature changes on a branch, push the branch and open a pull request into `main` so another member can review it.

```bash
git switch main
git pull --ff-only origin main
git switch -c feature/your-task
# Make and check your changes.
git add path/to/changed-file
git commit -m "Describe the completed change"
git push -u origin feature/your-task
```

Suggested branch names: `feature/catalogue-filters`, `feature/admin-programmes`, `feature/login-shortlist` and `feature/compare-details`.

Before merging, check the affected public/admin journey, mobile layout, validation, SQL queries and access rules. Add evidence to the test record and update the README if setup or accounts change. Document changes from Assignment 2 and acknowledge any reused assets or AI assistance. Branch protection is not configured by this starter; the review process is a team workflow.

Keep local credentials out of commits. A shared feature must use the agreed schema and the one local DB configuration. Database changes need a reviewed SQL migration and updated design notes; do not overwrite teammates' data by rerunning the seed.
