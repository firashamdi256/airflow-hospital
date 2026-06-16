FROM apache/airflow:2.9.0

USER airflow

COPY requirements.txt .
RUN pip install -r requirements.txt

# Initialize database and create admin user
COPY entrypoint.sh /entrypoint.sh

USER root
RUN chmod +x /entrypoint.sh

USER airflow

ENTRYPOINT ["/entrypoint.sh"]
