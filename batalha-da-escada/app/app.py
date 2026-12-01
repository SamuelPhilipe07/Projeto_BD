"""
Ponto de entrada da interface gráfica.
Rodar com:   streamlit run app/app.py
"""
from pathlib import Path

import streamlit as st

from paginas.estilo import aplicar_estilo

PASTA = Path(__file__).parent

st.set_page_config(page_title="Batalha da Escada", page_icon=str(PASTA / "imagens" / "icone.svg"),
                   layout="wide")
st.logo(str(PASTA / "imagens" / "logo.svg"), icon_image=str(PASTA / "imagens" / "icone.svg"), size="large")
aplicar_estilo()

paginas = st.navigation([
    st.Page("paginas/inicio.py", title="Início / Ranking", icon=":material/leaderboard:", default=True),
    st.Page("paginas/batalha.py", title="Batalha ao vivo", icon=":material/mic:"),
    st.Page("paginas/cadastros.py", title="Cadastros", icon=":material/database:"),
])

with st.sidebar:
    st.caption("🌓 Tema claro/escuro: menu **⋮** → **Settings**")
    st.caption("Projeto de Banco de Dados — UnB 2026/2")

try:
    paginas.run()
except Exception as erro:  # noqa: BLE001
    from paginas.comum import mensagem_erro
    st.error(mensagem_erro(erro))
