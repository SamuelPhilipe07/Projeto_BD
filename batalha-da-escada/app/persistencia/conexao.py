"""
Conexão com o PostgreSQL.

Os dados de acesso vêm de variáveis de ambiente (ou dos valores padrão abaixo).
Exemplo para mudar a senha no Windows (PowerShell):   $env:DB_PASSWORD="minhasenha"
"""
import os
from contextlib import contextmanager

import psycopg2
import psycopg2.extras

CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "port": int(os.getenv("DB_PORT", "5432")),
    "dbname": os.getenv("DB_NAME", "batalha_escada"),
    "user": os.getenv("DB_USER", "postgres"),
    "password": os.getenv("DB_PASSWORD", "postgres"),
}


@contextmanager
def obter_cursor():
    """
    Abre conexão, entrega um cursor e no final:
      - COMMIT se deu tudo certo
      - ROLLBACK se aconteceu erro (ex.: um trigger levantou exceção)
    Cada operação da interface é, portanto, uma TRANSAÇÃO.
    """
    conexao = psycopg2.connect(**CONFIG)
    try:
        with conexao.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cursor:
            yield cursor
        conexao.commit()
    except Exception:
        conexao.rollback()
        raise
    finally:
        conexao.close()


def consultar(sql, parametros=None):
    """SELECT -> lista de dicionários."""
    with obter_cursor() as cur:
        cur.execute(sql, parametros)
        return cur.fetchall()


def executar(sql, parametros=None):
    """INSERT / UPDATE / DELETE / CALL. Retorna a linha do RETURNING, se houver."""
    with obter_cursor() as cur:
        cur.execute(sql, parametros)
        return cur.fetchone() if cur.description else None
