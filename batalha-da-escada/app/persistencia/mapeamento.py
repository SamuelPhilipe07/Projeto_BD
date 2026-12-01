"""
CAMADA DE MAPEAMENTO (objeto <-> tabela)

Cada tabela do banco é descrita por um objeto `Tabela`, e cada coluna por um
objeto `Campo`. O repositório (repositorio.py) lê essas descrições e monta o
SQL sozinho; a interface (paginas/) lê as mesmas descrições para montar os
formulários.

Tipos de campo usados:
    texto | inteiro | decimal | data | booleano | binario (BYTEA) | fk
"""
from dataclasses import dataclass, field


@dataclass
class Campo:
    coluna: str                 # nome da coluna no banco
    rotulo: str                 # nome que aparece na tela
    tipo: str = "texto"
    obrigatorio: bool = False
    fk_tabela: str | None = None   # se tipo == "fk": tabela referenciada
    opcoes: list | None = None     # valores fixos (ex.: fases)
    midia: str | None = None       # se binario: "imagem" ou "audio"


@dataclass
class Tabela:
    nome: str                   # nome da tabela no banco
    titulo: str                 # nome na tela
    pk: str                     # chave primária (SERIAL)
    exibicao: str               # SQL que gera o "nome amigável" do registro (para combos)
    campos: list[Campo] = field(default_factory=list)
    ordem: str | None = None    # ORDER BY padrão

    def campo(self, coluna):
        return next(c for c in self.campos if c.coluna == coluna)


FASES = ["OITAVAS", "QUARTAS", "SEMIFINAL", "FINAL"]

TABELAS: dict[str, Tabela] = {t.nome: t for t in [
    Tabela("edicao", "Edições", "id_edicao",
           "'Edição ' || {a}.numero_edicao || ' (' || to_char({a}.data_realizacao, 'DD/MM/YYYY') || ')'",
           [Campo("numero_edicao", "Número da edição", "inteiro", True),
            Campo("data_realizacao", "Data", "data", True),
            Campo("local_evento", "Local", "texto", True),
            Campo("publico_estimado", "Público estimado", "inteiro"),
            Campo("cartaz_divulgacao", "Cartaz (flyer)", "binario", midia="imagem")],
           ordem="numero_edicao DESC"),

    Tabela("mc", "MCs", "id_mc", "{a}.vulgo",
           [Campo("vulgo", "Vulgo", "texto", True),
            Campo("nome_civil", "Nome civil", "texto", True),
            Campo("data_nascimento", "Data de nascimento", "data"),
            Campo("regiao_administrativa", "Região administrativa"),
            Campo("instagram", "Instagram"),
            Campo("foto_perfil", "Foto de perfil", "binario", midia="imagem")],
           ordem="vulgo"),

    Tabela("inscricao", "Inscrições", "id_inscricao",
           "'Inscrição ' || {a}.id_inscricao",
           [Campo("id_edicao", "Edição", "fk", True, fk_tabela="edicao"),
            Campo("id_mc", "MC", "fk", True, fk_tabela="mc"),
            Campo("status_check_in", "Check-in feito?", "booleano"),
            Campo("colocacao_final", "Colocação final", "inteiro")],
           ordem="id_edicao DESC, colocacao_final NULLS LAST"),

    Tabela("ranking_temporada", "Ranking por temporada", "id_ranking",
           "'Ranking ' || {a}.ano",
           [Campo("id_mc", "MC", "fk", True, fk_tabela="mc"),
            Campo("ano", "Ano", "inteiro", True),
            Campo("pontos_totais", "Pontos", "inteiro"),
            Campo("titulos_ganhos", "Títulos", "inteiro"),
            Campo("vitorias_batalhas", "Vitórias", "inteiro"),
            Campo("derrotas_batalhas", "Derrotas", "inteiro")],
           ordem="ano DESC, pontos_totais DESC"),

    Tabela("patrocinador", "Patrocinadores", "id_patrocinador", "{a}.nome_marca",
           [Campo("nome_marca", "Marca", "texto", True),
            Campo("segmento", "Segmento"),
            Campo("contato", "Contato")],
           ordem="nome_marca"),

    Tabela("premiacao", "Premiações", "id_premiacao", "{a}.descricao_premio",
           [Campo("id_edicao", "Edição", "fk", True, fk_tabela="edicao"),
            Campo("id_patrocinador", "Patrocinador", "fk", fk_tabela="patrocinador"),
            Campo("id_mc_ganhador", "MC ganhador", "fk", fk_tabela="mc"),
            Campo("descricao_premio", "Descrição do prêmio", "texto", True),
            Campo("valor_estimado", "Valor estimado (R$)", "decimal")],
           ordem="id_edicao DESC"),

    Tabela("dj", "DJs", "id_dj", "{a}.nome_artistico",
           [Campo("nome_artistico", "Nome artístico", "texto", True),
            Campo("contato", "Contato"),
            Campo("estilo_principal", "Estilo principal")],
           ordem="nome_artistico"),

    Tabela("beat", "Beats", "id_beat", "{a}.titulo || ' (' || {a}.bpm || ' BPM)'",
           [Campo("id_dj", "DJ / produtor", "fk", True, fk_tabela="dj"),
            Campo("titulo", "Título", "texto", True),
            Campo("bpm", "BPM", "inteiro"),
            Campo("subgenero", "Subgênero"),
            Campo("arquivo_audio", "Arquivo .mp3", "binario", midia="audio")],
           ordem="titulo"),

    Tabela("chave_confronto", "Confrontos (chaves)", "id_confronto",
           "{a}.fase || ' #' || {a}.ordem_chave",
           [Campo("id_edicao", "Edição", "fk", True, fk_tabela="edicao"),
            Campo("fase", "Fase", "texto", True, opcoes=FASES),
            Campo("ordem_chave", "Ordem na chave", "inteiro", True),
            Campo("id_mc_1", "MC 1", "fk", True, fk_tabela="mc"),
            Campo("id_mc_2", "MC 2", "fk", True, fk_tabela="mc"),
            Campo("id_vencedor", "Vencedor", "fk", fk_tabela="mc")],
           ordem="id_edicao DESC, id_confronto"),

    Tabela("round", "Rounds", "id_round",
           "'Round ' || {a}.numero_round || ' do confronto ' || {a}.id_confronto",
           [Campo("id_confronto", "Confronto", "fk", True, fk_tabela="chave_confronto"),
            Campo("numero_round", "Nº do round", "inteiro", True),
            Campo("id_beat", "Beat", "fk", True, fk_tabela="beat"),
            Campo("vencedor_round", "Vencedor do round", "fk", fk_tabela="mc")],
           ordem="id_round DESC"),

    Tabela("jurado", "Jurados", "id_jurado", "{a}.vulgo",
           [Campo("nome", "Nome", "texto", True),
            Campo("vulgo", "Vulgo", "texto", True),
            Campo("experiencia_anos", "Anos de experiência", "inteiro")],
           ordem="nome"),

    Tabela("voto_jurado", "Votos dos jurados", "id_voto", "'Voto ' || {a}.id_voto",
           [Campo("id_round", "Round", "fk", True, fk_tabela="round"),
            Campo("id_jurado", "Jurado", "fk", True, fk_tabela="jurado"),
            Campo("id_mc_votado", "MC votado", "fk", True, fk_tabela="mc"),
            Campo("nota_flow", "Nota flow", "decimal", True),
            Campo("nota_conteudo", "Nota conteúdo", "decimal", True),
            Campo("nota_presenca", "Nota presença", "decimal", True)],
           ordem="id_voto DESC"),
]}
