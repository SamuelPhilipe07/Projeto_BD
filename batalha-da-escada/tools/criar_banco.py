"""
Cria (ou recria do zero) o banco batalha_escada e roda os 3 scripts SQL.
Não precisa do psql instalado: usa o próprio psycopg2.

Uso (na pasta raiz do projeto):   python tools/criar_banco.py
A senha do postgres pode ser trocada com a variável DB_PASSWORD.
"""
import sys
from pathlib import Path

import psycopg2

RAIZ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(RAIZ / "app"))
from persistencia.conexao import CONFIG  # noqa: E402

# 1) cria o banco se ainda não existir (conectando no banco padrão "postgres")
admin = psycopg2.connect(**{**CONFIG, "dbname": "postgres"})
admin.autocommit = True
with admin.cursor() as cur:
    cur.execute("SELECT 1 FROM pg_database WHERE datname = %s", (CONFIG["dbname"],))
    if not cur.fetchone():
        cur.execute(f'CREATE DATABASE {CONFIG["dbname"]} ENCODING \'UTF8\'')
        print(f"Banco {CONFIG['dbname']} criado.")
admin.close()

# 2) roda os scripts em ordem
con = psycopg2.connect(**CONFIG)
con.autocommit = True
for arquivo in ["01_schema.sql", "02_objetos.sql", "03_dados.sql"]:
    print(f"Executando {arquivo} ...")
    with con.cursor() as cur:
        cur.execute((RAIZ / "sql" / arquivo).read_text(encoding="utf-8"))
con.close()
print("Pronto! Agora rode:  streamlit run app/app.py")
