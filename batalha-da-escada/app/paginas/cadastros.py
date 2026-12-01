"""CRUD genérico: funciona para as 12 tabelas usando o mapeamento."""
import pandas as pd
import streamlit as st

from persistencia.mapeamento import TABELAS
from persistencia.repositorio import Repositorio
from paginas.comum import executar_com_feedback, opcoes_fk, widget_campo

st.title("Cadastros")
st.caption("Criar, consultar, alterar e excluir registros de qualquer tabela do sistema.")

nome = st.selectbox("Tabela", list(TABELAS.keys()), format_func=lambda n: TABELAS[n].titulo)
tabela = TABELAS[nome]
repo = Repositorio(nome)

aba_listar, aba_novo, aba_editar = st.tabs([":material/table_view: Consultar", ":material/add_circle: Novo", ":material/edit: Alterar / Excluir"])

# ------------------------------------------------------------------ READ
with aba_listar:
    try:
        linhas = repo.listar()
    except Exception as e:  # noqa: BLE001
        from paginas.comum import mensagem_erro
        st.error(mensagem_erro(e))
        st.stop()

    df = pd.DataFrame(linhas)
    if df.empty:
        st.info("Nenhum registro ainda.")
    else:
        renomear = {tabela.pk: "ID"}
        for c in tabela.campos:
            if c.tipo == "fk":
                df = df.drop(columns=[c.coluna])
                renomear[c.coluna + "__nome"] = c.rotulo
            elif c.tipo == "binario":
                df[c.coluna] = df[c.coluna].map({True: "✅ sim", False: "—"})
                renomear[c.coluna] = c.rotulo
            else:
                renomear[c.coluna] = c.rotulo
        df = df.rename(columns=renomear)
        busca = st.text_input("Filtrar", icon=":material/search:", placeholder="digite qualquer parte do texto")
        if busca:
            mask = df.astype(str).apply(lambda col: col.str.contains(busca, case=False, na=False)).any(axis=1)
            df = df[mask]
        st.dataframe(df, hide_index=True, use_container_width=True)
        st.caption(f"{len(df)} registro(s)")

# ---------------------------------------------------------------- CREATE
with aba_novo:
    with st.form(f"novo_{nome}", clear_on_submit=True):
        dados = {}
        for c in tabela.campos:
            dados[c.coluna] = widget_campo(c, None, f"novo_{nome}_{c.coluna}")
        if st.form_submit_button("Salvar", type="primary"):
            dados = {k: (None if v == "__manter__" else v) for k, v in dados.items()}
            ok, novo_id = executar_com_feedback(lambda: repo.inserir(dados), "Registro criado!")
            if ok:
                opcoes_fk.clear()
                st.success(f"Registro criado com ID {novo_id} (gerado automaticamente pelo SERIAL).")

# ------------------------------------------------------ UPDATE / DELETE
with aba_editar:
    opcoes = opcoes_fk(nome)
    if not opcoes:
        st.info("Nenhum registro para alterar.")
        st.stop()
    id_sel = st.selectbox("Registro", list(opcoes.keys()),
                          format_func=lambda i: f"#{i} — {opcoes[i]}", key=f"sel_{nome}")
    registro = repo.buscar(id_sel)
    if registro is None:
        st.warning("Registro não encontrado (pode ter sido excluído).")
        st.stop()

    with st.form(f"editar_{nome}_{id_sel}"):
        dados = {}
        for c in tabela.campos:
            dados[c.coluna] = widget_campo(c, registro[c.coluna], f"ed_{nome}_{id_sel}_{c.coluna}")
        remover = [c.coluna for c in tabela.campos if c.tipo == "binario" and registro[c.coluna]]
        remover_sel = st.multiselect("Remover arquivo(s) salvo(s)", remover,
                                     format_func=lambda col: tabela.campo(col).rotulo) if remover else []
        if st.form_submit_button("Salvar alterações", type="primary"):
            dados = {k: v for k, v in dados.items() if v != "__manter__"}
            for col in remover_sel:
                dados[col] = None
            ok, _ = executar_com_feedback(lambda: repo.atualizar(id_sel, dados), "Alterações salvas!")
            if ok:
                opcoes_fk.clear()
                st.rerun()

    st.divider()
    with st.expander("Excluir este registro", icon=":material/delete:"):
        st.write(f"Excluir **#{id_sel} — {opcoes[id_sel]}**?")
        st.caption("Se houver registros ligados a este (chave estrangeira), o banco vai bloquear a exclusão.")
        if st.button("Confirmar exclusão", type="secondary", key=f"del_{nome}_{id_sel}"):
            ok, _ = executar_com_feedback(lambda: repo.excluir(id_sel), "Registro excluído.")
            if ok:
                opcoes_fk.clear()
                st.rerun()
