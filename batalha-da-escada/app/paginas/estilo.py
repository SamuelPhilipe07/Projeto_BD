"""
Identidade visual: CSS extra e componentes HTML reaproveitados nas páginas.

As cores principais (fundo, texto, botões) vêm do .streamlit/config.toml,
que tem uma paleta para o tema claro e outra para o escuro. Aqui usamos
cores com transparência (rgba), que ficam boas nos dois temas.
"""
from html import escape

import streamlit as st

ROXO = "#7C3AED"
ROXO_ESCURO = "#2E1065"
AMARELO = "#FACC15"

CSS = f"""
<style>
/* ---------- banner (hero) ---------- */
.be-hero {{
  position: relative; overflow: hidden;
  padding: 2.2rem 2.4rem; border-radius: 1.25rem; margin-bottom: 1.2rem;
  background: linear-gradient(130deg, {ROXO_ESCURO} 0%, #5B21B6 45%, {ROXO} 75%, #A855F7 100%);
  color: #FFFFFF;
}}
.be-hero::after {{   /* degraus da escada no canto */
  content: ""; position: absolute; right: 0; bottom: 0; width: 46%; height: 100%;
  background:
    linear-gradient(to top, rgba(250,204,21,.22) 20%, transparent 20%) 0 0 / 100% 100%,
    repeating-linear-gradient(to left, rgba(255,255,255,.07) 0 18%, transparent 18% 20%);
  clip-path: polygon(100% 0, 100% 100%, 0 100%, 0 80%, 20% 80%, 20% 60%, 40% 60%, 40% 40%, 60% 40%, 60% 20%, 80% 20%, 80% 0);
  opacity: .9;
}}
.be-kicker {{
  display: inline-block; font-size: .72rem; font-weight: 700; letter-spacing: .14em;
  text-transform: uppercase; color: {ROXO_ESCURO}; background: {AMARELO};
  padding: .25rem .7rem; border-radius: 999px;
}}
.be-hero h1 {{
  font-family: "Bebas Neue", sans-serif; font-size: 3.6rem; line-height: 1;
  margin: .7rem 0 .4rem; padding: 0; color: #FFFFFF; letter-spacing: .02em;
}}
.be-hero h1 span {{ color: {AMARELO}; }}
.be-hero p {{ margin: 0; max-width: 34rem; color: rgba(255,255,255,.85); font-size: 1rem; position: relative; z-index: 1; }}

/* ---------- pódio do ranking ---------- */
.be-podio {{
  border-radius: 1rem; padding: 1.1rem 1.2rem; height: 100%;
  border: 1px solid rgba(124,58,237,.35); background: rgba(124,58,237,.08);
}}
.be-podio.ouro {{ border: 2px solid {AMARELO}; background: rgba(250,204,21,.12); }}
.be-podio .pos {{ font-family: "Bebas Neue", sans-serif; font-size: 2.4rem; line-height: 1; color: {ROXO}; }}
.be-podio.ouro .pos {{ color: #CA8A04; }}
.be-podio .nome {{ font-weight: 700; font-size: 1.15rem; margin-top: .2rem; }}
.be-podio .info {{ opacity: .7; font-size: .85rem; }}
.be-podio .pts {{ font-weight: 700; font-size: 1.5rem; margin-top: .5rem; }}
.be-podio .pts small {{ font-weight: 500; font-size: .8rem; opacity: .7; }}

/* ---------- chaveamento ---------- */
.be-fase {{
  display: inline-block; font-size: .72rem; font-weight: 700; letter-spacing: .12em; text-transform: uppercase;
  color: #FFFFFF; background: {ROXO}; padding: .3rem .8rem; border-radius: 999px; margin-bottom: .6rem;
}}
.be-duelo {{
  border-radius: .8rem; overflow: hidden; margin-bottom: .6rem;
  border: 1px solid rgba(124,58,237,.30);
}}
.be-duelo .linha {{
  display: flex; justify-content: space-between; align-items: center;
  padding: .45rem .75rem; background: rgba(124,58,237,.06); font-size: .92rem;
}}
.be-duelo .linha + .linha {{ border-top: 1px solid rgba(124,58,237,.18); }}
.be-duelo .linha b {{
  min-width: 1.6rem; text-align: center; border-radius: .4rem; padding: 0 .35rem;
  background: rgba(124,58,237,.15);
}}
.be-duelo .linha.venc {{ background: rgba(250,204,21,.16); font-weight: 700; box-shadow: inset 3px 0 0 {AMARELO}; }}
.be-duelo .linha.venc b {{ background: {AMARELO}; color: {ROXO_ESCURO}; }}
.be-aguarda {{ opacity: .55; font-size: .85rem; font-style: italic; }}

/* ---------- campeão ---------- */
.be-campeao {{
  border-radius: 1rem; padding: 1rem 1.3rem; margin: .5rem 0 1rem;
  background: linear-gradient(110deg, rgba(250,204,21,.22), rgba(124,58,237,.15));
  border: 1px solid rgba(250,204,21,.6);
}}
.be-campeao .rot {{ font-size: .75rem; font-weight: 700; letter-spacing: .14em; text-transform: uppercase; opacity: .75; }}
.be-campeao .nome {{ font-family: "Bebas Neue", sans-serif; font-size: 2.4rem; line-height: 1.05; }}

/* ---------- lista de campeões ---------- */
.be-camp-item {{
  display: flex; gap: .8rem; align-items: center; padding: .55rem .2rem;
  border-bottom: 1px solid rgba(124,58,237,.15);
}}
.be-camp-item .ed {{
  font-family: "Bebas Neue", sans-serif; font-size: 1.3rem; min-width: 2.8rem; text-align: center;
  color: #FFFFFF; background: {ROXO}; border-radius: .5rem; padding: .1rem .3rem;
}}
.be-camp-item .data {{ opacity: .6; font-size: .8rem; }}

/* ---------- placar da votação ---------- */
.be-placar {{
  display: grid; grid-template-columns: 1fr auto 1fr; align-items: center; gap: 1rem;
  border-radius: 1rem; padding: 1rem 1.4rem; margin: .4rem 0 1rem;
  background: rgba(124,58,237,.08); border: 1px solid rgba(124,58,237,.3);
}}
.be-placar .mc {{ font-weight: 700; font-size: 1.2rem; }}
.be-placar .mc.dir {{ text-align: right; }}
.be-placar .num {{ font-family: "Bebas Neue", sans-serif; font-size: 2.6rem; line-height: 1; }}
.be-placar .num span {{ color: {AMARELO}; padding: 0 .4rem; }}

/* logo da barra lateral um pouco maior */
[data-testid="stSidebarHeader"] img {{ height: 3.2rem; max-width: 100%; }}

@media (max-width: 640px) {{
  .be-hero {{ padding: 1.6rem 1.3rem; }}
  .be-hero h1 {{ font-size: 2.6rem; }}
  .be-hero::after {{ width: 60%; opacity: .45; }}
}}
</style>
"""


def aplicar_estilo():
    st.html(CSS)


def hero(kicker, titulo_html, subtitulo):
    st.html(f'<div class="be-hero"><span class="be-kicker">{escape(kicker)}</span>'
            f'<h1>{titulo_html}</h1><p>{escape(subtitulo)}</p></div>')


def podio(posicao, vulgo, regiao, pontos, titulos, ouro=False):
    st.html(f"""<div class="be-podio {'ouro' if ouro else ''}">
        <div class="pos">{posicao}º</div>
        <div class="nome">{escape(vulgo)}</div>
        <div class="info">{escape(regiao or '')}</div>
        <div class="pts">{pontos} <small>pts · {titulos} título(s)</small></div></div>""")


def duelo(mc1, mc2, r1, r2, vencedor):
    def linha(nome, pts):
        classe = "linha venc" if vencedor == nome else "linha"
        return f'<div class="{classe}"><span>{escape(nome)}</span><b>{pts}</b></div>'
    return f'<div class="be-duelo">{linha(mc1, r1)}{linha(mc2, r2)}</div>'


def campeao(nome):
    st.html(f'<div class="be-campeao"><div class="rot">👑 Campeão da edição</div>'
            f'<div class="nome">{escape(nome)}</div></div>')


def placar(mc1, mc2, p1, p2):
    st.html(f'<div class="be-placar"><div class="mc">{escape(mc1)}</div>'
            f'<div class="num">{p1}<span>×</span>{p2}</div>'
            f'<div class="mc dir">{escape(mc2)}</div></div>')
