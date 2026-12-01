"""
Operações do torneio que usam os objetos do banco:
  - VIEW      vw_leaderboard, vw_confrontos
  - PROCEDURE sp_gerar_chaveamento, sp_fechar_edicao
  - TRIGGERS  disparam sozinhos quando registramos round e voto
"""
from .conexao import consultar, executar, obter_cursor

ORDEM_FASE = "array_position(ARRAY['OITAVAS','QUARTAS','SEMIFINAL','FINAL'], fase::text)"


# ------------------------------------------------------------------ VIEWS
def anos_com_ranking():
    return [r["ano"] for r in consultar("SELECT DISTINCT ano FROM ranking_temporada ORDER BY ano DESC")]


def leaderboard(ano):
    return consultar("SELECT * FROM vw_leaderboard WHERE ano = %s ORDER BY posicao, vulgo", (ano,))


def confrontos_da_edicao(id_edicao):
    return consultar(f"SELECT * FROM vw_confrontos WHERE id_edicao = %s ORDER BY {ORDEM_FASE}, ordem_chave",
                     (id_edicao,))


# ------------------------------------------------------------- PROCEDURES
def gerar_chaveamento(id_edicao):
    executar("CALL sp_gerar_chaveamento(%s)", (id_edicao,))


def fechar_edicao(id_edicao):
    executar("CALL sp_fechar_edicao(%s)", (id_edicao,))


# ----------------------------------------------------- batalha ao vivo
def edicoes():
    return consultar("SELECT id_edicao, numero_edicao, data_realizacao, local_evento "
                     "FROM edicao ORDER BY numero_edicao DESC")


def detalhes_confronto(id_confronto):
    return consultar("""
        SELECT c.*, m1.vulgo AS mc_1_nome, m2.vulgo AS mc_2_nome, mv.vulgo AS vencedor_nome
          FROM chave_confronto c
          JOIN mc m1 ON m1.id_mc = c.id_mc_1
          JOIN mc m2 ON m2.id_mc = c.id_mc_2
          LEFT JOIN mc mv ON mv.id_mc = c.id_vencedor
         WHERE c.id_confronto = %s""", (id_confronto,))[0]


def rounds_do_confronto(id_confronto):
    """Rounds com beat, DJ e votos (consulta em 5 tabelas relacionadas)."""
    rounds = consultar("""
        SELECT r.id_round, r.numero_round, b.titulo AS beat, b.bpm, d.nome_artistico AS dj,
               m.vulgo AS vencedor
          FROM round r
          JOIN beat b ON b.id_beat = r.id_beat
          JOIN dj d   ON d.id_dj = b.id_dj
          LEFT JOIN mc m ON m.id_mc = r.vencedor_round
         WHERE r.id_confronto = %s
         ORDER BY r.numero_round""", (id_confronto,))
    for r in rounds:
        r["votos"] = consultar("""
            SELECT j.vulgo AS jurado, m.vulgo AS votou_em,
                   v.nota_flow, v.nota_conteudo, v.nota_presenca
              FROM voto_jurado v
              JOIN jurado j ON j.id_jurado = v.id_jurado
              JOIN mc m     ON m.id_mc = v.id_mc_votado
             WHERE v.id_round = %s ORDER BY v.id_voto""", (r["id_round"],))
    return rounds


def novo_round(id_confronto, id_beat):
    """Cria o próximo round (1, 2 ou 3). O trigger trg_valida_round impede round extra."""
    return executar("""
        INSERT INTO round (id_confronto, numero_round, id_beat)
        VALUES (%s, (SELECT COALESCE(MAX(numero_round), 0) + 1 FROM round WHERE id_confronto = %s), %s)
        RETURNING id_round""", (id_confronto, id_confronto, id_beat))["id_round"]


def registrar_voto(id_round, id_jurado, id_mc, flow, conteudo, presenca):
    """
    INSERT em voto_jurado. Depois disso o BANCO faz o resto, em cascata:
      trg_valida_voto -> trg_voto_define_round -> trg_round_define_confronto -> trg_avanca_chave
    Tudo dentro da mesma transação: se algo falhar, nada é gravado.
    """
    executar("""INSERT INTO voto_jurado
                (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca)
                VALUES (%s, %s, %s, %s, %s, %s)""",
             (id_round, id_jurado, id_mc, flow, conteudo, presenca))


def inscrever_mcs(id_edicao, ids_mc, check_in=True):
    """Inscreve vários MCs em uma edição de uma vez (uma única transação)."""
    with obter_cursor() as cur:
        for id_mc in ids_mc:
            cur.execute("""INSERT INTO inscricao (id_edicao, id_mc, status_check_in)
                           VALUES (%s, %s, %s)
                           ON CONFLICT (id_edicao, id_mc) DO UPDATE SET status_check_in = EXCLUDED.status_check_in""",
                        (id_edicao, id_mc, check_in))


def inscritos(id_edicao):
    return consultar("""
        SELECT i.id_inscricao, m.vulgo, m.regiao_administrativa, i.status_check_in, i.colocacao_final
          FROM inscricao i JOIN mc m ON m.id_mc = i.id_mc
         WHERE i.id_edicao = %s
         ORDER BY i.colocacao_final NULLS LAST, m.vulgo""", (id_edicao,))


def resumo():
    return consultar("""
        SELECT (SELECT COUNT(*) FROM edicao)      AS edicoes,
               (SELECT COUNT(*) FROM mc)          AS mcs,
               (SELECT COUNT(*) FROM chave_confronto WHERE id_vencedor IS NOT NULL) AS batalhas,
               (SELECT COUNT(*) FROM voto_jurado) AS votos,
               (SELECT COUNT(*) FROM beat)        AS beats""")[0]


def ultimos_campeoes(limite=5):
    return consultar("""
        SELECT e.numero_edicao, e.data_realizacao, m.vulgo AS campeao, m.id_mc
          FROM chave_confronto c
          JOIN edicao e ON e.id_edicao = c.id_edicao
          JOIN mc m ON m.id_mc = c.id_vencedor
         WHERE c.fase = 'FINAL'
         ORDER BY e.numero_edicao DESC LIMIT %s""", (limite,))
