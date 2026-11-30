CREATE EXTENSION IF NOT EXISTS pg_cron;

-- cleanup_expired() is created later by Alembic migrations.
-- The job only stores the SQL text and runs it on schedule.
SELECT cron.schedule(
    'cleanup-expired',
    '0 * * * *',
    'SELECT * FROM cleanup_expired()'
);

-- pg_cron keeps a log of every run, trim it daily
SELECT cron.schedule(
    'purge-cron-history',
    '30 3 * * *',
    $$DELETE FROM cron.job_run_details WHERE end_time < now() - interval '7 days'$$
);
