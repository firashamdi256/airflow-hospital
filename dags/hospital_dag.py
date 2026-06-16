from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime

def extraire_patients():
    print("✅ Extraction des patients depuis MySQL...")

def analyser_rdv():
    print("✅ Analyse des rendez-vous...")

def generer_rapport():
    print("✅ Rapport généré!")

with DAG(
    'hospital_daily_report',
    start_date=datetime(2026, 1, 1),
    schedule_interval='@daily',
    catchup=False,
    tags=['hospital']
) as dag:

    t1 = PythonOperator(
        task_id='extraire_patients',
        python_callable=extraire_patients
    )

    t2 = PythonOperator(
        task_id='analyser_rdv',
        python_callable=analyser_rdv
    )

    t3 = PythonOperator(
        task_id='generer_rapport',
        python_callable=generer_rapport
    )

    t1 >> t2 >> t3
