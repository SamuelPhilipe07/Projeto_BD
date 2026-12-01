"""
REPOSITÓRIO GENÉRICO (CRUD)

Uma única classe faz Create / Read / Update / Delete para qualquer uma das 12
tabelas, usando a descrição da tabela em mapeamento.py.

Segurança: os nomes de tabela/coluna vêm SÓ do mapeamento (não do usuário),
e todos os VALORES vão como parâmetros (%s) -> o psycopg2 escapa tudo,
evitando SQL Injection.
"""
import psycopg2

from .conexao import consultar, executar
from .mapeamento import TABELAS, Tabela


class Repositorio:
    def __init__(self, nome_tabela: str):
        self.t: Tabela = TABELAS[nome_tabela]

    # ------------------------------------------------------------------ READ
    def listar(self):
        """
        SELECT com LEFT JOIN em cada chave estrangeira para mostrar o NOME
        do registro relacionado (ex.: vulgo do MC) em vez de só o número.
        Colunas binárias não são carregadas na listagem (só se existe arquivo).
        """
        t = self.t
        colunas = [f"a.{t.pk}"]
        joins = []
        for i, c in enumerate(t.campos):
            if c.tipo == "binario":
                colunas.append(f"(a.{c.coluna} IS NOT NULL) AS {c.coluna}")
            elif c.tipo == "fk":
                ref = TABELAS[c.fk_tabela]
                alias = f"j{i}"
                joins.append(f"LEFT JOIN {ref.nome} {alias} ON {alias}.{ref.pk} = a.{c.coluna}")
                colunas.append(f"a.{c.coluna}")
                colunas.append(f"{ref.exibicao.format(a=alias)} AS {c.coluna}__nome")
            else:
                colunas.append(f"a.{c.coluna}")
        ordem = ", ".join(f"a.{p.strip()}" for p in (t.ordem or t.pk).split(","))
        sql = f"SELECT {', '.join(colunas)} FROM {t.nome} a {' '.join(joins)} ORDER BY {ordem}"
        return consultar(sql)

    def buscar(self, id_registro):
        """Um registro completo (inclusive os bytes dos campos binários)."""
        linhas = consultar(f"SELECT * FROM {self.t.nome} WHERE {self.t.pk} = %s", (id_registro,))
        return linhas[0] if linhas else None

    def opcoes(self):
        """Lista (id, nome) para preencher combos de chave estrangeira."""
        t = self.t
        ordem = ", ".join(f"a.{p.strip()}" for p in (t.ordem or t.pk).split(","))
        return consultar(f"SELECT a.{t.pk} AS id, {t.exibicao.format(a='a')} AS nome "
                         f"FROM {t.nome} a ORDER BY {ordem}")

    # ---------------------------------------------------------------- CREATE
    def inserir(self, dados: dict):
        """INSERT ... RETURNING id  (o id é gerado pelo SERIAL do banco)."""
        dados = self._preparar(dados)
        colunas = ", ".join(dados.keys())
        marcadores = ", ".join(["%s"] * len(dados))
        sql = f"INSERT INTO {self.t.nome} ({colunas}) VALUES ({marcadores}) RETURNING {self.t.pk}"
        return executar(sql, list(dados.values()))[self.t.pk]

    # ---------------------------------------------------------------- UPDATE
    def atualizar(self, id_registro, dados: dict):
        dados = self._preparar(dados)
        if not dados:
            return
        sets = ", ".join(f"{col} = %s" for col in dados)
        sql = f"UPDATE {self.t.nome} SET {sets} WHERE {self.t.pk} = %s"
        executar(sql, list(dados.values()) + [id_registro])

    # ---------------------------------------------------------------- DELETE
    def excluir(self, id_registro):
        executar(f"DELETE FROM {self.t.nome} WHERE {self.t.pk} = %s", (id_registro,))

    # ------------------------------------------------------------- auxiliar
    def _preparar(self, dados):
        """Aceita só colunas do mapeamento e converte bytes -> BYTEA."""
        validas = {c.coluna: c for c in self.t.campos}
        saida = {}
        for col, valor in dados.items():
            if col not in validas:
                continue
            if validas[col].tipo == "binario" and valor is not None:
                valor = psycopg2.Binary(valor)
            saida[col] = valor
        return saida
