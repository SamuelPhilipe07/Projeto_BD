"""Página inicial: números gerais + Leaderboard (VIEW vw_leaderboard)."""
from html import escape

import pandas as pd
import streamlit as st

from persistencia import torneio
from persistencia.conexao import consultar
from paginas.estilo import hero, podio

hero("Hip-hop na UnB · toda semana",
     "Batalha da <span>Escada</span>",
     "Chaves, votos dos jurados, beats e o ranking anual dos MCs, tudo registrado.")

r = torneio.resumo()
c = st.columns(5)
c[0].metric("Edições", r["edicoes"], border=True)
c[1].metric("MCs", r["mcs"], border=True)
c[2].metric("Batalhas decididas", r["batalhas"], border=True)
c[3].metric("Votos", r["votos"], border=True)
c[4].metric("Beats", r["beats"], border=True)

st.write("")
esq, dir_ = st.columns([2.2, 1], gap="large")

with esq:
    st.header("Leaderboard")
    anos = torneio.anos_com_ranking()
    if not anos:
        st.info("Nenhuma edição encerrada ainda.")
    else:
        ano = st.segmented_control("Temporada", anos, default=anos[0]) or anos[0]
        dados = torneio.leaderboard(ano)

        # pódio: 3 primeiros em destaque
        cols = st.columns(3)
        for col, linha in zip(cols, dados[:3]):
            with col:
                podio(linha["posicao"], linha["vulgo"], linha["regiao_administrativa"],
                      linha["pontos_totais"], linha["titulos_ganhos"], ouro=linha["posicao"] == 1)

        st.write("")
        df = pd.DataFrame(dados)[["posicao", "vulgo", "regiao_administrativa", "pontos_totais",
                                  "titulos_ganhos", "vitorias_batalhas", "derrotas_batalhas",
                                  "aproveitamento_pct"]]
        df.columns = ["#", "MC", "Região", "Pontos", "Títulos", "Vitórias", "Derrotas", "Aproveitamento"]
        st.dataframe(df, hide_index=True, use_container_width=True, column_config={
            "Pontos": st.column_config.ProgressColumn("Pontos", format="%d", min_value=0,
                                                      max_value=int(df["Pontos"].max())),
            "Aproveitamento": st.column_config.NumberColumn("Aproveitamento", format="%.1f%%"),
        })
        st.caption("Dados da VIEW `vw_leaderboard` (junta `mc` + `ranking_temporada`, calculada na hora).")

with dir_:
    st.header("Últimos campeões")
    itens = "".join(
        f'<div class="be-camp-item"><div class="ed">#{c["numero_edicao"]}</div>'
        f'<div><b>{escape(c["campeao"])}</b><div class="data">{c["data_realizacao"]:%d/%m/%Y}</div></div></div>'
        for c in torneio.ultimos_campeoes())
    st.html(itens or "<p>Nenhum campeão ainda.</p>")

    flyer = consultar("SELECT numero_edicao, cartaz_divulgacao FROM edicao "
                      "WHERE cartaz_divulgacao IS NOT NULL ORDER BY numero_edicao DESC LIMIT 1")
    if flyer:
        st.write("")
        st.header("Cartaz")
        st.image(bytes(flyer[0]["cartaz_divulgacao"]),
                 caption=f"Edição {flyer[0]['numero_edicao']} · imagem guardada no banco (BYTEA)")
