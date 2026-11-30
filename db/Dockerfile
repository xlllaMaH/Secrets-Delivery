FROM postgres:16

RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql-16-cron \
    && rm -rf /var/lib/apt/lists/*

# Runs only once, when the data volume is empty
COPY init-cron.sql /docker-entrypoint-initdb.d/
