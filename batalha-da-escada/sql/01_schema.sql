-- =====================================================================
--  BATALHA DA ESCADA - Plataforma de gestão de torneios de freestyle
--  01_schema.sql  ->  criação das 12 tabelas (SGBD: PostgreSQL 14+)
-- =====================================================================


DROP VIEW  IF EXISTS vw_leaderboard, vw_confrontos CASCADE;
DROP TABLE IF EXISTS voto_jurado, jurado, round, chave_confronto, beat, dj,
                     premiacao, patrocinador, ranking_temporada, inscricao,
                     mc, edicao CASCADE;

-- ---------------------------------------------------------------------
-- EDICAO: cada evento (noite de batalha)
-- SERIAL = gerador automático de chave primária do PostgreSQL
-- ---------------------------------------------------------------------
CREATE TABLE edicao (
   id_edicao         SERIAL PRIMARY KEY,
   numero_edicao     INT NOT NULL UNIQUE,
   data_realizacao   DATE NOT NULL,
   local_evento      VARCHAR(100) NOT NULL,
   publico_estimado  INT CHECK (publico_estimado >= 0),
   cartaz_divulgacao BYTEA                                  -- dado binário (imagem do flyer)
);

-- ---------------------------------------------------------------------
-- MC: competidores
-- ---------------------------------------------------------------------
CREATE TABLE mc (
   id_mc                 SERIAL PRIMARY KEY,
   vulgo                 VARCHAR(60)  NOT NULL UNIQUE,
   nome_civil            VARCHAR(120) NOT NULL,
   data_nascimento       DATE,
   regiao_administrativa VARCHAR(60),
   instagram             VARCHAR(60),
   foto_perfil           BYTEA                              -- dado binário (foto)
);

-- ---------------------------------------------------------------------
-- INSCRICAO: associativa N:N entre EDICAO e MC
-- ---------------------------------------------------------------------
CREATE TABLE inscricao (
   id_inscricao    SERIAL PRIMARY KEY,
   id_edicao       INT NOT NULL,
   id_mc           INT NOT NULL,
   status_check_in BOOLEAN NOT NULL DEFAULT FALSE,
   colocacao_final INT CHECK (colocacao_final > 0),
   CONSTRAINT fk_inscricao_edicao FOREIGN KEY (id_edicao) REFERENCES edicao(id_edicao),
   CONSTRAINT fk_inscricao_mc     FOREIGN KEY (id_mc)     REFERENCES mc(id_mc),
   CONSTRAINT uq_inscricao_edicao_mc UNIQUE (id_edicao, id_mc)
);

-- ---------------------------------------------------------------------
-- RANKING_TEMPORADA: pontuação acumulada de cada MC por ano
-- ---------------------------------------------------------------------
CREATE TABLE ranking_temporada (
   id_ranking        SERIAL PRIMARY KEY,
   id_mc             INT NOT NULL,
   ano               INT NOT NULL CHECK (ano >= 2000),
   pontos_totais     INT NOT NULL DEFAULT 0 CHECK (pontos_totais >= 0),
   titulos_ganhos    INT NOT NULL DEFAULT 0 CHECK (titulos_ganhos >= 0),
   vitorias_batalhas INT NOT NULL DEFAULT 0 CHECK (vitorias_batalhas >= 0),
   derrotas_batalhas INT NOT NULL DEFAULT 0 CHECK (derrotas_batalhas >= 0),
   CONSTRAINT fk_ranking_mc FOREIGN KEY (id_mc) REFERENCES mc(id_mc),
   CONSTRAINT uq_ranking_mc_ano UNIQUE (id_mc, ano)
);

-- ---------------------------------------------------------------------
-- PATROCINADOR
-- ---------------------------------------------------------------------
CREATE TABLE patrocinador (
   id_patrocinador SERIAL PRIMARY KEY,
   nome_marca      VARCHAR(100) NOT NULL,
   segmento        VARCHAR(60),
   contato         VARCHAR(100)
);

-- ---------------------------------------------------------------------
-- PREMIACAO: prêmio de uma edição, oferecido por um patrocinador,
--            recebido por um MC (os dois últimos são opcionais)
-- ---------------------------------------------------------------------
CREATE TABLE premiacao (
   id_premiacao     SERIAL PRIMARY KEY,
   id_edicao        INT NOT NULL,
   id_patrocinador  INT,
   id_mc_ganhador   INT,
   descricao_premio VARCHAR(150) NOT NULL,
   valor_estimado   NUMERIC(8,2) CHECK (valor_estimado >= 0),
   CONSTRAINT fk_premiacao_edicao       FOREIGN KEY (id_edicao)       REFERENCES edicao(id_edicao),
   CONSTRAINT fk_premiacao_patrocinador FOREIGN KEY (id_patrocinador) REFERENCES patrocinador(id_patrocinador),
   CONSTRAINT fk_premiacao_mc_ganhador  FOREIGN KEY (id_mc_ganhador)  REFERENCES mc(id_mc)
);

-- ---------------------------------------------------------------------
-- DJ
-- ---------------------------------------------------------------------
CREATE TABLE dj (
   id_dj            SERIAL PRIMARY KEY,
   nome_artistico   VARCHAR(60) NOT NULL,
   contato          VARCHAR(100),
   estilo_principal VARCHAR(50)
);

-- ---------------------------------------------------------------------
-- BEAT: instrumentais (cada beat é produzido por um DJ)
-- ---------------------------------------------------------------------
CREATE TABLE beat (
   id_beat       SERIAL PRIMARY KEY,
   id_dj         INT NOT NULL,
   titulo        VARCHAR(100) NOT NULL,
   bpm           INT CHECK (bpm > 0),
   subgenero     VARCHAR(40),
   arquivo_audio BYTEA,                                     -- [NOVO] dado binário (.mp3 do beat)
   CONSTRAINT fk_beat_dj FOREIGN KEY (id_dj) REFERENCES dj(id_dj)
);

-- ---------------------------------------------------------------------
-- CHAVE_CONFRONTO: MC 1 x MC 2 em uma fase do torneio
-- ---------------------------------------------------------------------
CREATE TABLE chave_confronto (
   id_confronto SERIAL PRIMARY KEY,
   id_edicao    INT NOT NULL,
   fase         VARCHAR(20) NOT NULL,
   ordem_chave  INT NOT NULL CHECK (ordem_chave > 0),
   id_mc_1      INT NOT NULL,
   id_mc_2      INT NOT NULL,
   id_vencedor  INT,
   CONSTRAINT fk_confronto_edicao   FOREIGN KEY (id_edicao)   REFERENCES edicao(id_edicao),
   CONSTRAINT fk_confronto_mc1      FOREIGN KEY (id_mc_1)     REFERENCES mc(id_mc),
   CONSTRAINT fk_confronto_mc2      FOREIGN KEY (id_mc_2)     REFERENCES mc(id_mc),
   CONSTRAINT fk_confronto_vencedor FOREIGN KEY (id_vencedor) REFERENCES mc(id_mc),
   CONSTRAINT chk_mc_diferentes CHECK (id_mc_1 <> id_mc_2),
   CONSTRAINT chk_fase CHECK (fase IN ('OITAVAS','QUARTAS','SEMIFINAL','FINAL')),          -- [NOVO]
   CONSTRAINT chk_vencedor_participa                                                         -- [NOVO]
      CHECK (id_vencedor IS NULL OR id_vencedor IN (id_mc_1, id_mc_2)),
   CONSTRAINT uq_confronto_posicao UNIQUE (id_edicao, fase, ordem_chave)                    -- [NOVO]
);

-- ---------------------------------------------------------------------
-- ROUND: cada confronto é melhor de 3 rounds; cada round usa um beat
-- ---------------------------------------------------------------------
CREATE TABLE round (
   id_round       SERIAL PRIMARY KEY,
   id_confronto   INT NOT NULL,
   numero_round   INT NOT NULL CHECK (numero_round BETWEEN 1 AND 3),                         -- [NOVO: limite 3]
   id_beat        INT NOT NULL,
   vencedor_round INT,
   CONSTRAINT fk_round_confronto FOREIGN KEY (id_confronto)   REFERENCES chave_confronto(id_confronto),
   CONSTRAINT fk_round_beat      FOREIGN KEY (id_beat)        REFERENCES beat(id_beat),
   CONSTRAINT fk_round_vencedor  FOREIGN KEY (vencedor_round) REFERENCES mc(id_mc),
   CONSTRAINT uq_round_numero UNIQUE (id_confronto, numero_round)                            -- [NOVO]
);

-- ---------------------------------------------------------------------
-- JURADO (pode ser jurado técnico ou o "voto da plateia")
-- ---------------------------------------------------------------------
CREATE TABLE jurado (
   id_jurado        SERIAL PRIMARY KEY,
   nome             VARCHAR(120) NOT NULL,
   vulgo            VARCHAR(60)  NOT NULL UNIQUE,
   experiencia_anos INT CHECK (experiencia_anos >= 0)
);

-- ---------------------------------------------------------------------
-- VOTO_JURADO: associativa -> qual jurado votou em qual MC em cada round
-- ---------------------------------------------------------------------
CREATE TABLE voto_jurado (
   id_voto       SERIAL PRIMARY KEY,
   id_round      INT NOT NULL,
   id_jurado     INT NOT NULL,
   id_mc_votado  INT NOT NULL,
   nota_flow     NUMERIC(3,1) NOT NULL CHECK (nota_flow     BETWEEN 0.0 AND 10.0),
   nota_conteudo NUMERIC(3,1) NOT NULL CHECK (nota_conteudo BETWEEN 0.0 AND 10.0),
   nota_presenca NUMERIC(3,1) NOT NULL CHECK (nota_presenca BETWEEN 0.0 AND 10.0),
   CONSTRAINT fk_voto_round     FOREIGN KEY (id_round)     REFERENCES round(id_round),
   CONSTRAINT fk_voto_jurado    FOREIGN KEY (id_jurado)    REFERENCES jurado(id_jurado),
   CONSTRAINT fk_voto_mc_votado FOREIGN KEY (id_mc_votado) REFERENCES mc(id_mc),
   CONSTRAINT uq_voto_round_jurado UNIQUE (id_round, id_jurado)
);
