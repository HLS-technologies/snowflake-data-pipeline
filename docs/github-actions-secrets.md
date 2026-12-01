# GitHub Actions secrets for Snowflake

Create repository secrets in GitHub rather than committing credentials into SQL, workflow files, or documentation.

## Add a placeholder secret for the learning exercise

1. Open the repository Settings page.
2. Go to **Secrets and variables → Actions**.
3. Select **New repository secret**.
4. Set **Name** to `SNOWFLAKE_ACCOUNT`.
5. For a non-production exercise only, set **Secret** to `placeholder-account`.
6. Select **Add secret**.

The placeholder proves that the workflow can read a named Actions secret. It is not a valid Snowflake account identifier and will not authenticate to Snowflake.

For a real connection, replace it with the correct account identifier and add the appropriate authentication secrets, such as `SNOWFLAKE_USER` and `SNOWFLAKE_PASSWORD`, or a supported key-pair/OAuth configuration. Never paste real credentials into source files, issues, or chat.

## Verify the secret name

The workflow at `.github/workflows/check-snowflake-secret.yml` reads `secrets.SNOWFLAKE_ACCOUNT` and checks only whether a value is present. It does not print the value and does not connect to Snowflake.

After adding the secret, run it manually from the repository's **Actions** tab by selecting **Check Snowflake Actions Secret** and choosing **Run workflow**.

## Production guidance

- Use real credentials only in GitHub's encrypted secret store.
- Prefer short-lived or key-pair/OAuth authentication where supported by your Snowflake security design.
- Limit who can change repository secrets and workflow files.
- Consider a protected GitHub Actions environment for production deployment secrets and approvals.
