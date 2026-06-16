#!/bin/bash
set -e

export AIRFLOW__CORE__EXECUTOR=SequentialExecutor
export AIRFLOW__DATABASE__SQL_ALCHEMY_CONN=sqlite:////opt/airflow/airflow.db

# Initialize database
airflow db migrate

# Create admin user
airflow users create \
    --username admin \
    --password admin123 \
    --firstname Admin \
    --lastname User \
    --role Admin \
    --email admin@hospital.tn 2>/dev/null || true

# Start webserver
exec airflow webserver --port 8080
