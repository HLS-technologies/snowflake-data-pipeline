# Snowflake Data Pipeline

A simple Snowflake pipeline starter: JSON files land in an internal stage, load into a raw VARIANT table, flow through a stream, and are merged into an analytics table by a scheduled task.

See `deploy/deploy_pipeline.sql` for deployment, `validation/validate_pipeline.sql` for checks, and `docs/versioning.md` for Git workflow guidance. The task is created suspended; review the SQL, grants, schedule, and warehouse sizing before use, then resume it deliberately.
