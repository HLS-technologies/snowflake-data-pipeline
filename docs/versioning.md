# Source-control and database versioning

## Recommended branch model

- `main`: approved, deployable SQL.
- `feature/<short-description>`: isolated changes to pipeline objects.
- Pull requests: explain the change, affected objects, validation performed, and any migration or rollback considerations.

## Migration naming

Use ordered, immutable SQL migration files for changes after the initial deployment:

```text
deploy/
  001_initial_pipeline.sql
  002_add_event_category.sql
  003_create_daily_summary.sql
```

Do not rewrite a migration that has already been applied in a shared environment. Add a new migration to change an existing object. Keep the initial `deploy_pipeline.sql` as a reproducible baseline for a fresh environment, or split it into numbered migrations as the project grows.

## Pull-request checklist

- SQL reviewed for syntax and object dependencies.
- Changes tested in a development database.
- Grants and least-privilege access considered.
- Data types, null handling, and duplicate handling reviewed.
- Deployment order and rollback/recovery approach documented.
- No credentials, private keys, tokens, or personal data committed.
- README and changelog updated when behavior or deployment steps change.

## Release points

Tag the commit that represents a validated release (for example, `v1.0.0`). Link release notes to the migration files included in that release.
