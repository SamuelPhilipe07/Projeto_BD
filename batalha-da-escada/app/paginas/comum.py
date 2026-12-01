"""Funções de interface usadas por várias páginas."""
import datetime as dt

import psycopg2
import streamlit as st

from persistencia.repositorio import Repositorio


def mensagem_erro(erro: Exception) -> str:
    """Traduz erros do PostgreSQL para uma mensagem que o usuário leigo entenda."""
    if isinstance(erro, psycopg2.Error):
        codigo = erro.pgcode
        detalhe = erro.diag.message_primary or str(erro)
        if codigo == "23503":
            return ("Operação bloqueada pela integridade referencial: este registro está ligado "
                    f"a outros registros. ({detalhe})")
        if codigo == "23505":
            return f"Já existe um registro com esse valor (restrição UNIQUE). ({detalhe})"
        if codigo == "23514":
            return f"Valor fora das regras da tabela (restrição CHECK). ({detalhe})"
        if codigo == "23502":
            return f"Campo obrigatório não preenchido. ({detalhe})"
        if codigo == "P0001":  # RAISE EXCEPTION de trigger/procedure
            return f"Regra do banco: {detalhe}"
        if isinstance(erro, psycopg2.OperationalError):
            return ("Não consegui conectar ao PostgreSQL. Ele está ligado? "
                    "Confira usuário/senha em app/persistencia/conexao.py.")
        return detalhe
    return str(erro)


def executar_com_feedback(funcao, sucesso: str):
    """Roda uma operação do banco mostrando sucesso ou o erro traduzido."""
    try:
        resultado = funcao()
        st.toast(sucesso, icon="✅")
        return True, resultado
    except Exception as e:  # noqa: BLE001
        st.error(mensagem_erro(e))
        return False, None


@st.cache_data(ttl=5, show_spinner=False)
def opcoes_fk(nome_tabela):
    return {o["id"]: o["nome"] for o in Repositorio(nome_tabela).opcoes()}


def widget_campo(campo, valor_atual, chave):
    """Desenha o componente certo para cada tipo de coluna e devolve o valor digitado."""
    rotulo = campo.rotulo + (" *" if campo.obrigatorio else "")

    if campo.tipo == "fk":
        opcoes = opcoes_fk(campo.fk_tabela)
        ids = list(opcoes.keys())
        if not campo.obrigatorio:
            ids = [None] + ids
        indice = ids.index(valor_atual) if valor_atual in ids else 0
        return st.selectbox(rotulo, ids, index=indice, key=chave,
                            format_func=lambda i: "— nenhum —" if i is None else opcoes[i])

    if campo.opcoes:
        indice = campo.opcoes.index(valor_atual) if valor_atual in campo.opcoes else 0
        return st.selectbox(rotulo, campo.opcoes, index=indice, key=chave)

    if campo.tipo == "inteiro":
        v = st.number_input(rotulo, value=valor_atual, step=1, key=chave)
        return int(v) if v is not None else None

    if campo.tipo == "decimal":
        v = st.number_input(rotulo, value=float(valor_atual) if valor_atual is not None else None,
                            step=0.5, format="%.2f", key=chave)
        return v

    if campo.tipo == "data":
        return st.date_input(rotulo, value=valor_atual, min_value=dt.date(1950, 1, 1),
                             max_value=dt.date(2040, 12, 31), format="DD/MM/YYYY", key=chave)

    if campo.tipo == "booleano":
        return st.checkbox(rotulo, value=bool(valor_atual), key=chave)

    if campo.tipo == "binario":
        if valor_atual:
            mostrar_midia(campo, bytes(valor_atual))
        tipos = ["png", "jpg", "jpeg", "webp"] if campo.midia == "imagem" else ["mp3", "wav", "ogg"]
        arquivo = st.file_uploader(rotulo + (" (enviar novo para substituir)" if valor_atual else ""),
                                   type=tipos, key=chave)
        return arquivo.getvalue() if arquivo else "__manter__"

    texto = st.text_input(rotulo, value=valor_atual or "", key=chave)
    return texto.strip() or None


def mostrar_midia(campo, conteudo: bytes):
    if campo.midia == "imagem":
        st.image(conteudo, width=220, caption=f"{campo.rotulo} salvo no banco ({len(conteudo)/1024:.0f} KB)")
    else:
        st.audio(conteudo)
        st.caption(f"Áudio salvo no banco ({len(conteudo)/1024:.0f} KB)")
