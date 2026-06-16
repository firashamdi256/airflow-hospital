#!/bin/bash
airflow db init
airflow users create \
    --username admin \
    --password admin123 \
    --firstname Admin \
    --lastname User \
    --role Admin \
    --email admin@hospital.tn
airflow webserver --port 8080
