import os

import psycopg
from dotenv import load_dotenv

# Le o arquivo .env
load_dotenv()


def conectar():
    # Abre a conexao usando os dados do .env
    return psycopg.connect(
        host=os.environ["DB_HOST"],
        port=os.environ["DB_PORT"],
        dbname=os.environ["DB_NAME"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
    )