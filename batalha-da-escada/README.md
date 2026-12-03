# 🎤 Batalha da Escada — Gestão de Torneios de Freestyle

Projeto final da disciplina de **Banco de Dados (UnB — 2026/2)**.

A Batalha da Escada movimenta a cultura hip-hop na universidade toda semana, mas as chaves (oitavas, quartas, semi, final), a pontuação dos MCs no ranking anual e o catálogo de beats dos DJs eram controlados à mão. Este sistema registra tudo isso num banco relacional e oferece uma interface gráfica para quem organiza o evento.

| Item | Tecnologia |
|---|---|
| SGBD | PostgreSQL 14+ |
| Linguagem | Python 3.10+ |
| Interface gráfica | Streamlit (abre no navegador) |
| Driver do banco | psycopg2 |

---

## ▶️ Como rodar (Windows, Linux ou Mac)

**Pré-requisitos:** [PostgreSQL](https://www.postgresql.org/download/) instalado (anote a senha do usuário `postgres`) e [Python 3.10+](https://www.python.org/downloads/).

```bash
# 1. baixar o projeto
git clone git clone https://github.com/SamuelPhilipe07/Projeto_BD.git
cd batalha-da-escada

# 2. instalar as bibliotecas
pip install -r requirements.txt

3. informar a senha do postgres 
#    Windows PowerShell:  $env:DB_PASSWORD="postgres"
#    Linux/Mac:           export DB_PASSWORD=postgres

# 4. criar o banco + tabelas + triggers/procedures/views + dados de exemplo
python tools/criar_banco.py

# 5. abrir a interface
streamlit run app/app.py
```

O navegador abre em `http://localhost:8501`.

> Também dá para criar o banco pelo **pgAdmin**: crie o banco `batalha_escada` e rode, em ordem, `sql/01_schema.sql`, `sql/02_objetos.sql` e `sql/03_dados.sql` no Query Tool.

Outras variáveis opcionais: `DB_HOST` (padrão `localhost`), `DB_PORT` (`5432`), `DB_NAME` (`batalha_escada`), `DB_USER` (`postgres`).

---

## 📁 Estrutura

```
batalha-da-escada/
├── sql/
│   ├── 01_schema.sql      12 tabelas (PK SERIAL, FKs, UNIQUE, CHECK)
│   ├── 02_objetos.sql     6 triggers, 2 procedures, 2 views
│   └── 03_dados.sql       dados de exemplo (gerado por tools/gerar_dados.py)
├── app/
│   ├── app.py             ponto de entrada da interface
│   ├── paginas/           TELAS (camada de apresentação)
│   │   ├── inicio.py        ranking Top 10 (view)
│   │   ├── batalha.py       inscrição, sorteio, rounds e votos ao vivo
│   │   ├── cadastros.py     CRUD genérico das 12 tabelas
│   │   └── comum.py         formulários e tradução das mensagens de erro
│   └── persistencia/      CAMADA DE PERSISTÊNCIA
│       ├── conexao.py       conexão + transação (commit/rollback)
│       ├── mapeamento.py    descrição de cada tabela (objeto ↔ tabela)
│       ├── repositorio.py   CRUD genérico (INSERT/SELECT/UPDATE/DELETE)
│       └── torneio.py       chamadas às views, procedures e operações da batalha
├── tools/
│   ├── criar_banco.py     instala o banco
│   └── gerar_dados.py     gera o 03_dados.sql
├── amostras/              arquivos para demonstrar o upload binário (flyer, foto, mp3)
└── docs/                  diagramas e guia da apresentação
```

---

## 🗄️ Modelo de dados (12 entidades)

`edicao`, `mc`, `inscricao`, `ranking_temporada`, `patrocinador`, `premiacao`, `dj`, `beat`, `chave_confronto`, `round`, `jurado`, `voto_jurado`.

Mudanças em relação ao script da Parte 1 (marcadas com `-- [NOVO]` no SQL):

| Mudança | Motivo |
|---|---|
| `beat.arquivo_audio BYTEA` | guardar o .mp3 do beat (dado binário prometido no pitch) |
| `CHECK (fase IN ('OITAVAS','QUARTAS','SEMIFINAL','FINAL'))` | só fases válidas |
| `CHECK (id_vencedor IN (id_mc_1, id_mc_2))` | o vencedor tem que ser um dos dois MCs |
| `UNIQUE (id_edicao, fase, ordem_chave)` | não existem duas "oitavas #3" na mesma edição |
| `UNIQUE (id_confronto, numero_round)` e `numero_round BETWEEN 1 AND 3` | melhor de 3, sem round repetido |

## ⚙️ Objetos do banco

| Tipo | Nome | O que faz |
|---|---|---|
| Trigger | `trg_valida_voto` | bloqueia voto em MC que não está no confronto |
| Trigger | `trg_voto_define_round` | quando um MC chega a 2 votos de 3 jurados, vira o vencedor do round |
| Trigger | `trg_valida_round` | impede criar round num confronto já decidido |
| Trigger | `trg_round_define_confronto` | quem vence 2 rounds vence o confronto (melhor de 3) |
| Trigger | `trg_avanca_chave` | grava a colocação do perdedor e cria o confronto da próxima fase com os vencedores |
| Trigger | `trg_valida_confronto` | só MC inscrito e com check-in entra na chave |
| Procedure | `sp_fechar_edicao(id)` | ao final da edição distribui os pontos no ranking anual (10/7/5/3/1) |
| Procedure | `sp_gerar_chaveamento(id)` | sorteia a 1ª fase com os MCs que fizeram check-in |
| View | `vw_leaderboard` | Top 10 de cada temporada (MC + ranking) |
| View | `vw_confrontos` | confrontos com nomes e placar de rounds |

**Dado binário:** `edicao.cartaz_divulgacao` (flyer), `mc.foto_perfil` e `beat.arquivo_audio` (mp3), todos `BYTEA`, com upload e exibição na tela de Cadastros.

**Chave automática:** todas as PKs usam `SERIAL` (sequência do PostgreSQL).

## 🧭 Diagrama: interface → persistência → banco

![arquitetura](docs/arquitetura.png)

Mapeamento da tabela `mc`:

![mapeamento](docs/mapeamento_mc.png)

---

## 🤖 Uso de IA


 O uso de ferramentas de Inteligência Artificial Generativa foi usado ao longo do todo o desenvolvimento do projeto, com as finalidades de: Revisão de código, formatação de código, validação das etapas de planejamento do projeto, Debugging do código, assim como a geração de partes do código relacionadas à interface de usuário e população inicial do banco de dados para a testagem de todos os edgecases.
Todo o código foi lido, testado e ajustado pelos integrantes do grupo.

