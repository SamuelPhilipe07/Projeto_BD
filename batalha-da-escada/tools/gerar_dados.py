"""
Gera o arquivo sql/03_dados.sql com dados de exemplo.

Importante: o script NÃO grava vencedores nem confrontos das fases seguintes.
Ele só insere os votos dos jurados; quem define vencedor de round, vencedor
de confronto e cria quartas/semi/final são os TRIGGERS do banco.
Assim os dados de exemplo também servem de teste dos triggers.

Uso:  python tools/gerar_dados.py
"""
import random
from pathlib import Path

random.seed(2026)  # sempre gera os mesmos dados

RAIZ = Path(__file__).resolve().parent.parent
SAIDA = RAIZ / "sql" / "03_dados.sql"

# ---------------------------------------------------------------- cadastros
MCS = [  # vulgo, nome civil, nascimento, RA, instagram
    ("Verso Livre", "Lucas Andrade Silva", "2002-03-14", "Ceilândia"),
    ("Kaos", "Rafael Moura Costa", "2001-07-22", "Taguatinga"),
    ("Lua Negra", "Juliana Ferreira Dias", "2003-01-09", "Samambaia"),
    ("Pólvora", "Gabriel Souza Lima", "2000-11-30", "Gama"),
    ("Dona Rima", "Beatriz Rocha Alves", "2002-05-18", "Plano Piloto"),
    ("Fumaça", "Thiago Nunes Pereira", "1999-09-02", "Sobradinho"),
    ("Kaneda", "Matheus Ribeiro Santos", "2004-02-25", "Recanto das Emas"),
    ("Sabotage Jr", "Pedro Henrique Lopes", "2001-12-12", "Santa Maria"),
    ("Neblina", "Ana Clara Martins", "2003-08-08", "Planaltina"),
    ("Trovão", "Diego Carvalho Gomes", "2000-04-17", "Ceilândia"),
    ("Mente Fértil", "Vinícius Araújo Melo", "2002-10-05", "Guará"),
    ("Brisa", "Larissa Teixeira Cruz", "2004-06-21", "Águas Claras"),
    ("Sem Freio", "Bruno Cardoso Freitas", "1998-01-28", "Riacho Fundo"),
    ("Caneta Azul", "Eduardo Pinto Barros", "2003-03-03", "Taguatinga"),
    ("Zumbi", "Felipe Correia Rezende", "2001-05-13", "Paranoá"),
    ("Malandragem", "Igor Batista Moreira", "2000-07-07", "São Sebastião"),
    ("Cria do Sol", "Natália Campos Vieira", "2002-09-19", "Itapoã"),
    ("Rajada", "Caio Mendes Duarte", "2003-11-11", "Ceilândia"),
    ("Profeta", "Henrique Ramos Farias", "1999-02-14", "Brazlândia"),
    ("Atômica", "Camila Monteiro Reis", "2004-04-04", "Vicente Pires"),
    ("Labirinto", "Gustavo Azevedo Nogueira", "2001-08-30", "Sobradinho"),
    ("Faísca", "Letícia Barbosa Castro", "2003-12-24", "Gama"),
    ("Mandinga", "André Fonseca Prado", "2000-10-10", "Samambaia"),
    ("Estopim", "João Victor Siqueira", "2002-06-06", "Plano Piloto"),
]

DJS = [
    ("DJ Breque", "breque@email.com", "Boom bap"),
    ("DJ Lâmina", "@djlamina", "Trap"),
    ("DJ Vinil Quente", "(61) 99811-2030", "Boom bap"),
    ("DJ Scratch Norte", "@scratchnorte", "Old school"),
    ("DJ Cerrado", "cerrado.beats@email.com", "Drill"),
    ("DJ Mina Groove", "@minagroove", "Jazz rap"),
    ("DJ Pressão", "(61) 98420-1177", "Trap"),
    ("DJ Satélite", "@djsatelite", "Lo-fi"),
    ("DJ Quebrada", "quebrada@email.com", "Funk"),
    ("DJ Agulha", "@djagulha", "Boom bap"),
]

BEATS = [  # índice do dj (1..10), título, bpm, subgênero
    (1, "Concreto Armado", 90, "Boom bap"), (1, "Escadaria", 88, "Boom bap"),
    (2, "Noite Fria", 140, "Trap"), (3, "Chiado de Agulha", 92, "Boom bap"),
    (4, "Velha Guarda", 95, "Old school"), (5, "Eixão Drill", 142, "Drill"),
    (6, "Sax na Laje", 85, "Jazz rap"), (7, "808 no Peito", 138, "Trap"),
    (8, "Chuva no Ônibus", 75, "Lo-fi"), (9, "Tamborzão", 130, "Funk"),
    (10, "Pé no Degrau", 93, "Boom bap"), (2, "Sirene", 145, "Trap"),
    (5, "Concreto Drill", 141, "Drill"), (6, "Fim de Tarde", 82, "Jazz rap"),
    (10, "Rima Crua", 91, "Boom bap"),
]

JURADOS = [
    ("Voto da Plateia", "Plateia", 0),
    ("Marcos Vinícius Teles", "Mestre Cerrado", 15),
    ("Patrícia Gomes Lira", "Preta Lira", 9),
    ("Roberto Alves Nunes", "Beto Rimador", 12),
    ("Sandra Oliveira Paz", "Sandrinha MC", 7),
    ("Fábio Henrique Dantas", "Dantas", 10),
    ("Renata Souza Brito", "Renata B", 5),
    ("Carlos Eduardo Lemos", "Kadu Lemos", 18),
    ("Aline Pereira Rosa", "Rosa dos Ventos", 6),
    ("Wesley Santos Morais", "Wes", 11),
]

PATROCINADORES = [
    ("Art Bottons", "Bottons e acessórios", "@artbottons"),
    ("Escada Wear", "Vestuário streetwear", "contato@escadawear.com"),
    ("Estúdio Beco", "Estúdio de gravação", "(61) 99300-4040"),
    ("Spray & Cia", "Materiais de grafite", "@sprayecia"),
    ("Lanchonete do Bloco", "Alimentação", "(61) 3344-5566"),
    ("Discos Candango", "Loja de discos", "@discoscandango"),
    ("Skate Shop Eixo", "Skate e acessórios", "@skateeixo"),
    ("Gráfica Rápida UnB", "Gráfica", "grafica@email.com"),
    ("Barbearia Navalha", "Barbearia", "@navalhabarber"),
    ("Rádio Comunitária Voz", "Comunicação", "(61) 3222-1010"),
]

# edição: (numero, data, local, publico, simulacao)
#   simulacao = "completa" | "andamento" | "inscricoes"
EDICOES = [
    (1, "2025-03-14", "Escada do ICC Norte - UnB", 120, "completa"),
    (2, "2025-05-09", "Escada do ICC Norte - UnB", 150, "completa"),
    (3, "2025-08-22", "Escada do ICC Sul - UnB", 180, "completa"),
    (4, "2025-10-17", "Escada do ICC Norte - UnB", 200, "completa"),
    (5, "2026-03-13", "Escada do ICC Norte - UnB", 160, "completa"),
    (6, "2026-04-17", "Escada do ICC Norte - UnB", 170, "completa"),
    (7, "2026-05-22", "Escada do ICC Sul - UnB", 210, "completa"),
    (8, "2026-08-28", "Escada do ICC Norte - UnB", 230, "completa"),
    (9, "2026-09-25", "Escada do ICC Norte - UnB", 190, "completa"),
    (10, "2026-10-30", "Escada do ICC Norte - UnB - Especial Sangue", 260, "completa"),
    (11, "2026-11-27", "Escada do ICC Norte - UnB", 220, "andamento"),
    (12, "2026-12-11", "Escada do ICC Norte - UnB - Final de Temporada", None, "inscricoes"),
]

FASES = ["OITAVAS", "QUARTAS", "SEMIFINAL", "FINAL"]
PROX = {"OITAVAS": "QUARTAS", "QUARTAS": "SEMIFINAL", "SEMIFINAL": "FINAL"}

# "força" de cada MC: deixa o ranking mais realista (os bons ganham mais)
FORCA = {i: random.uniform(1, 10) for i in range(1, len(MCS) + 1)}


def q(s):
    """Escapa texto para SQL."""
    return "NULL" if s is None else "'" + str(s).replace("'", "''") + "'"


linhas = []
w = linhas.append


def nota(boa):
    base = random.uniform(7, 10) if boa else random.uniform(4, 8.5)
    return round(base, 1)


def conf(ed, fase, ordem):
    return f"pg_temp.conf({ed}, '{fase}', {ordem})"


def jogar_round(ed, fase, ordem, n_round, mc1, mc2, jurados, parcial=False):
    """Escreve o INSERT do round e os votos. Retorna o vencedor do round."""
    beat = random.randint(1, len(BEATS))
    w(f"INSERT INTO round (id_confronto, numero_round, id_beat) "
      f"VALUES ({conf(ed, fase, ordem)}, {n_round}, {beat});")
    p1 = FORCA[mc1] / (FORCA[mc1] + FORCA[mc2])
    venc = mc1 if random.random() < p1 else mc2
    perd = mc2 if venc == mc1 else mc1
    # 2 ou 3 votos para o vencedor (3 jurados por round)
    votos = [venc, venc, venc if random.random() < 0.45 else perd]
    random.shuffle(votos)
    if parcial:
        votos = votos[:1]
    for jur, mc in zip(jurados, votos):
        boa = mc == venc
        w(f"INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) "
          f"VALUES (pg_temp.rnd({ed}, '{fase}', {ordem}, {n_round}), {jur}, {mc}, "
          f"{nota(boa)}, {nota(boa)}, {nota(boa)});")
    return venc


def jogar_confronto(ed, fase, ordem, mc1, mc2, jurados):
    w(f"-- {fase} #{ordem}: {MCS[mc1-1][0]} x {MCS[mc2-1][0]}")
    placar = {mc1: 0, mc2: 0}
    n = 0
    while max(placar.values()) < 2:
        n += 1
        placar[jogar_round(ed, fase, ordem, n, mc1, mc2, jurados)] += 1
    return mc1 if placar[mc1] == 2 else mc2


# ---------------------------------------------------------------- script
w("-- =====================================================================")
w("--  BATALHA DA ESCADA - 03_dados.sql  (gerado por tools/gerar_dados.py)")
w("--  Rodar DEPOIS do 01_schema.sql e do 02_objetos.sql")
w("--  Os vencedores e as fases seguintes são criados pelos TRIGGERS.")
w("-- =====================================================================")
w("")
w("-- funções temporárias só para facilitar este script (somem ao desconectar)")
w("""CREATE FUNCTION pg_temp.conf(p_ed INT, p_fase VARCHAR, p_ordem INT) RETURNS INT AS $$
  SELECT id_confronto FROM chave_confronto
   WHERE id_edicao = p_ed AND fase = p_fase AND ordem_chave = p_ordem $$ LANGUAGE sql;""")
w("""CREATE FUNCTION pg_temp.rnd(p_ed INT, p_fase VARCHAR, p_ordem INT, p_n INT) RETURNS INT AS $$
  SELECT id_round FROM round
   WHERE id_confronto = pg_temp.conf(p_ed, p_fase, p_ordem) AND numero_round = p_n $$ LANGUAGE sql;""")
w("")

w("-- ------------------------------------------------------------ MCs")
for vulgo, nome, nasc, ra in MCS:
    insta = "@" + vulgo.lower().replace(" ", "").replace("ó", "o").replace("ô", "o").replace("í", "i").replace("â", "a").replace("ç", "c").replace("ã", "a").replace("ú", "u").replace("é", "e")
    w(f"INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) "
      f"VALUES ({q(vulgo)}, {q(nome)}, {q(nasc)}, {q(ra)}, {q(insta)});")

w("\n-- ------------------------------------------------------------ DJs")
for nome, contato, estilo in DJS:
    w(f"INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ({q(nome)}, {q(contato)}, {q(estilo)});")

w("\n-- ------------------------------------------------------------ Beats")
for dj, titulo, bpm, sub in BEATS:
    w(f"INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES ({dj}, {q(titulo)}, {bpm}, {q(sub)});")

w("\n-- ------------------------------------------------------------ Jurados")
for nome, vulgo, exp in JURADOS:
    w(f"INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ({q(nome)}, {q(vulgo)}, {exp});")

w("\n-- ------------------------------------------------------------ Patrocinadores")
for nome, seg, cont in PATROCINADORES:
    w(f"INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ({q(nome)}, {q(seg)}, {q(cont)});")

premios = []  # (ed, patrocinador, mc, descricao, valor)

for num, data, local, publico, sim in EDICOES:
    w(f"\n-- ============================================== EDIÇÃO {num} ({sim})")
    w(f"INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) "
      f"VALUES ({num}, {q(data)}, {q(local)}, {'NULL' if publico is None else publico});")

    inscritos = random.sample(range(1, len(MCS) + 1), 18)  # 18 inscritos, 16 fazem check-in
    com_checkin = inscritos[:16]
    for mc in inscritos:
        chk = "TRUE" if mc in com_checkin else "FALSE"  # edição 12: falta sortear a chave
        w(f"INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES ({num}, {mc}, {chk});")

    if sim == "inscricoes":
        continue

    jurados = random.sample(range(2, len(JURADOS) + 1), 2) + [1]  # 2 técnicos + plateia

    # oitavas (na prática, sp_gerar_chaveamento faz isso; aqui fixamos para ser reprodutível)
    w("-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)")
    for i in range(8):
        w(f"INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) "
          f"VALUES ({num}, 'OITAVAS', {i+1}, {com_checkin[2*i]}, {com_checkin[2*i+1]});")

    pares = [(com_checkin[2*i], com_checkin[2*i+1]) for i in range(8)]
    fase = "OITAVAS"
    while True:
        vencedores = []
        for ordem, (a, b) in enumerate(pares, start=1):
            if sim == "andamento" and fase == "OITAVAS" and ordem > 5:
                if ordem == 6:  # round 1 do confronto 6 com só 1 voto (para votar ao vivo)
                    w(f"-- OITAVAS #6 em andamento: round 1 com apenas 1 voto")
                    jogar_round(num, fase, ordem, 1, a, b, jurados, parcial=True)
                continue
            v = jogar_confronto(num, fase, ordem, a, b, jurados)
            vencedores.append(v)
            if fase == "FINAL":
                campeao, vice = v, (b if v == a else a)
        if sim == "andamento" or fase == "FINAL":
            break
        pares = [(vencedores[2*i], vencedores[2*i+1]) for i in range(len(vencedores) // 2)]
        fase = PROX[fase]

    if sim == "completa":
        p1, p2 = random.sample(range(1, len(PATROCINADORES) + 1), 2)
        premios.append((num, 3, campeao, "1º lugar: 4 horas de gravação no Estúdio Beco", 400))
        premios.append((num, p1, campeao, "1º lugar: kit da marca + troféu", 150))
        premios.append((num, 1, vice, "2º lugar: kit de bottons personalizados Art Bottons", 60))
        w("-- edição encerrada: distribui os pontos no ranking anual")
        w(f"CALL sp_fechar_edicao({num});")

w("\n-- ------------------------------------------------------------ Premiações")
w("-- (prêmio da edição 11 ainda sem ganhador: id_mc_ganhador NULL)")
for ed, pat, mc, desc, valor in premios:
    w(f"INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) "
      f"VALUES ({ed}, {pat}, {mc}, {q(desc)}, {valor});")
w("INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) "
  "VALUES (11, 2, NULL, '1º lugar: camiseta + boné Escada Wear', 180);")

w("\n-- ------------------------------------------------------------ Dado binário (BYTEA)")
w("-- cartaz da edição 10 gravado como bytes (decode de hexadecimal -> BYTEA)")
flyer = (RAIZ / "amostras" / "flyer_edicao_10.png").read_bytes()
w(f"UPDATE edicao SET cartaz_divulgacao = decode('{flyer.hex()}', 'hex') WHERE numero_edicao = 10;")

SAIDA.write_text("\n".join(linhas) + "\n", encoding="utf-8")
print(f"Gerado {SAIDA} ({len(linhas)} linhas)")
