"""Batalha ao vivo: inscrições, chaveamento, rounds e votos (usa triggers e procedures)."""
import pandas as pd
import streamlit as st

from persistencia import torneio
from paginas.comum import executar_com_feedback, opcoes_fk
from paginas.estilo import campeao, duelo, placar

FASES = ["OITAVAS", "QUARTAS", "SEMIFINAL", "FINAL"]
NOME_FASE = {"OITAVAS": "Oitavas", "QUARTAS": "Quartas", "SEMIFINAL": "Semifinal", "FINAL": "Final"}

st.title("Batalha ao vivo")
st.caption("Inscrições, sorteio da chave e votação dos jurados, round a round.")

edicoes = torneio.edicoes()
if not edicoes:
    st.info("Cadastre uma edição primeiro (menu Cadastros).")
    st.stop()

id_edicao = st.selectbox(
    "Edição", [e["id_edicao"] for e in edicoes],
    format_func=lambda i: next(f"Edição {e['numero_edicao']} — {e['data_realizacao']:%d/%m/%Y} — {e['local_evento']}"
                               for e in edicoes if e["id_edicao"] == i))

# mensagem guardada antes do st.rerun() (mostra o que os triggers fizeram)
if "aviso" in st.session_state:
    st.success(st.session_state.pop("aviso"))

confrontos = torneio.confrontos_da_edicao(id_edicao)
ABAS = [":material/account_tree: Chaveamento", ":material/how_to_vote: Votação dos jurados",
        ":material/assignment_ind: Inscrições e check-in"]
aba = st.segmented_control("Visão", ABAS, default=ABAS[0], key="aba_batalha", label_visibility="collapsed") or ABAS[0]

# ===================================================================== CHAVE
if aba == ABAS[0]:
    if not confrontos:
        st.info("Esta edição ainda não tem chaveamento.")
        st.caption("O sorteio usa a procedure **sp_gerar_chaveamento**: pega os MCs com check-in "
                   "(2, 4, 8 ou 16) e sorteia os confrontos da primeira fase.")
        if st.button("Sortear chaveamento", icon=":material/casino:", type="primary"):
            ok, _ = executar_com_feedback(lambda: torneio.gerar_chaveamento(id_edicao), "Chaveamento sorteado!")
            if ok:
                st.rerun()
    else:
        fases_presentes = [f for f in FASES if any(c["fase"] == f for c in confrontos)]
        primeira = FASES.index(fases_presentes[0])
        colunas = st.columns(len(FASES) - primeira)
        for col, fase in zip(colunas, FASES[primeira:]):
            with col:
                lista = [c for c in confrontos if c["fase"] == fase]
                html = f'<span class="be-fase">{NOME_FASE[fase]}</span>'
                html += "".join(duelo(c["mc_1"], c["mc_2"], c["rounds_mc_1"], c["rounds_mc_2"], c["vencedor"])
                                for c in lista) or '<div class="be-aguarda">aguardando vencedores…</div>'
                st.html(html)

        final = next((c for c in confrontos if c["fase"] == "FINAL" and c["vencedor"]), None)
        st.divider()
        if final:
            campeao(final["vencedor"])
            st.caption("Ao encerrar, a procedure **sp_fechar_edicao** distribui os pontos no ranking anual "
                       "(10 campeão · 7 vice · 5 semi · 3 quartas · 1 oitavas). Pode rodar de novo sem duplicar pontos.")
            if st.button("Encerrar edição e atualizar ranking", icon=":material/flag:", type="primary"):
                ok, _ = executar_com_feedback(lambda: torneio.fechar_edicao(id_edicao), "Ranking atualizado!")
                if ok:
                    st.session_state["aviso"] = "Pontos distribuídos! Veja o Top 10 na página inicial."
                    st.rerun()
        else:
            st.caption("Quando a final tiver vencedor, aparece aqui o botão para encerrar a edição.")

# ===================================================================== VOTO
if aba == ABAS[1]:
    pendentes = [c for c in confrontos if c["vencedor"] is None]
    if not pendentes:
        st.info("Nenhum confronto pendente nesta edição." if confrontos else "Sorteie o chaveamento primeiro.")
    else:
        id_conf = st.selectbox(
            "Confronto em disputa", [c["id_confronto"] for c in pendentes],
            format_func=lambda i: next(f"{NOME_FASE[c['fase']]} #{c['ordem_chave']}: {c['mc_1']} x {c['mc_2']}"
                                       for c in pendentes if c["id_confronto"] == i))
        conf = torneio.detalhes_confronto(id_conf)
        rounds = torneio.rounds_do_confronto(id_conf)

        placar1 = sum(1 for r in rounds if r["vencedor"] == conf["mc_1_nome"])
        placar2 = sum(1 for r in rounds if r["vencedor"] == conf["mc_2_nome"])
        placar(conf["mc_1_nome"], conf["mc_2_nome"], placar1, placar2)

        for r in rounds:
            titulo = f"Round {r['numero_round']} — beat “{r['beat']}” ({r['bpm']} BPM, {r['dj']})"
            titulo += f" — vencedor: {r['vencedor']}" if r["vencedor"] else " — em votação"
            with st.expander(titulo, expanded=r["vencedor"] is None):
                if r["votos"]:
                    st.dataframe(pd.DataFrame(r["votos"]).rename(columns={
                        "jurado": "Jurado", "votou_em": "Votou em", "nota_flow": "Flow",
                        "nota_conteudo": "Conteúdo", "nota_presenca": "Presença"}),
                        hide_index=True, use_container_width=True)
                else:
                    st.caption("Sem votos ainda.")

        round_aberto = next((r for r in rounds if r["vencedor"] is None), None)

        if round_aberto is None:
            st.subheader(f"Iniciar round {len(rounds) + 1}")
            beats = opcoes_fk("beat")
            with st.form("novo_round"):
                id_beat = st.selectbox("Beat que o DJ vai soltar", list(beats.keys()), format_func=beats.get)
                if st.form_submit_button("Começar round", type="primary"):
                    ok, _ = executar_com_feedback(lambda: torneio.novo_round(id_conf, id_beat), "Round criado!")
                    if ok:
                        st.rerun()
        else:
            st.subheader(f"Registrar voto · round {round_aberto['numero_round']}")
            st.caption("3 jurados por round. Quando um MC chega a 2 votos, o **trigger** define o vencedor do round; "
                       "com 2 rounds vencidos ele vence o confronto e o trigger o coloca na próxima fase.")
            jurados = opcoes_fk("jurado")
            ja_votaram = {v["jurado"] for v in round_aberto["votos"]}
            disponiveis = [j for j, n in jurados.items() if n not in ja_votaram]
            with st.form("voto"):
                id_jur = st.selectbox("Jurado", disponiveis, format_func=jurados.get)
                id_mc = st.radio("Voto em", [conf["id_mc_1"], conf["id_mc_2"]], horizontal=True,
                                 format_func=lambda m: conf["mc_1_nome"] if m == conf["id_mc_1"] else conf["mc_2_nome"])
                c1, c2, c3 = st.columns(3)
                flow = c1.slider("Flow", 0.0, 10.0, 8.0, 0.5)
                conteudo = c2.slider("Conteúdo", 0.0, 10.0, 8.0, 0.5)
                presenca = c3.slider("Presença de palco", 0.0, 10.0, 8.0, 0.5)
                if st.form_submit_button("Registrar voto", type="primary"):
                    ok, _ = executar_com_feedback(
                        lambda: torneio.registrar_voto(round_aberto["id_round"], id_jur, id_mc, flow, conteudo, presenca),
                        "Voto registrado!")
                    if ok:
                        # mostra o efeito dos triggers
                        depois = torneio.rounds_do_confronto(id_conf)
                        r_depois = next(r for r in depois if r["id_round"] == round_aberto["id_round"])
                        conf_depois = torneio.detalhes_confronto(id_conf)
                        if conf_depois["vencedor_nome"]:
                            st.session_state["aviso"] = (
                                f"⚡ Trigger: {r_depois['vencedor']} venceu o round e fechou o confronto em 2 rounds! "
                                f"{conf_depois['vencedor_nome']} avança na chave.")
                        elif r_depois["vencedor"]:
                            st.session_state["aviso"] = f"⚡ Trigger: {r_depois['vencedor']} venceu o round {r_depois['numero_round']}."
                        st.rerun()

# ============================================================== INSCRIÇÕES
if aba == ABAS[2]:
    st.caption("Inscrever MCs grava na tabela **inscricao**, que liga **edicao** e **mc** (relacionamento N:N).")
    lista = torneio.inscritos(id_edicao)
    mcs = opcoes_fk("mc")
    inscritos_nomes = {i["vulgo"] for i in lista}
    with st.form("inscrever"):
        novos = st.multiselect("MCs para inscrever", [m for m, n in mcs.items() if n not in inscritos_nomes],
                               format_func=mcs.get)
        check = st.checkbox("Já fazer o check-in", value=True)
        if st.form_submit_button("Inscrever", type="primary") and novos:
            ok, _ = executar_com_feedback(lambda: torneio.inscrever_mcs(id_edicao, novos, check),
                                          f"{len(novos)} MC(s) inscrito(s)!")
            if ok:
                st.rerun()
    if lista:
        df = pd.DataFrame(lista).drop(columns=["id_inscricao"]).rename(columns={
            "vulgo": "MC", "regiao_administrativa": "Região", "status_check_in": "Check-in",
            "colocacao_final": "Colocação final"})
        st.dataframe(df, hide_index=True, use_container_width=True)
        st.caption(f"{len(lista)} inscritos · {sum(i['status_check_in'] for i in lista)} com check-in")
