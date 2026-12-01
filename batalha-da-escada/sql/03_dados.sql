-- =====================================================================
--  BATALHA DA ESCADA - 03_dados.sql  (gerado por tools/gerar_dados.py)
--  Rodar DEPOIS do 01_schema.sql e do 02_objetos.sql
--  Os vencedores e as fases seguintes são criados pelos TRIGGERS.
-- =====================================================================

-- funções temporárias só para facilitar este script (somem ao desconectar)
CREATE FUNCTION pg_temp.conf(p_ed INT, p_fase VARCHAR, p_ordem INT) RETURNS INT AS $$
  SELECT id_confronto FROM chave_confronto
   WHERE id_edicao = p_ed AND fase = p_fase AND ordem_chave = p_ordem $$ LANGUAGE sql;
CREATE FUNCTION pg_temp.rnd(p_ed INT, p_fase VARCHAR, p_ordem INT, p_n INT) RETURNS INT AS $$
  SELECT id_round FROM round
   WHERE id_confronto = pg_temp.conf(p_ed, p_fase, p_ordem) AND numero_round = p_n $$ LANGUAGE sql;

-- ------------------------------------------------------------ MCs
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Verso Livre', 'Lucas Andrade Silva', '2002-03-14', 'Ceilândia', '@versolivre');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Kaos', 'Rafael Moura Costa', '2001-07-22', 'Taguatinga', '@kaos');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Lua Negra', 'Juliana Ferreira Dias', '2003-01-09', 'Samambaia', '@luanegra');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Pólvora', 'Gabriel Souza Lima', '2000-11-30', 'Gama', '@polvora');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Dona Rima', 'Beatriz Rocha Alves', '2002-05-18', 'Plano Piloto', '@donarima');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Fumaça', 'Thiago Nunes Pereira', '1999-09-02', 'Sobradinho', '@fumaca');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Kaneda', 'Matheus Ribeiro Santos', '2004-02-25', 'Recanto das Emas', '@kaneda');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Sabotage Jr', 'Pedro Henrique Lopes', '2001-12-12', 'Santa Maria', '@sabotagejr');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Neblina', 'Ana Clara Martins', '2003-08-08', 'Planaltina', '@neblina');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Trovão', 'Diego Carvalho Gomes', '2000-04-17', 'Ceilândia', '@trovao');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Mente Fértil', 'Vinícius Araújo Melo', '2002-10-05', 'Guará', '@mentefertil');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Brisa', 'Larissa Teixeira Cruz', '2004-06-21', 'Águas Claras', '@brisa');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Sem Freio', 'Bruno Cardoso Freitas', '1998-01-28', 'Riacho Fundo', '@semfreio');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Caneta Azul', 'Eduardo Pinto Barros', '2003-03-03', 'Taguatinga', '@canetaazul');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Zumbi', 'Felipe Correia Rezende', '2001-05-13', 'Paranoá', '@zumbi');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Malandragem', 'Igor Batista Moreira', '2000-07-07', 'São Sebastião', '@malandragem');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Cria do Sol', 'Natália Campos Vieira', '2002-09-19', 'Itapoã', '@criadosol');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Rajada', 'Caio Mendes Duarte', '2003-11-11', 'Ceilândia', '@rajada');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Profeta', 'Henrique Ramos Farias', '1999-02-14', 'Brazlândia', '@profeta');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Atômica', 'Camila Monteiro Reis', '2004-04-04', 'Vicente Pires', '@atomica');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Labirinto', 'Gustavo Azevedo Nogueira', '2001-08-30', 'Sobradinho', '@labirinto');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Faísca', 'Letícia Barbosa Castro', '2003-12-24', 'Gama', '@faisca');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Mandinga', 'André Fonseca Prado', '2000-10-10', 'Samambaia', '@mandinga');
INSERT INTO mc (vulgo, nome_civil, data_nascimento, regiao_administrativa, instagram) VALUES ('Estopim', 'João Victor Siqueira', '2002-06-06', 'Plano Piloto', '@estopim');

-- ------------------------------------------------------------ DJs
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Breque', 'breque@email.com', 'Boom bap');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Lâmina', '@djlamina', 'Trap');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Vinil Quente', '(61) 99811-2030', 'Boom bap');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Scratch Norte', '@scratchnorte', 'Old school');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Cerrado', 'cerrado.beats@email.com', 'Drill');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Mina Groove', '@minagroove', 'Jazz rap');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Pressão', '(61) 98420-1177', 'Trap');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Satélite', '@djsatelite', 'Lo-fi');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Quebrada', 'quebrada@email.com', 'Funk');
INSERT INTO dj (nome_artistico, contato, estilo_principal) VALUES ('DJ Agulha', '@djagulha', 'Boom bap');

-- ------------------------------------------------------------ Beats
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (1, 'Concreto Armado', 90, 'Boom bap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (1, 'Escadaria', 88, 'Boom bap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (2, 'Noite Fria', 140, 'Trap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (3, 'Chiado de Agulha', 92, 'Boom bap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (4, 'Velha Guarda', 95, 'Old school');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (5, 'Eixão Drill', 142, 'Drill');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (6, 'Sax na Laje', 85, 'Jazz rap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (7, '808 no Peito', 138, 'Trap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (8, 'Chuva no Ônibus', 75, 'Lo-fi');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (9, 'Tamborzão', 130, 'Funk');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (10, 'Pé no Degrau', 93, 'Boom bap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (2, 'Sirene', 145, 'Trap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (5, 'Concreto Drill', 141, 'Drill');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (6, 'Fim de Tarde', 82, 'Jazz rap');
INSERT INTO beat (id_dj, titulo, bpm, subgenero) VALUES (10, 'Rima Crua', 91, 'Boom bap');

-- ------------------------------------------------------------ Jurados
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Voto da Plateia', 'Plateia', 0);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Marcos Vinícius Teles', 'Mestre Cerrado', 15);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Patrícia Gomes Lira', 'Preta Lira', 9);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Roberto Alves Nunes', 'Beto Rimador', 12);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Sandra Oliveira Paz', 'Sandrinha MC', 7);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Fábio Henrique Dantas', 'Dantas', 10);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Renata Souza Brito', 'Renata B', 5);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Carlos Eduardo Lemos', 'Kadu Lemos', 18);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Aline Pereira Rosa', 'Rosa dos Ventos', 6);
INSERT INTO jurado (nome, vulgo, experiencia_anos) VALUES ('Wesley Santos Morais', 'Wes', 11);

-- ------------------------------------------------------------ Patrocinadores
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Art Bottons', 'Bottons e acessórios', '@artbottons');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Escada Wear', 'Vestuário streetwear', 'contato@escadawear.com');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Estúdio Beco', 'Estúdio de gravação', '(61) 99300-4040');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Spray & Cia', 'Materiais de grafite', '@sprayecia');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Lanchonete do Bloco', 'Alimentação', '(61) 3344-5566');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Discos Candango', 'Loja de discos', '@discoscandango');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Skate Shop Eixo', 'Skate e acessórios', '@skateeixo');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Gráfica Rápida UnB', 'Gráfica', 'grafica@email.com');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Barbearia Navalha', 'Barbearia', '@navalhabarber');
INSERT INTO patrocinador (nome_marca, segmento, contato) VALUES ('Rádio Comunitária Voz', 'Comunicação', '(61) 3222-1010');

-- ============================================== EDIÇÃO 1 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (1, '2025-03-14', 'Escada do ICC Norte - UnB', 120);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 5, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 6, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (1, 14, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 1, 12, 13);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 2, 17, 21);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 3, 3, 11);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 4, 20, 10);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 5, 22, 8);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 6, 18, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 7, 24, 16);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (1, 'OITAVAS', 8, 5, 1);
-- OITAVAS #1: Brisa x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 1), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 1), 9, 13, 5.9, 7.6, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 1), 8, 12, 9.6, 8.2, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 1), 1, 12, 9.5, 8.7, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 2), 9, 13, 9.5, 9.9, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 2), 8, 13, 9.0, 9.2, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 2), 1, 13, 7.4, 9.7, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 1), 3, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 3), 9, 13, 8.7, 9.0, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 3), 8, 12, 7.6, 6.3, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 1, 3), 1, 13, 9.7, 8.3, 7.9);
-- OITAVAS #2: Cria do Sol x Labirinto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 2), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 1), 9, 17, 9.4, 9.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 1), 8, 17, 7.6, 9.1, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 1), 1, 17, 9.3, 8.5, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 2), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 2), 9, 21, 9.8, 7.3, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 2), 8, 17, 7.5, 6.3, 6.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 2), 1, 21, 9.9, 9.9, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 2), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 3), 9, 21, 7.3, 9.2, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 3), 8, 17, 6.0, 4.1, 4.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 2, 3), 1, 21, 8.7, 9.8, 7.2);
-- OITAVAS #3: Lua Negra x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 3), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 1), 9, 3, 9.0, 8.9, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 1), 8, 3, 7.9, 8.7, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 1), 1, 3, 9.8, 8.5, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 3), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 2), 9, 3, 4.4, 7.0, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 2), 8, 11, 9.4, 9.7, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 2), 1, 11, 8.2, 9.4, 8.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 3), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 3), 9, 11, 4.2, 5.6, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 3), 8, 3, 9.3, 7.1, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 3, 3), 1, 3, 8.0, 7.9, 8.0);
-- OITAVAS #4: Atômica x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 4), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 1), 9, 20, 7.5, 8.6, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 1), 8, 20, 8.0, 8.8, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 1), 1, 10, 4.3, 5.8, 4.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 4), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 2), 9, 10, 7.9, 6.9, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 2), 8, 20, 9.0, 7.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 4, 2), 1, 20, 7.7, 9.6, 9.7);
-- OITAVAS #5: Faísca x Sabotage Jr
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 5), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 1), 9, 22, 8.3, 8.2, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 1), 8, 8, 5.4, 5.5, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 1), 1, 22, 8.5, 9.3, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 5), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 2), 9, 8, 6.4, 6.4, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 2), 8, 22, 7.3, 7.6, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 5, 2), 1, 22, 7.3, 8.4, 8.0);
-- OITAVAS #6: Rajada x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 6), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 1), 9, 19, 9.9, 8.1, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 1), 8, 19, 8.7, 8.7, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 1), 1, 18, 4.5, 7.2, 6.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 6), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 2), 9, 19, 9.0, 7.4, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 2), 8, 19, 7.3, 8.3, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 6, 2), 1, 18, 4.3, 5.6, 7.6);
-- OITAVAS #7: Estopim x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 7), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 1), 9, 24, 5.3, 5.4, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 1), 8, 16, 7.2, 8.2, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 1), 1, 16, 9.3, 8.2, 7.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 7), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 2), 9, 24, 7.9, 8.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 2), 8, 24, 9.1, 7.1, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 2), 1, 24, 8.8, 8.8, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 7), 3, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 3), 9, 16, 8.2, 9.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 3), 8, 16, 9.2, 8.3, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 7, 3), 1, 24, 7.1, 5.3, 8.3);
-- OITAVAS #8: Dona Rima x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 8), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 1), 9, 1, 8.8, 7.1, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 1), 8, 1, 7.6, 7.2, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 1), 1, 1, 7.5, 7.4, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 8), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 2), 9, 5, 7.1, 8.7, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 2), 8, 5, 8.2, 7.7, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 2), 1, 1, 5.0, 4.6, 6.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'OITAVAS', 8), 3, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 3), 9, 1, 9.7, 9.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 3), 8, 1, 7.0, 8.6, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'OITAVAS', 8, 3), 1, 5, 8.3, 4.6, 6.8);
-- QUARTAS #1: Sem Freio x Labirinto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 1), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 1), 9, 21, 8.0, 8.6, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 1), 8, 21, 7.2, 9.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 1), 1, 13, 5.1, 4.3, 5.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 2), 9, 21, 9.9, 7.7, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 2), 8, 13, 5.5, 4.9, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 1, 2), 1, 21, 8.9, 8.6, 8.4);
-- QUARTAS #2: Lua Negra x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 2), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 1), 9, 20, 7.5, 9.7, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 1), 8, 20, 9.4, 9.5, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 1), 1, 20, 9.4, 8.9, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 2), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 2), 9, 20, 10.0, 7.1, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 2), 8, 20, 9.5, 8.7, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 2, 2), 1, 20, 9.9, 8.1, 9.9);
-- QUARTAS #3: Faísca x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 3), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 1), 9, 19, 7.3, 9.2, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 1), 8, 19, 7.8, 7.1, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 1), 1, 22, 7.5, 4.7, 5.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 3), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 2), 9, 22, 9.9, 8.9, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 2), 8, 22, 8.9, 9.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 2), 1, 22, 9.3, 9.3, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 3), 3, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 3), 9, 19, 6.4, 4.7, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 3), 8, 22, 8.5, 9.6, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 3, 3), 1, 22, 7.0, 8.1, 8.1);
-- QUARTAS #4: Malandragem x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 4), 1, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 1), 9, 16, 7.3, 8.0, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 1), 8, 1, 7.8, 4.3, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 1), 1, 16, 7.9, 7.4, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'QUARTAS', 4), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 2), 9, 16, 9.8, 8.0, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 2), 8, 1, 8.4, 7.6, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'QUARTAS', 4, 2), 1, 16, 7.8, 9.0, 7.5);
-- SEMIFINAL #1: Labirinto x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 1), 9, 20, 8.2, 7.5, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 1), 8, 20, 7.7, 9.1, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 1), 1, 20, 9.4, 8.2, 9.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 1), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 2), 9, 21, 8.3, 8.0, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 2), 8, 21, 7.8, 9.6, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 2), 1, 21, 8.6, 7.8, 8.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 1), 3, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 3), 9, 20, 8.9, 8.2, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 3), 8, 20, 8.0, 8.2, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 1, 3), 1, 20, 9.3, 8.5, 9.0);
-- SEMIFINAL #2: Faísca x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 2), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 1), 9, 16, 8.3, 8.9, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 1), 8, 16, 8.2, 7.5, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 1), 1, 22, 7.2, 4.6, 6.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 2), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 2), 9, 22, 8.0, 7.1, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 2), 8, 16, 4.5, 7.8, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 2), 1, 22, 7.1, 7.6, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'SEMIFINAL', 2), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 3), 9, 16, 8.6, 7.0, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 3), 8, 16, 8.0, 7.7, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'SEMIFINAL', 2, 3), 1, 16, 8.8, 7.5, 7.9);
-- FINAL #1: Atômica x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'FINAL', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 1), 9, 20, 7.3, 7.8, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 1), 8, 20, 7.6, 9.2, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 1), 1, 16, 8.4, 8.1, 7.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(1, 'FINAL', 1), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 2), 9, 20, 8.5, 8.0, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 2), 8, 20, 8.9, 7.4, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(1, 'FINAL', 1, 2), 1, 20, 8.1, 9.5, 8.4);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(1);

-- ============================================== EDIÇÃO 2 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (2, '2025-05-09', 'Escada do ICC Norte - UnB', 150);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 15, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (2, 24, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 1, 17, 13);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 2, 10, 7);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 3, 19, 2);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 4, 14, 3);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 5, 22, 8);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 6, 16, 20);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 7, 9, 12);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (2, 'OITAVAS', 8, 18, 6);
-- OITAVAS #1: Cria do Sol x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 1), 7, 13, 8.3, 8.3, 6.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 1), 10, 17, 9.6, 8.9, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 1), 1, 17, 9.9, 7.1, 7.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 1), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 2), 7, 13, 9.4, 7.8, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 2), 10, 13, 8.5, 8.7, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 2), 1, 17, 5.5, 8.5, 5.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 1), 3, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 3), 7, 13, 9.2, 7.4, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 3), 10, 13, 9.0, 7.2, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 1, 3), 1, 13, 7.1, 9.4, 9.8);
-- OITAVAS #2: Trovão x Kaneda
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 2), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 1), 7, 10, 7.4, 7.5, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 1), 10, 10, 9.3, 9.0, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 1), 1, 7, 6.8, 8.1, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 2), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 2), 7, 10, 8.4, 9.2, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 2), 10, 10, 8.0, 9.1, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 2, 2), 1, 10, 7.0, 7.3, 8.8);
-- OITAVAS #3: Profeta x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 3), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 1), 7, 19, 4.7, 4.9, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 1), 10, 2, 8.3, 8.3, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 1), 1, 2, 7.5, 7.7, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 3), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 2), 7, 19, 8.4, 8.1, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 2), 10, 2, 5.4, 7.3, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 2), 1, 19, 8.7, 8.4, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 3), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 3), 7, 2, 9.1, 8.9, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 3), 10, 2, 7.5, 8.9, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 3, 3), 1, 2, 9.8, 9.9, 7.1);
-- OITAVAS #4: Caneta Azul x Lua Negra
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 4), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 1), 7, 3, 9.2, 8.2, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 1), 10, 14, 6.1, 5.2, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 1), 1, 3, 10.0, 7.3, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 4), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 2), 7, 3, 9.8, 9.0, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 2), 10, 3, 7.8, 9.0, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 4, 2), 1, 14, 5.6, 7.7, 6.4);
-- OITAVAS #5: Faísca x Sabotage Jr
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 5), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 1), 7, 22, 4.4, 4.2, 6.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 1), 10, 8, 8.4, 7.3, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 1), 1, 8, 9.4, 9.9, 8.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 5), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 2), 7, 22, 7.3, 7.3, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 2), 10, 8, 5.1, 8.4, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 2), 1, 22, 7.2, 8.8, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 5), 3, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 3), 7, 8, 7.7, 9.2, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 3), 10, 22, 5.1, 5.1, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 5, 3), 1, 8, 7.9, 7.1, 7.7);
-- OITAVAS #6: Malandragem x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 6), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 1), 7, 16, 8.8, 8.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 1), 10, 16, 9.8, 8.2, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 1), 1, 20, 6.1, 4.6, 5.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 6), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 2), 7, 16, 8.1, 9.6, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 2), 10, 16, 8.6, 8.7, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 6, 2), 1, 20, 6.6, 6.5, 6.1);
-- OITAVAS #7: Neblina x Brisa
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 7), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 1), 7, 9, 9.9, 7.7, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 1), 10, 9, 9.3, 7.5, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 1), 1, 9, 8.1, 7.8, 9.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 7), 2, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 2), 7, 9, 9.7, 8.6, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 2), 10, 9, 9.9, 9.9, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 7, 2), 1, 12, 7.8, 6.3, 8.2);
-- OITAVAS #8: Rajada x Fumaça
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 8), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 1), 7, 6, 7.1, 7.3, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 1), 10, 6, 7.8, 7.0, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 1), 1, 18, 4.2, 8.2, 4.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 8), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 2), 7, 18, 8.5, 7.2, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 2), 10, 18, 8.6, 8.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 2), 1, 18, 7.0, 8.2, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'OITAVAS', 8), 3, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 3), 7, 18, 8.5, 8.0, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 3), 10, 18, 8.9, 7.5, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'OITAVAS', 8, 3), 1, 18, 8.0, 9.2, 7.4);
-- QUARTAS #1: Sem Freio x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 1), 7, 13, 7.1, 5.5, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 1), 10, 10, 7.3, 7.0, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 1), 1, 10, 9.9, 8.5, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 1), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 2), 7, 13, 9.0, 7.7, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 2), 10, 10, 5.1, 5.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 2), 1, 13, 9.0, 8.7, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 1), 3, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 3), 7, 13, 9.1, 8.8, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 3), 10, 13, 8.4, 9.8, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 1, 3), 1, 13, 8.5, 9.0, 7.3);
-- QUARTAS #2: Kaos x Lua Negra
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 2), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 1), 7, 3, 8.2, 4.1, 6.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 1), 10, 2, 9.8, 8.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 1), 1, 2, 8.3, 7.4, 7.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 2), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 2), 7, 2, 8.3, 8.3, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 2), 10, 2, 7.9, 8.3, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 2, 2), 1, 2, 8.4, 9.6, 9.5);
-- QUARTAS #3: Sabotage Jr x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 3), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 1), 7, 16, 9.1, 9.3, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 1), 10, 16, 9.6, 9.0, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 1), 1, 16, 7.3, 8.2, 8.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 3), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 2), 7, 16, 9.7, 8.6, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 2), 10, 16, 7.8, 9.6, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 3, 2), 1, 16, 7.5, 7.9, 9.2);
-- QUARTAS #4: Neblina x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 4), 1, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 1), 7, 9, 8.3, 8.1, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 1), 10, 9, 7.2, 7.9, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 1), 1, 9, 8.8, 8.0, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'QUARTAS', 4), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 2), 7, 9, 9.4, 9.5, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 2), 10, 9, 8.1, 10.0, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'QUARTAS', 4, 2), 1, 18, 6.4, 4.1, 6.4);
-- SEMIFINAL #1: Sem Freio x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'SEMIFINAL', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 1), 7, 13, 5.6, 7.3, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 1), 10, 2, 7.3, 7.6, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 1), 1, 2, 8.2, 10.0, 7.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'SEMIFINAL', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 2), 7, 13, 7.4, 8.2, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 2), 10, 13, 8.0, 8.5, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 2), 1, 13, 7.3, 7.7, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'SEMIFINAL', 1), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 3), 7, 13, 8.4, 8.2, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 3), 10, 13, 9.5, 7.6, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 1, 3), 1, 13, 9.6, 8.0, 7.5);
-- SEMIFINAL #2: Malandragem x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'SEMIFINAL', 2), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 1), 7, 16, 9.8, 8.7, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 1), 10, 16, 9.3, 7.4, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 1), 1, 16, 8.4, 9.6, 7.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'SEMIFINAL', 2), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 2), 7, 16, 10.0, 8.2, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 2), 10, 16, 7.2, 9.1, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'SEMIFINAL', 2, 2), 1, 9, 5.9, 5.6, 4.8);
-- FINAL #1: Sem Freio x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'FINAL', 1), 1, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 1), 7, 13, 9.3, 8.3, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 1), 10, 16, 5.0, 8.2, 4.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 1), 1, 13, 9.6, 7.2, 9.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(2, 'FINAL', 1), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 2), 7, 13, 7.7, 9.5, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 2), 10, 13, 8.6, 7.8, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(2, 'FINAL', 1, 2), 1, 16, 5.1, 6.1, 5.9);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(2);

-- ============================================== EDIÇÃO 3 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (3, '2025-08-22', 'Escada do ICC Sul - UnB', 180);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 24, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (3, 8, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 1, 23, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 2, 15, 6);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 3, 12, 17);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 4, 10, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 5, 18, 2);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 6, 14, 16);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 7, 4, 1);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (3, 'OITAVAS', 8, 20, 21);
-- OITAVAS #1: Mandinga x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 1), 3, 19, 9.0, 9.9, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 1), 7, 19, 10.0, 9.3, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 1), 1, 23, 5.5, 5.7, 4.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 1), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 2), 3, 19, 7.0, 8.2, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 2), 7, 19, 7.1, 9.1, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 1, 2), 1, 19, 8.6, 7.2, 9.3);
-- OITAVAS #2: Zumbi x Fumaça
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 2), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 1), 3, 15, 7.0, 7.7, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 1), 7, 15, 7.5, 9.1, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 1), 1, 15, 9.9, 8.6, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 2), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 2), 3, 15, 4.6, 7.9, 5.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 2), 7, 6, 9.1, 7.2, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 2), 1, 6, 9.4, 10.0, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 2), 3, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 3), 3, 15, 9.3, 9.6, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 3), 7, 15, 8.1, 9.0, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 2, 3), 1, 15, 7.6, 7.2, 7.9);
-- OITAVAS #3: Brisa x Cria do Sol
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 3), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 1), 3, 17, 7.2, 4.3, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 1), 7, 12, 8.2, 8.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 1), 1, 12, 7.4, 7.0, 9.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 3), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 2), 3, 12, 8.6, 7.5, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 2), 7, 12, 9.3, 9.1, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 3, 2), 1, 12, 7.3, 8.4, 7.2);
-- OITAVAS #4: Trovão x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 4), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 1), 3, 10, 6.6, 4.4, 6.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 1), 7, 9, 7.6, 7.8, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 1), 1, 9, 8.7, 9.5, 7.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 4), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 2), 3, 9, 7.4, 8.7, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 2), 7, 9, 8.2, 8.8, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 4, 2), 1, 9, 7.6, 9.3, 9.8);
-- OITAVAS #5: Rajada x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 5), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 1), 3, 2, 7.6, 7.6, 4.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 1), 7, 18, 8.7, 9.5, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 1), 1, 18, 7.8, 8.9, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 5), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 2), 3, 18, 7.6, 7.4, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 2), 7, 18, 9.5, 7.2, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 5, 2), 1, 2, 5.3, 8.4, 7.2);
-- OITAVAS #6: Caneta Azul x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 6), 1, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 1), 3, 14, 9.6, 9.0, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 1), 7, 14, 7.0, 10.0, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 1), 1, 14, 8.9, 8.0, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 6), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 2), 3, 16, 7.1, 9.5, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 2), 7, 16, 8.5, 9.1, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 2), 1, 14, 4.3, 6.9, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 6), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 3), 3, 16, 9.4, 8.6, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 3), 7, 16, 8.9, 9.7, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 6, 3), 1, 16, 8.3, 9.8, 7.2);
-- OITAVAS #7: Pólvora x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 7), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 1), 3, 4, 8.2, 9.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 1), 7, 4, 8.1, 7.4, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 1), 1, 4, 8.3, 8.9, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 7), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 2), 3, 4, 9.2, 8.6, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 2), 7, 1, 5.8, 7.6, 6.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 7, 2), 1, 4, 9.4, 9.1, 7.9);
-- OITAVAS #8: Atômica x Labirinto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 8), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 1), 3, 21, 7.6, 8.2, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 1), 7, 21, 9.6, 8.8, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 1), 1, 21, 8.7, 9.1, 8.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 8), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 2), 3, 20, 8.6, 9.6, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 2), 7, 20, 7.6, 8.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 2), 1, 21, 7.5, 8.2, 6.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'OITAVAS', 8), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 3), 3, 21, 9.1, 8.9, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 3), 7, 21, 9.7, 8.4, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'OITAVAS', 8, 3), 1, 21, 7.2, 8.2, 8.6);
-- QUARTAS #1: Profeta x Zumbi
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 1), 3, 15, 7.4, 7.2, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 1), 7, 15, 7.7, 8.0, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 1), 1, 15, 8.0, 7.7, 8.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 1), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 2), 3, 19, 9.3, 7.8, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 2), 7, 19, 9.3, 10.0, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 2), 1, 19, 8.6, 7.8, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 1), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 3), 3, 19, 8.2, 8.7, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 3), 7, 19, 8.7, 7.2, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 1, 3), 1, 15, 8.4, 4.2, 5.4);
-- QUARTAS #2: Brisa x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 2), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 1), 3, 12, 8.3, 7.2, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 1), 7, 9, 6.7, 6.2, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 1), 1, 12, 7.1, 8.4, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 2), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 2), 3, 12, 8.0, 8.3, 5.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 2), 7, 9, 7.2, 7.3, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 2), 1, 9, 8.1, 7.2, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 2), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 3), 3, 12, 4.0, 4.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 3), 7, 9, 7.9, 8.2, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 2, 3), 1, 9, 9.9, 9.6, 8.5);
-- QUARTAS #3: Rajada x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 3), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 1), 3, 16, 9.7, 7.2, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 1), 7, 16, 8.3, 7.1, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 1), 1, 16, 9.3, 9.3, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 3), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 2), 3, 16, 6.6, 6.8, 4.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 2), 7, 18, 9.5, 7.2, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 2), 1, 18, 7.6, 8.5, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 3), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 3), 3, 16, 8.1, 9.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 3), 7, 16, 8.8, 9.6, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 3, 3), 1, 16, 9.7, 10.0, 9.8);
-- QUARTAS #4: Pólvora x Labirinto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 4), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 1), 3, 4, 8.6, 7.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 1), 7, 21, 8.4, 5.0, 5.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 1), 1, 4, 8.2, 8.2, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 4), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 2), 3, 21, 7.6, 8.6, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 2), 7, 21, 7.8, 8.4, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 2), 1, 4, 7.1, 7.1, 4.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'QUARTAS', 4), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 3), 3, 4, 9.4, 8.6, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 3), 7, 21, 4.1, 7.0, 6.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'QUARTAS', 4, 3), 1, 4, 9.9, 7.0, 9.2);
-- SEMIFINAL #1: Profeta x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'SEMIFINAL', 1), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 1), 3, 19, 6.8, 4.1, 5.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 1), 7, 9, 8.2, 8.6, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 1), 1, 9, 9.1, 7.1, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'SEMIFINAL', 1), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 2), 3, 19, 4.3, 8.5, 4.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 2), 7, 9, 10.0, 8.8, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 1, 2), 1, 9, 7.0, 7.4, 7.4);
-- SEMIFINAL #2: Malandragem x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'SEMIFINAL', 2), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 1), 3, 4, 9.2, 7.4, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 1), 7, 16, 5.7, 5.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 1), 1, 4, 9.2, 7.6, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'SEMIFINAL', 2), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 2), 3, 4, 9.1, 8.9, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 2), 7, 16, 7.1, 6.6, 6.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'SEMIFINAL', 2, 2), 1, 4, 7.5, 7.6, 9.9);
-- FINAL #1: Neblina x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'FINAL', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 1), 3, 9, 7.6, 8.2, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 1), 7, 9, 8.7, 8.8, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 1), 1, 9, 7.8, 7.4, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'FINAL', 1), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 2), 3, 4, 7.6, 9.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 2), 7, 9, 4.2, 7.2, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 2), 1, 4, 8.3, 9.6, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(3, 'FINAL', 1), 3, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 3), 3, 9, 8.3, 4.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 3), 7, 4, 9.6, 7.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(3, 'FINAL', 1, 3), 1, 4, 7.2, 8.0, 8.1);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(3);

-- ============================================== EDIÇÃO 4 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (4, '2025-10-17', 'Escada do ICC Norte - UnB', 200);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 22, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (4, 8, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 1, 21, 14);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 2, 18, 1);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 3, 4, 11);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 4, 9, 7);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 5, 20, 17);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 6, 2, 24);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 7, 16, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (4, 'OITAVAS', 8, 13, 3);
-- OITAVAS #1: Labirinto x Caneta Azul
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 1), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 1), 2, 21, 7.3, 8.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 1), 4, 21, 9.0, 9.5, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 1), 1, 21, 10.0, 7.9, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 1), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 2), 2, 21, 9.2, 7.2, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 2), 4, 21, 9.4, 9.2, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 1, 2), 1, 14, 4.6, 4.8, 5.0);
-- OITAVAS #2: Rajada x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 2), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 1), 2, 1, 7.6, 9.4, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 1), 4, 1, 8.6, 8.5, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 1), 1, 18, 7.2, 5.6, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 2), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 2), 2, 1, 9.0, 7.8, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 2), 4, 18, 5.9, 7.8, 4.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 2, 2), 1, 1, 9.1, 8.8, 9.7);
-- OITAVAS #3: Pólvora x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 3), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 1), 2, 11, 8.2, 7.1, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 1), 4, 11, 9.8, 8.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 1), 1, 11, 7.7, 9.2, 9.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 3), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 2), 2, 4, 7.0, 8.2, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 2), 4, 11, 5.2, 5.0, 4.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 2), 1, 4, 8.4, 9.4, 9.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 3), 3, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 3), 2, 11, 4.0, 7.4, 6.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 3), 4, 4, 7.8, 7.9, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 3, 3), 1, 4, 7.9, 9.4, 9.6);
-- OITAVAS #4: Neblina x Kaneda
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 4), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 1), 2, 9, 9.5, 9.8, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 1), 4, 9, 8.2, 9.0, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 1), 1, 9, 8.0, 8.5, 9.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 4), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 2), 2, 9, 8.5, 8.6, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 2), 4, 9, 9.8, 7.7, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 4, 2), 1, 7, 7.6, 4.2, 6.8);
-- OITAVAS #5: Atômica x Cria do Sol
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 5), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 1), 2, 17, 4.4, 4.0, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 1), 4, 20, 8.6, 9.4, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 1), 1, 20, 7.1, 7.5, 8.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 5), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 2), 2, 20, 9.8, 8.9, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 2), 4, 20, 9.9, 7.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 5, 2), 1, 20, 7.8, 7.6, 8.5);
-- OITAVAS #6: Kaos x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 6), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 1), 2, 2, 9.6, 7.7, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 1), 4, 2, 9.3, 7.8, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 1), 1, 2, 8.2, 7.6, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 6), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 2), 2, 2, 8.8, 7.3, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 2), 4, 24, 5.7, 8.3, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 6, 2), 1, 2, 9.3, 7.9, 8.3);
-- OITAVAS #7: Malandragem x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 7), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 1), 2, 16, 6.9, 7.9, 4.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 1), 4, 19, 9.8, 8.7, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 1), 1, 19, 7.6, 7.2, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 7), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 2), 2, 16, 9.9, 7.5, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 2), 4, 16, 7.7, 7.6, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 2), 1, 16, 7.5, 8.7, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 7), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 3), 2, 16, 8.9, 9.3, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 3), 4, 16, 8.8, 7.2, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 7, 3), 1, 19, 5.5, 8.3, 6.2);
-- OITAVAS #8: Sem Freio x Lua Negra
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 8), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 1), 2, 13, 7.7, 8.0, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 1), 4, 13, 9.4, 9.1, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 1), 1, 13, 7.8, 7.0, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'OITAVAS', 8), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 2), 2, 13, 7.1, 9.7, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 2), 4, 3, 5.6, 6.9, 5.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'OITAVAS', 8, 2), 1, 13, 9.2, 9.8, 7.1);
-- QUARTAS #1: Labirinto x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 1), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 1), 2, 1, 6.4, 8.4, 4.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 1), 4, 21, 9.4, 7.2, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 1), 1, 21, 8.3, 7.8, 9.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 2), 2, 21, 8.8, 9.5, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 2), 4, 21, 9.8, 8.3, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 1, 2), 1, 21, 7.0, 7.2, 8.7);
-- QUARTAS #2: Pólvora x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 2), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 1), 2, 9, 7.9, 7.2, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 1), 4, 4, 5.6, 6.2, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 1), 1, 9, 7.7, 8.9, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 2), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 2), 2, 4, 9.6, 8.8, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 2), 4, 4, 9.8, 9.5, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 2), 1, 4, 8.5, 9.5, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 2), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 3), 2, 9, 7.5, 8.5, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 3), 4, 9, 8.9, 8.9, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 2, 3), 1, 9, 8.7, 9.6, 7.3);
-- QUARTAS #3: Atômica x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 3), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 1), 2, 2, 6.1, 5.2, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 1), 4, 20, 7.0, 8.7, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 1), 1, 20, 8.5, 9.2, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 3), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 2), 2, 2, 9.3, 7.5, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 2), 4, 2, 9.9, 8.3, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 2), 1, 20, 7.6, 5.9, 5.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 3), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 3), 2, 2, 8.5, 8.1, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 3), 4, 2, 9.1, 7.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 3, 3), 1, 2, 8.9, 8.6, 7.4);
-- QUARTAS #4: Malandragem x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 4), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 1), 2, 13, 9.8, 7.7, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 1), 4, 13, 7.8, 8.4, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 1), 1, 13, 9.0, 9.3, 8.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'QUARTAS', 4), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 2), 2, 13, 9.2, 9.6, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 2), 4, 13, 8.6, 9.5, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'QUARTAS', 4, 2), 1, 13, 7.7, 10.0, 7.8);
-- SEMIFINAL #1: Labirinto x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'SEMIFINAL', 1), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 1), 2, 9, 9.8, 7.3, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 1), 4, 21, 7.7, 7.1, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 1), 1, 9, 9.9, 9.2, 10.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'SEMIFINAL', 1), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 2), 2, 9, 8.3, 7.3, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 2), 4, 21, 8.3, 5.3, 5.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 1, 2), 1, 9, 7.9, 7.5, 7.4);
-- SEMIFINAL #2: Kaos x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'SEMIFINAL', 2), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 1), 2, 13, 7.4, 10.0, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 1), 4, 13, 7.1, 7.5, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 1), 1, 13, 8.9, 9.3, 9.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'SEMIFINAL', 2), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 2), 2, 13, 8.5, 8.7, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 2), 4, 2, 5.8, 7.0, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'SEMIFINAL', 2, 2), 1, 13, 8.4, 9.6, 8.9);
-- FINAL #1: Neblina x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'FINAL', 1), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 1), 2, 9, 8.1, 9.3, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 1), 4, 9, 7.6, 9.5, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 1), 1, 9, 9.1, 9.7, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(4, 'FINAL', 1), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 2), 2, 9, 8.5, 7.6, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 2), 4, 9, 7.6, 9.3, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(4, 'FINAL', 1, 2), 1, 9, 8.4, 8.5, 7.8);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(4);

-- ============================================== EDIÇÃO 5 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (5, '2026-03-13', 'Escada do ICC Norte - UnB', 160);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 5, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 8, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (5, 13, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 1, 21, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 2, 2, 7);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 3, 5, 1);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 4, 3, 18);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 5, 15, 17);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 6, 14, 16);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 7, 10, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (5, 'OITAVAS', 8, 4, 6);
-- OITAVAS #1: Labirinto x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 1), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 1), 2, 21, 9.1, 8.1, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 1), 7, 9, 4.1, 8.4, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 1), 1, 21, 8.7, 8.7, 9.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 1), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 2), 2, 9, 8.3, 9.9, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 2), 7, 21, 5.3, 7.5, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 2), 1, 9, 7.8, 8.0, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 1), 3, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 3), 2, 9, 7.6, 8.2, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 3), 7, 9, 9.4, 10.0, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 1, 3), 1, 21, 5.4, 6.1, 4.6);
-- OITAVAS #2: Kaos x Kaneda
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 2), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 1), 2, 7, 8.4, 8.2, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 1), 7, 2, 9.7, 8.5, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 1), 1, 2, 7.5, 8.3, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 2), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 2), 2, 7, 7.8, 8.6, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 2), 7, 7, 9.8, 9.5, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 2), 1, 7, 9.9, 9.5, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 2), 3, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 3), 2, 2, 8.9, 9.1, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 3), 7, 7, 7.6, 5.3, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 2, 3), 1, 2, 7.9, 9.3, 8.0);
-- OITAVAS #3: Dona Rima x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 3), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 1), 2, 5, 7.2, 7.4, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 1), 7, 5, 7.4, 9.4, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 1), 1, 5, 8.9, 8.2, 9.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 3), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 2), 2, 1, 7.5, 9.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 2), 7, 1, 10.0, 8.6, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 2), 1, 5, 8.2, 6.8, 4.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 3), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 3), 2, 1, 7.4, 9.5, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 3), 7, 1, 9.2, 7.9, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 3, 3), 1, 1, 8.0, 9.9, 8.9);
-- OITAVAS #4: Lua Negra x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 4), 1, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 1), 2, 3, 8.4, 7.9, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 1), 7, 3, 9.6, 9.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 1), 1, 18, 4.8, 4.8, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 4), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 2), 2, 18, 7.4, 9.2, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 2), 7, 3, 7.6, 6.3, 6.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 2), 1, 18, 7.7, 8.5, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 4), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 3), 2, 18, 9.1, 7.3, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 3), 7, 18, 7.4, 8.3, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 4, 3), 1, 18, 9.6, 7.9, 9.5);
-- OITAVAS #5: Zumbi x Cria do Sol
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 5), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 1), 2, 15, 7.2, 9.9, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 1), 7, 17, 8.1, 7.6, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 1), 1, 15, 8.9, 7.6, 8.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 5), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 2), 2, 15, 8.4, 9.3, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 2), 7, 15, 8.2, 8.9, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 5, 2), 1, 17, 6.0, 4.1, 5.1);
-- OITAVAS #6: Caneta Azul x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 6), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 1), 2, 14, 7.9, 8.6, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 1), 7, 14, 8.0, 9.3, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 1), 1, 16, 7.6, 6.5, 7.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 6), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 2), 2, 16, 7.7, 9.4, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 2), 7, 16, 9.1, 9.4, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 2), 1, 16, 9.1, 8.4, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 6), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 3), 2, 14, 8.6, 9.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 3), 7, 14, 7.7, 8.3, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 6, 3), 1, 16, 5.5, 6.2, 8.4);
-- OITAVAS #7: Trovão x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 7), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 1), 2, 10, 4.5, 5.3, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 1), 7, 19, 8.5, 8.2, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 1), 1, 19, 9.0, 7.5, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 7), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 2), 2, 19, 10.0, 8.0, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 2), 7, 19, 9.2, 8.1, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 7, 2), 1, 19, 7.5, 8.2, 8.1);
-- OITAVAS #8: Pólvora x Fumaça
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 8), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 1), 2, 6, 8.6, 8.7, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 1), 7, 6, 7.7, 7.5, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 1), 1, 6, 7.1, 9.8, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 8), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 2), 2, 4, 8.5, 9.8, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 2), 7, 6, 4.2, 5.8, 5.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 2), 1, 4, 8.4, 8.2, 9.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'OITAVAS', 8), 3, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 3), 2, 4, 8.5, 8.5, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 3), 7, 4, 9.8, 8.4, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'OITAVAS', 8, 3), 1, 6, 5.9, 4.3, 8.1);
-- QUARTAS #1: Neblina x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 1), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 1), 2, 9, 9.9, 8.1, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 1), 7, 9, 9.0, 7.7, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 1), 1, 9, 7.8, 8.4, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 1), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 2), 2, 9, 8.4, 9.3, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 2), 7, 2, 5.9, 7.0, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 1, 2), 1, 9, 7.6, 9.9, 9.3);
-- QUARTAS #2: Verso Livre x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 2), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 1), 2, 18, 9.5, 9.5, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 1), 7, 1, 4.4, 6.4, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 1), 1, 18, 8.0, 7.0, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 2), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 2), 2, 18, 7.3, 9.0, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 2), 7, 18, 8.4, 9.1, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 2, 2), 1, 18, 9.1, 9.0, 10.0);
-- QUARTAS #3: Zumbi x Caneta Azul
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 3), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 1), 2, 14, 8.1, 9.4, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 1), 7, 15, 8.3, 7.1, 5.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 1), 1, 14, 8.9, 9.2, 9.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 3), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 2), 2, 15, 9.2, 9.5, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 2), 7, 15, 7.3, 7.2, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 2), 1, 15, 8.2, 9.8, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 3), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 3), 2, 15, 9.7, 8.8, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 3), 7, 15, 8.1, 9.0, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 3, 3), 1, 15, 7.2, 7.8, 8.7);
-- QUARTAS #4: Profeta x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 4), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 1), 2, 4, 9.4, 9.8, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 1), 7, 19, 7.1, 8.1, 6.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 1), 1, 4, 8.8, 9.6, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'QUARTAS', 4), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 2), 2, 19, 6.0, 8.3, 6.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 2), 7, 4, 8.9, 9.2, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'QUARTAS', 4, 2), 1, 4, 8.5, 8.7, 8.2);
-- SEMIFINAL #1: Neblina x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'SEMIFINAL', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 1), 2, 9, 7.6, 9.3, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 1), 7, 9, 9.7, 7.8, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 1), 1, 9, 7.4, 7.5, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'SEMIFINAL', 1), 2, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 2), 2, 9, 7.9, 8.0, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 2), 7, 9, 9.6, 7.9, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 1, 2), 1, 18, 7.6, 6.0, 5.8);
-- SEMIFINAL #2: Zumbi x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'SEMIFINAL', 2), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 1), 2, 15, 8.3, 6.7, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 1), 7, 4, 9.1, 8.8, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 1), 1, 4, 9.9, 7.4, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'SEMIFINAL', 2), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 2), 2, 4, 9.3, 7.1, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 2), 7, 4, 8.5, 8.5, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'SEMIFINAL', 2, 2), 1, 4, 7.8, 9.0, 7.4);
-- FINAL #1: Neblina x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'FINAL', 1), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 1), 2, 4, 7.4, 7.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 1), 7, 9, 8.2, 6.8, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 1), 1, 4, 9.3, 7.3, 9.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'FINAL', 1), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 2), 2, 9, 7.6, 7.3, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 2), 7, 9, 9.4, 8.2, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 2), 1, 9, 8.8, 9.4, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(5, 'FINAL', 1), 3, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 3), 2, 9, 4.3, 4.1, 6.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 3), 7, 4, 7.2, 9.7, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(5, 'FINAL', 1, 3), 1, 4, 7.9, 8.5, 8.1);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(5);

-- ============================================== EDIÇÃO 6 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (6, '2026-04-17', 'Escada do ICC Norte - UnB', 170);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 21, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (6, 5, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 1, 12, 2);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 2, 6, 20);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 3, 16, 15);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 4, 24, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 5, 10, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 6, 17, 8);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 7, 14, 23);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (6, 'OITAVAS', 8, 1, 11);
-- OITAVAS #1: Brisa x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 1), 3, 2, 7.2, 8.1, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 1), 2, 2, 9.8, 9.6, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 1), 1, 2, 7.4, 7.7, 9.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 1), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 2), 3, 2, 9.5, 9.8, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 2), 2, 2, 9.1, 8.1, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 1, 2), 1, 12, 4.9, 8.2, 5.8);
-- OITAVAS #2: Fumaça x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 2), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 1), 3, 20, 7.6, 8.2, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 1), 2, 20, 7.1, 7.3, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 1), 1, 20, 7.5, 8.9, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 2), 3, 20, 10.0, 9.8, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 2), 2, 20, 9.5, 9.1, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 2, 2), 1, 20, 8.0, 9.5, 8.5);
-- OITAVAS #3: Malandragem x Zumbi
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 3), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 1), 3, 15, 8.3, 7.2, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 1), 2, 15, 8.3, 9.1, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 1), 1, 15, 7.3, 9.0, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 3), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 2), 3, 15, 4.2, 4.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 2), 2, 16, 9.3, 9.9, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 2), 1, 16, 7.7, 7.4, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 3), 3, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 3), 3, 15, 8.6, 7.3, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 3), 2, 15, 7.5, 7.9, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 3, 3), 1, 15, 10.0, 7.9, 10.0);
-- OITAVAS #4: Estopim x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 4), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 1), 3, 24, 9.8, 9.2, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 1), 2, 24, 7.0, 9.4, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 1), 1, 24, 7.7, 9.1, 8.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 4), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 2), 3, 19, 7.4, 8.8, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 2), 2, 19, 7.6, 8.8, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 2), 1, 24, 4.6, 4.5, 6.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 4), 3, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 3), 3, 24, 9.1, 8.7, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 3), 2, 24, 7.1, 9.1, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 4, 3), 1, 24, 8.4, 7.3, 8.3);
-- OITAVAS #5: Trovão x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 5), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 1), 3, 10, 9.7, 9.6, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 1), 2, 10, 7.9, 8.0, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 1), 1, 10, 9.1, 7.8, 7.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 5), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 2), 3, 10, 7.7, 6.8, 5.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 2), 2, 9, 9.7, 9.6, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 2), 1, 9, 7.7, 10.0, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 5), 3, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 3), 3, 10, 8.5, 7.2, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 3), 2, 9, 6.5, 6.6, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 5, 3), 1, 10, 7.4, 9.8, 7.9);
-- OITAVAS #6: Cria do Sol x Sabotage Jr
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 6), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 1), 3, 8, 9.9, 7.1, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 1), 2, 8, 7.7, 9.7, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 1), 1, 8, 8.7, 9.5, 9.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 6), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 2), 3, 17, 8.2, 7.8, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 2), 2, 17, 7.6, 7.1, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 2), 1, 17, 7.9, 8.1, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 6), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 3), 3, 8, 8.1, 8.1, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 3), 2, 8, 9.3, 7.2, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 6, 3), 1, 8, 7.3, 8.7, 8.3);
-- OITAVAS #7: Caneta Azul x Mandinga
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 7), 1, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 1), 3, 14, 9.2, 8.9, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 1), 2, 14, 7.6, 8.8, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 1), 1, 23, 4.4, 4.4, 4.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 7), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 2), 3, 23, 7.3, 7.7, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 2), 2, 14, 7.9, 9.6, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 7, 2), 1, 14, 8.1, 8.7, 7.7);
-- OITAVAS #8: Verso Livre x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 8), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 1), 3, 11, 7.0, 8.9, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 1), 2, 11, 7.8, 7.8, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 1), 1, 11, 7.3, 8.3, 8.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'OITAVAS', 8), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 2), 3, 1, 5.0, 7.7, 6.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 2), 2, 11, 9.8, 8.1, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'OITAVAS', 8, 2), 1, 11, 9.1, 8.2, 9.0);
-- QUARTAS #1: Kaos x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 1), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 1), 3, 20, 8.7, 8.3, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 1), 2, 20, 7.4, 9.2, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 1), 1, 20, 8.4, 10.0, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 1), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 2), 3, 20, 8.8, 7.1, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 2), 2, 20, 7.7, 9.8, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 1, 2), 1, 20, 7.8, 7.7, 7.5);
-- QUARTAS #2: Zumbi x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 2), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 1), 3, 15, 6.1, 4.9, 6.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 1), 2, 24, 7.8, 7.1, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 1), 1, 24, 9.2, 8.5, 8.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 2), 3, 15, 7.6, 7.8, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 2), 2, 24, 6.1, 4.5, 4.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 2), 1, 15, 9.6, 8.9, 8.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 2), 3, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 3), 3, 24, 7.7, 8.1, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 3), 2, 24, 9.5, 7.9, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 2, 3), 1, 24, 9.0, 8.5, 9.9);
-- QUARTAS #3: Trovão x Sabotage Jr
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 3), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 1), 3, 8, 7.6, 8.1, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 1), 2, 10, 8.1, 7.4, 5.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 1), 1, 8, 8.1, 8.0, 8.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 3), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 2), 3, 10, 7.2, 7.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 2), 2, 10, 8.7, 8.8, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 2), 1, 8, 4.9, 5.8, 6.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 3), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 3), 3, 10, 7.9, 7.4, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 3), 2, 10, 9.4, 8.1, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 3, 3), 1, 10, 9.1, 9.3, 7.8);
-- QUARTAS #4: Caneta Azul x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 4), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 1), 3, 11, 8.5, 7.5, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 1), 2, 14, 6.7, 7.9, 4.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 1), 1, 11, 7.3, 8.6, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'QUARTAS', 4), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 2), 3, 14, 6.8, 6.5, 5.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 2), 2, 11, 8.6, 8.0, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'QUARTAS', 4, 2), 1, 11, 9.3, 9.4, 9.0);
-- SEMIFINAL #1: Atômica x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 1), 3, 24, 8.8, 8.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 1), 2, 24, 9.8, 7.5, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 1), 1, 24, 8.9, 7.6, 7.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 1), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 2), 3, 20, 9.2, 8.4, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 2), 2, 20, 9.8, 7.4, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 2), 1, 20, 10.0, 7.3, 9.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 1), 3, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 3), 3, 20, 9.1, 8.1, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 3), 2, 20, 9.3, 8.3, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 1, 3), 1, 20, 7.1, 8.0, 7.8);
-- SEMIFINAL #2: Trovão x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 2), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 1), 3, 10, 8.9, 7.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 1), 2, 11, 6.5, 4.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 1), 1, 10, 7.6, 8.6, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 2), 3, 11, 9.3, 9.8, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 2), 2, 11, 9.3, 7.6, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 2), 1, 10, 8.4, 6.5, 5.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'SEMIFINAL', 2), 3, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 3), 3, 11, 9.1, 8.6, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 3), 2, 11, 8.3, 7.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'SEMIFINAL', 2, 3), 1, 11, 9.8, 8.7, 7.9);
-- FINAL #1: Atômica x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'FINAL', 1), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 1), 3, 20, 9.0, 8.7, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 1), 2, 20, 7.1, 8.3, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 1), 1, 11, 6.8, 4.4, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(6, 'FINAL', 1), 2, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 2), 3, 11, 4.2, 5.5, 4.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 2), 2, 20, 9.2, 7.5, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(6, 'FINAL', 1, 2), 1, 20, 9.0, 7.5, 7.9);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(6);

-- ============================================== EDIÇÃO 7 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (7, '2026-05-22', 'Escada do ICC Sul - UnB', 210);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 5, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 14, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (7, 9, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 1, 1, 10);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 2, 2, 11);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 3, 16, 23);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 4, 19, 18);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 5, 13, 24);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 6, 8, 22);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 7, 17, 7);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (7, 'OITAVAS', 8, 5, 21);
-- OITAVAS #1: Verso Livre x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 1), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 1), 10, 10, 7.8, 7.7, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 1), 5, 10, 8.0, 7.9, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 1), 1, 10, 7.3, 7.3, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 1), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 2), 10, 1, 9.4, 7.8, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 2), 5, 1, 7.8, 8.6, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 2), 1, 1, 8.9, 7.2, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 1), 3, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 3), 10, 1, 8.9, 9.6, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 3), 5, 10, 6.3, 7.4, 4.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 1, 3), 1, 1, 9.4, 8.4, 8.7);
-- OITAVAS #2: Kaos x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 2), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 1), 10, 2, 6.9, 8.0, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 1), 5, 11, 8.1, 8.3, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 1), 1, 11, 7.1, 7.1, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 2), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 2), 10, 11, 7.3, 7.1, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 2), 5, 11, 8.2, 8.8, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 2, 2), 1, 11, 8.2, 8.0, 8.6);
-- OITAVAS #3: Malandragem x Mandinga
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 3), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 1), 10, 16, 8.5, 9.4, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 1), 5, 16, 7.6, 8.4, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 1), 1, 16, 7.6, 7.3, 7.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 3), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 2), 10, 23, 7.1, 7.2, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 2), 5, 23, 9.5, 9.5, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 2), 1, 23, 9.7, 9.7, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 3), 3, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 3), 10, 23, 9.3, 8.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 3), 5, 23, 8.6, 9.9, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 3, 3), 1, 23, 7.1, 7.5, 9.6);
-- OITAVAS #4: Profeta x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 4), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 1), 10, 19, 6.8, 5.1, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 1), 5, 18, 7.5, 9.7, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 1), 1, 18, 8.4, 9.7, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 4), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 2), 10, 18, 9.5, 8.9, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 2), 5, 18, 8.4, 7.7, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 4, 2), 1, 18, 7.8, 9.2, 7.1);
-- OITAVAS #5: Sem Freio x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 5), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 1), 10, 24, 9.9, 8.8, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 1), 5, 24, 9.8, 8.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 1), 1, 24, 7.5, 9.4, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 5), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 2), 10, 13, 9.5, 9.3, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 2), 5, 13, 9.5, 8.1, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 2), 1, 13, 7.8, 8.9, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 5), 3, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 3), 10, 13, 7.8, 8.9, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 3), 5, 13, 7.0, 9.8, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 5, 3), 1, 13, 9.0, 9.6, 7.1);
-- OITAVAS #6: Sabotage Jr x Faísca
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 6), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 1), 10, 22, 9.0, 7.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 1), 5, 22, 8.6, 9.2, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 1), 1, 22, 7.2, 7.2, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 6), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 2), 10, 8, 6.2, 4.4, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 2), 5, 22, 9.1, 9.5, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 6, 2), 1, 22, 7.8, 9.3, 7.3);
-- OITAVAS #7: Cria do Sol x Kaneda
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 7), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 1), 10, 17, 8.9, 8.6, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 1), 5, 17, 9.5, 7.5, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 1), 1, 17, 9.5, 9.7, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 7), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 2), 10, 7, 7.1, 8.6, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 2), 5, 17, 8.2, 7.0, 4.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 2), 1, 7, 7.5, 9.9, 10.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 7), 3, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 3), 10, 17, 9.6, 8.0, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 3), 5, 7, 5.2, 7.3, 5.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 7, 3), 1, 17, 8.0, 7.3, 9.9);
-- OITAVAS #8: Dona Rima x Labirinto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 8), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 1), 10, 21, 4.6, 5.2, 4.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 1), 5, 5, 7.3, 7.9, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 1), 1, 5, 8.2, 7.6, 9.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 8), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 2), 10, 21, 8.5, 9.7, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 2), 5, 21, 8.4, 9.4, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 2), 1, 21, 7.1, 7.2, 7.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'OITAVAS', 8), 3, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 3), 10, 21, 6.1, 7.0, 4.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 3), 5, 5, 9.6, 9.3, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'OITAVAS', 8, 3), 1, 5, 7.7, 7.1, 7.6);
-- QUARTAS #1: Verso Livre x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 1), 10, 1, 8.3, 7.1, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 1), 5, 11, 5.6, 5.1, 6.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 1), 1, 1, 7.7, 8.7, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 1), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 2), 10, 11, 7.2, 7.6, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 2), 5, 1, 6.0, 5.7, 5.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 2), 1, 11, 7.8, 7.1, 8.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 1), 3, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 3), 10, 1, 7.8, 5.2, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 3), 5, 11, 7.8, 7.2, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 1, 3), 1, 11, 8.1, 9.8, 8.1);
-- QUARTAS #2: Mandinga x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 2), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 1), 10, 18, 8.0, 7.3, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 1), 5, 18, 7.3, 8.3, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 1), 1, 18, 7.4, 9.8, 9.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 2), 2, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 2), 10, 18, 9.7, 7.6, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 2), 5, 18, 9.9, 8.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 2, 2), 1, 18, 7.9, 8.0, 8.7);
-- QUARTAS #3: Sem Freio x Faísca
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 3), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 1), 10, 22, 7.9, 9.9, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 1), 5, 22, 9.4, 8.2, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 1), 1, 22, 7.6, 8.8, 8.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 3), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 2), 10, 13, 7.0, 7.0, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 2), 5, 13, 8.1, 9.5, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 2), 1, 13, 7.3, 8.7, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 3), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 3), 10, 22, 7.8, 4.3, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 3), 5, 13, 9.9, 9.9, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 3, 3), 1, 13, 7.5, 9.8, 8.9);
-- QUARTAS #4: Cria do Sol x Dona Rima
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 4), 1, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 1), 10, 5, 8.7, 8.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 1), 5, 5, 9.2, 9.5, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 1), 1, 17, 7.8, 6.1, 5.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'QUARTAS', 4), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 2), 10, 5, 7.1, 9.6, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 2), 5, 5, 10.0, 9.9, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'QUARTAS', 4, 2), 1, 5, 9.0, 8.1, 8.5);
-- SEMIFINAL #1: Mente Fértil x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'SEMIFINAL', 1), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 1), 10, 11, 8.9, 8.3, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 1), 5, 11, 7.8, 9.7, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 1), 1, 11, 7.4, 7.5, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'SEMIFINAL', 1), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 2), 10, 11, 8.9, 8.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 2), 5, 11, 9.4, 9.7, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 1, 2), 1, 18, 5.1, 7.8, 4.9);
-- SEMIFINAL #2: Sem Freio x Dona Rima
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'SEMIFINAL', 2), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 1), 10, 13, 7.7, 7.8, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 1), 5, 13, 7.9, 7.4, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 1), 1, 5, 5.1, 7.7, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'SEMIFINAL', 2), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 2), 10, 13, 7.1, 9.0, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 2), 5, 13, 9.9, 7.5, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'SEMIFINAL', 2, 2), 1, 13, 7.6, 7.1, 9.8);
-- FINAL #1: Mente Fértil x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'FINAL', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 1), 10, 13, 8.3, 7.9, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 1), 5, 13, 9.3, 9.3, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 1), 1, 11, 7.3, 7.4, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(7, 'FINAL', 1), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 2), 10, 13, 8.3, 7.1, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 2), 5, 13, 8.2, 9.6, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(7, 'FINAL', 1, 2), 1, 13, 7.9, 7.9, 9.8);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(7);

-- ============================================== EDIÇÃO 8 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (8, '2026-08-28', 'Escada do ICC Norte - UnB', 230);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 5, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 12, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (8, 1, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 1, 21, 16);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 2, 22, 10);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 3, 13, 5);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 4, 19, 4);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 5, 2, 3);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 6, 15, 20);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 7, 24, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (8, 'OITAVAS', 8, 6, 11);
-- OITAVAS #1: Labirinto x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 1), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 1), 2, 21, 9.6, 9.0, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 1), 4, 21, 9.0, 9.5, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 1), 1, 16, 5.3, 4.5, 5.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 1), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 2), 2, 21, 7.8, 7.7, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 2), 4, 16, 4.3, 7.1, 5.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 1, 2), 1, 21, 9.1, 9.4, 9.0);
-- OITAVAS #2: Faísca x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 2), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 1), 2, 22, 8.0, 8.6, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 1), 4, 22, 9.1, 9.2, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 1), 1, 22, 8.9, 7.0, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 2), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 2), 2, 22, 4.4, 4.6, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 2), 4, 10, 9.5, 7.4, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 2), 1, 10, 7.8, 8.8, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 2), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 3), 2, 10, 4.0, 7.4, 6.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 3), 4, 22, 7.6, 9.9, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 2, 3), 1, 22, 7.8, 9.4, 7.4);
-- OITAVAS #3: Sem Freio x Dona Rima
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 3), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 1), 2, 13, 10.0, 8.7, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 1), 4, 5, 5.5, 8.0, 5.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 1), 1, 13, 7.8, 8.6, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 3), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 2), 2, 13, 7.6, 9.7, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 2), 4, 13, 9.6, 9.3, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 3, 2), 1, 13, 7.7, 7.6, 8.3);
-- OITAVAS #4: Profeta x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 4), 1, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 1), 2, 4, 8.8, 9.9, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 1), 4, 19, 7.1, 6.7, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 1), 1, 4, 9.8, 8.0, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 4), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 2), 2, 19, 9.5, 7.6, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 2), 4, 19, 8.1, 9.6, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 2), 1, 19, 9.1, 9.2, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 4), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 3), 2, 4, 9.0, 7.4, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 3), 4, 19, 6.5, 7.0, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 4, 3), 1, 4, 8.2, 9.1, 9.7);
-- OITAVAS #5: Kaos x Lua Negra
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 5), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 1), 2, 3, 7.2, 8.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 1), 4, 3, 7.4, 7.1, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 1), 1, 3, 8.3, 9.2, 7.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 5), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 2), 2, 3, 7.0, 8.7, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 2), 4, 3, 7.6, 7.2, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 5, 2), 1, 3, 9.6, 7.7, 9.6);
-- OITAVAS #6: Zumbi x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 6), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 1), 2, 20, 8.5, 8.2, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 1), 4, 15, 4.2, 7.1, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 1), 1, 20, 8.1, 8.2, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 6), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 2), 2, 15, 9.5, 8.6, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 2), 4, 20, 4.0, 6.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 2), 1, 15, 7.4, 9.2, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 6), 3, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 3), 2, 15, 6.8, 6.3, 4.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 3), 4, 20, 9.8, 7.4, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 6, 3), 1, 20, 9.3, 8.3, 9.6);
-- OITAVAS #7: Estopim x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 7), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 1), 2, 9, 7.1, 7.7, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 1), 4, 9, 9.6, 9.8, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 1), 1, 9, 9.0, 7.4, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 7), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 2), 2, 9, 9.7, 9.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 2), 4, 24, 5.3, 4.4, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 7, 2), 1, 9, 9.8, 7.2, 9.3);
-- OITAVAS #8: Fumaça x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 8), 1, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 1), 2, 11, 7.9, 9.2, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 1), 4, 11, 9.9, 9.0, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 1), 1, 11, 7.1, 7.3, 7.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 8), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 2), 2, 6, 8.8, 7.8, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 2), 4, 6, 9.9, 9.2, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 2), 1, 6, 9.2, 7.7, 9.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'OITAVAS', 8), 3, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 3), 2, 11, 8.6, 9.6, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 3), 4, 11, 9.4, 9.9, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'OITAVAS', 8, 3), 1, 6, 6.6, 8.1, 5.3);
-- QUARTAS #1: Labirinto x Faísca
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 1), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 1), 2, 21, 5.5, 5.1, 4.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 1), 4, 22, 8.0, 7.3, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 1), 1, 22, 9.8, 7.2, 9.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 1), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 2), 2, 22, 8.4, 7.9, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 2), 4, 21, 7.4, 7.2, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 2), 1, 21, 8.4, 7.8, 10.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 1), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 3), 2, 21, 7.4, 9.5, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 3), 4, 21, 9.7, 7.4, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 1, 3), 1, 21, 9.3, 8.0, 8.6);
-- QUARTAS #2: Sem Freio x Pólvora
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 2), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 1), 2, 4, 7.7, 9.1, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 1), 4, 4, 9.1, 8.1, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 1), 1, 4, 7.9, 7.4, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 2), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 2), 2, 13, 9.3, 7.4, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 2), 4, 4, 6.2, 8.1, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 2), 1, 13, 8.1, 8.2, 9.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 2), 3, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 3), 2, 13, 9.0, 8.1, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 3), 4, 4, 4.6, 6.3, 6.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 2, 3), 1, 13, 9.6, 9.6, 7.2);
-- QUARTAS #3: Lua Negra x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 3), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 1), 2, 20, 9.4, 9.2, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 1), 4, 3, 5.4, 6.0, 5.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 1), 1, 20, 8.3, 8.1, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 3), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 2), 2, 20, 8.6, 7.6, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 2), 4, 3, 6.7, 6.7, 4.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 3, 2), 1, 20, 9.2, 8.7, 8.9);
-- QUARTAS #4: Neblina x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 4), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 1), 2, 11, 7.3, 8.0, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 1), 4, 11, 7.4, 7.1, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 1), 1, 9, 4.5, 6.4, 5.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'QUARTAS', 4), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 2), 2, 11, 8.3, 9.7, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 2), 4, 11, 9.5, 7.9, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'QUARTAS', 4, 2), 1, 11, 7.6, 8.4, 7.5);
-- SEMIFINAL #1: Labirinto x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'SEMIFINAL', 1), 1, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 1), 2, 21, 9.3, 7.1, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 1), 4, 21, 9.8, 9.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 1), 1, 21, 7.8, 8.3, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'SEMIFINAL', 1), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 2), 2, 21, 9.5, 7.4, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 2), 4, 21, 7.6, 7.2, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 1, 2), 1, 21, 8.2, 7.1, 7.6);
-- SEMIFINAL #2: Atômica x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'SEMIFINAL', 2), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 1), 2, 20, 8.1, 8.5, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 1), 4, 11, 5.2, 6.2, 6.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 1), 1, 20, 8.5, 8.5, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'SEMIFINAL', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 2), 2, 11, 10.0, 7.6, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 2), 4, 11, 8.7, 9.8, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 2), 1, 11, 7.4, 8.1, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'SEMIFINAL', 2), 3, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 3), 2, 11, 9.1, 10.0, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 3), 4, 11, 7.4, 9.4, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'SEMIFINAL', 2, 3), 1, 11, 7.6, 8.2, 9.2);
-- FINAL #1: Labirinto x Mente Fértil
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'FINAL', 1), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 1), 2, 21, 8.4, 8.7, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 1), 4, 21, 8.5, 8.6, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 1), 1, 21, 8.2, 7.0, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'FINAL', 1), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 2), 2, 21, 6.9, 5.7, 6.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 2), 4, 11, 8.3, 8.4, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 2), 1, 11, 9.9, 8.9, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(8, 'FINAL', 1), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 3), 2, 21, 7.4, 8.8, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 3), 4, 11, 4.8, 7.6, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(8, 'FINAL', 1, 3), 1, 21, 7.3, 7.0, 9.0);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(8);

-- ============================================== EDIÇÃO 9 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (9, '2026-09-25', 'Escada do ICC Norte - UnB', 190);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 20, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 11, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (9, 6, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 1, 22, 2);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 2, 10, 7);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 3, 12, 20);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 4, 13, 17);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 5, 8, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 6, 18, 3);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 7, 1, 15);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (9, 'OITAVAS', 8, 19, 23);
-- OITAVAS #1: Faísca x Kaos
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 1), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 1), 4, 22, 7.7, 7.1, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 1), 7, 22, 8.6, 8.5, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 1), 1, 22, 7.4, 7.3, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 1), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 2), 4, 2, 9.5, 9.2, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 2), 7, 2, 9.3, 7.2, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 2), 1, 22, 6.4, 8.2, 6.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 1), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 3), 4, 22, 8.3, 8.4, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 3), 7, 22, 9.4, 9.1, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 1, 3), 1, 22, 8.3, 8.5, 8.2);
-- OITAVAS #2: Trovão x Kaneda
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 2), 1, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 1), 4, 10, 9.5, 9.6, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 1), 7, 7, 4.4, 4.5, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 1), 1, 10, 9.0, 7.4, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 2), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 2), 4, 7, 9.3, 7.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 2), 7, 10, 8.4, 8.3, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 2), 1, 7, 7.4, 8.7, 7.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 2), 3, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 3), 4, 7, 4.7, 5.8, 4.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 3), 7, 10, 7.7, 8.0, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 2, 3), 1, 10, 7.3, 7.2, 8.9);
-- OITAVAS #3: Brisa x Atômica
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 3), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 1), 4, 12, 8.3, 7.6, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 1), 7, 12, 10.0, 9.5, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 1), 1, 12, 7.0, 7.1, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 3), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 2), 4, 12, 7.2, 9.3, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 2), 7, 12, 7.1, 8.9, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 3, 2), 1, 12, 7.8, 7.1, 7.3);
-- OITAVAS #4: Sem Freio x Cria do Sol
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 4), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 1), 4, 13, 9.6, 9.5, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 1), 7, 13, 9.4, 7.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 1), 1, 13, 7.9, 9.6, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 4), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 2), 4, 17, 9.8, 8.3, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 2), 7, 17, 7.9, 8.3, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 2), 1, 13, 4.3, 5.2, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 4), 3, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 3), 4, 13, 7.1, 8.8, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 3), 7, 13, 8.3, 8.4, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 4, 3), 1, 13, 7.5, 8.0, 9.2);
-- OITAVAS #5: Sabotage Jr x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 5), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 1), 4, 9, 7.6, 8.9, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 1), 7, 9, 9.7, 9.8, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 1), 1, 8, 6.1, 8.3, 8.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 5), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 2), 4, 8, 9.7, 7.4, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 2), 7, 9, 8.5, 5.8, 6.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 2), 1, 8, 8.4, 8.3, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 5), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 3), 4, 8, 6.4, 4.1, 6.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 3), 7, 9, 7.2, 8.9, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 5, 3), 1, 9, 7.4, 9.2, 8.6);
-- OITAVAS #6: Rajada x Lua Negra
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 6), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 1), 4, 18, 6.1, 7.9, 5.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 1), 7, 3, 9.7, 9.6, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 1), 1, 3, 9.3, 9.5, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 6), 2, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 2), 4, 18, 9.4, 9.0, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 2), 7, 18, 9.2, 7.6, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 2), 1, 3, 7.9, 7.0, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 6), 3, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 3), 4, 18, 9.0, 8.5, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 3), 7, 18, 7.3, 8.6, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 6, 3), 1, 18, 7.1, 7.5, 7.4);
-- OITAVAS #7: Verso Livre x Zumbi
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 7), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 1), 4, 15, 8.2, 9.1, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 1), 7, 15, 9.5, 7.8, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 1), 1, 15, 8.0, 9.6, 7.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 7), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 2), 4, 15, 9.9, 9.9, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 2), 7, 15, 7.6, 9.2, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 7, 2), 1, 15, 9.0, 9.9, 7.5);
-- OITAVAS #8: Profeta x Mandinga
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 8), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 1), 4, 23, 9.1, 8.3, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 1), 7, 23, 8.8, 8.9, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 1), 1, 23, 9.1, 7.4, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 8), 2, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 2), 4, 19, 10.0, 8.9, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 2), 7, 23, 6.6, 6.6, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 2), 1, 19, 8.9, 9.7, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'OITAVAS', 8), 3, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 3), 4, 23, 7.8, 6.0, 6.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 3), 7, 19, 9.1, 7.4, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'OITAVAS', 8, 3), 1, 19, 8.4, 7.1, 7.3);
-- QUARTAS #1: Faísca x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 1), 1, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 1), 4, 10, 9.4, 7.3, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 1), 7, 10, 7.1, 9.0, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 1), 1, 10, 9.0, 8.9, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 1), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 2), 4, 10, 9.1, 7.2, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 2), 7, 22, 5.1, 4.7, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 1, 2), 1, 10, 8.4, 7.9, 8.5);
-- QUARTAS #2: Brisa x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 2), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 1), 4, 12, 8.2, 9.3, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 1), 7, 12, 8.4, 7.3, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 1), 1, 12, 7.9, 9.9, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 2), 4, 12, 7.3, 7.4, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 2), 7, 12, 8.7, 9.4, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 2, 2), 1, 12, 7.2, 9.4, 8.9);
-- QUARTAS #3: Neblina x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 3), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 1), 4, 9, 9.4, 9.2, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 1), 7, 9, 8.9, 9.4, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 1), 1, 18, 8.3, 7.2, 4.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 3), 2, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 2), 4, 18, 6.5, 5.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 2), 7, 9, 7.0, 9.4, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 3, 2), 1, 9, 7.5, 8.9, 9.0);
-- QUARTAS #4: Zumbi x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 4), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 1), 4, 19, 9.7, 7.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 1), 7, 19, 8.7, 8.9, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 1), 1, 15, 6.8, 5.9, 7.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'QUARTAS', 4), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 2), 4, 19, 8.0, 7.9, 8.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 2), 7, 19, 9.0, 10.0, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'QUARTAS', 4, 2), 1, 19, 8.0, 7.8, 9.6);
-- SEMIFINAL #1: Trovão x Brisa
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'SEMIFINAL', 1), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 1), 4, 10, 5.6, 5.0, 4.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 1), 7, 12, 9.6, 9.7, 9.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 1), 1, 12, 8.0, 7.3, 7.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'SEMIFINAL', 1), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 2), 4, 12, 7.2, 7.3, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 2), 7, 12, 8.9, 7.3, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 1, 2), 1, 10, 4.5, 6.5, 6.9);
-- SEMIFINAL #2: Neblina x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'SEMIFINAL', 2), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 1), 4, 9, 7.6, 8.2, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 1), 7, 9, 7.8, 7.4, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 1), 1, 19, 4.2, 4.4, 6.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'SEMIFINAL', 2), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 2), 4, 9, 8.9, 8.7, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 2), 7, 9, 8.0, 7.0, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'SEMIFINAL', 2, 2), 1, 9, 8.1, 7.4, 8.7);
-- FINAL #1: Brisa x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'FINAL', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 1), 4, 12, 7.8, 7.1, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 1), 7, 12, 7.8, 9.1, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 1), 1, 9, 7.5, 5.1, 5.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'FINAL', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 2), 4, 12, 7.9, 6.9, 4.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 2), 7, 9, 9.8, 8.0, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 2), 1, 9, 9.4, 7.7, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(9, 'FINAL', 1), 3, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 3), 4, 12, 9.1, 7.3, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 3), 7, 12, 9.5, 8.5, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(9, 'FINAL', 1, 3), 1, 12, 9.8, 9.8, 8.6);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(9);

-- ============================================== EDIÇÃO 10 (completa)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (10, '2026-10-30', 'Escada do ICC Norte - UnB - Especial Sangue', 260);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 16, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 2, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 7, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (10, 15, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 1, 4, 23);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 2, 21, 9);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 3, 12, 16);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 4, 19, 13);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 5, 2, 10);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 6, 8, 24);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 7, 11, 1);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (10, 'OITAVAS', 8, 3, 18);
-- OITAVAS #1: Pólvora x Mandinga
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 1), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 1), 4, 4, 7.2, 7.9, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 1), 8, 4, 7.4, 7.9, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 1), 1, 4, 7.2, 7.7, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 1), 2, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 2), 4, 23, 7.6, 7.8, 5.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 2), 8, 4, 7.8, 8.8, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 1, 2), 1, 4, 9.3, 8.5, 8.6);
-- OITAVAS #2: Labirinto x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 2), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 1), 4, 9, 7.5, 7.3, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 1), 8, 9, 9.6, 8.9, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 1), 1, 9, 10.0, 8.4, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 2), 2, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 2), 4, 9, 7.7, 9.7, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 2), 8, 21, 4.1, 4.0, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 2, 2), 1, 9, 9.1, 9.2, 9.8);
-- OITAVAS #3: Brisa x Malandragem
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 3), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 1), 4, 16, 9.5, 7.3, 9.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 1), 8, 16, 9.4, 9.5, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 1), 1, 16, 9.2, 7.7, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 3), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 2), 4, 12, 7.8, 10.0, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 2), 8, 12, 8.4, 8.0, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 2), 1, 12, 8.2, 7.4, 7.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 3), 3, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 3), 4, 16, 7.1, 9.1, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 3), 8, 16, 8.9, 9.5, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 3, 3), 1, 16, 8.0, 9.5, 8.0);
-- OITAVAS #4: Profeta x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 4), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 1), 4, 13, 8.6, 8.5, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 1), 8, 13, 7.4, 8.1, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 1), 1, 13, 7.8, 9.3, 9.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 4), 2, 11);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 2), 4, 13, 8.1, 8.9, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 2), 8, 19, 4.9, 5.6, 6.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 4, 2), 1, 13, 9.2, 7.8, 7.9);
-- OITAVAS #5: Kaos x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 5), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 1), 4, 10, 9.9, 8.2, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 1), 8, 10, 9.9, 7.0, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 1), 1, 2, 4.6, 4.8, 5.8);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 5), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 2), 4, 10, 9.8, 9.2, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 2), 8, 2, 7.2, 8.4, 4.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 5, 2), 1, 10, 8.3, 7.8, 8.6);
-- OITAVAS #6: Sabotage Jr x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 6), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 1), 4, 24, 9.8, 7.7, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 1), 8, 24, 9.8, 8.1, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 1), 1, 8, 8.5, 5.7, 5.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 6), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 2), 4, 8, 9.5, 8.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 2), 8, 24, 7.1, 7.1, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 2), 1, 8, 8.8, 7.3, 9.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 6), 3, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 3), 4, 24, 9.9, 9.6, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 3), 8, 8, 6.0, 6.4, 4.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 6, 3), 1, 24, 9.7, 9.1, 7.6);
-- OITAVAS #7: Mente Fértil x Verso Livre
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 7), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 1), 4, 11, 8.8, 9.6, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 1), 8, 11, 7.9, 9.3, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 1), 1, 11, 9.9, 8.9, 8.2);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 7), 2, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 2), 4, 11, 9.4, 8.3, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 2), 8, 11, 8.5, 8.3, 9.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 7, 2), 1, 1, 5.8, 5.1, 5.2);
-- OITAVAS #8: Lua Negra x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 8), 1, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 1), 4, 3, 8.5, 7.3, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 1), 8, 3, 9.4, 8.2, 9.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 1), 1, 3, 9.2, 9.2, 7.4);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 8), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 2), 4, 18, 9.5, 7.7, 8.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 2), 8, 3, 8.3, 5.6, 4.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 2), 1, 18, 7.9, 8.5, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'OITAVAS', 8), 3, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 3), 4, 3, 5.2, 7.3, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 3), 8, 18, 8.9, 7.9, 7.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'OITAVAS', 8, 3), 1, 18, 9.2, 7.9, 7.1);
-- QUARTAS #1: Pólvora x Neblina
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 1), 4, 4, 7.4, 9.3, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 1), 8, 4, 10.0, 7.8, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 1), 1, 4, 7.8, 9.9, 8.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 1), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 2), 4, 4, 9.7, 8.3, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 2), 8, 9, 6.9, 6.8, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 1, 2), 1, 4, 8.0, 9.4, 8.5);
-- QUARTAS #2: Malandragem x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 2), 1, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 1), 4, 13, 9.8, 9.5, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 1), 8, 16, 8.3, 4.9, 6.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 1), 1, 13, 8.8, 9.3, 9.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 2), 2, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 2), 4, 16, 4.1, 6.8, 5.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 2), 8, 13, 9.5, 7.1, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 2, 2), 1, 13, 9.1, 9.1, 9.1);
-- QUARTAS #3: Trovão x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 3), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 1), 4, 10, 9.7, 8.8, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 1), 8, 10, 7.7, 9.0, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 1), 1, 24, 5.7, 6.1, 7.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 3), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 2), 4, 10, 7.8, 8.2, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 2), 8, 10, 7.4, 8.1, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 3, 2), 1, 10, 9.6, 7.0, 7.4);
-- QUARTAS #4: Mente Fértil x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 4), 1, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 1), 4, 18, 8.0, 7.2, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 1), 8, 18, 7.8, 9.5, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 1), 1, 18, 8.7, 7.4, 9.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'QUARTAS', 4), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 2), 4, 11, 5.7, 6.4, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 2), 8, 18, 7.1, 7.7, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'QUARTAS', 4, 2), 1, 18, 7.7, 9.5, 9.6);
-- SEMIFINAL #1: Pólvora x Sem Freio
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'SEMIFINAL', 1), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 1), 4, 13, 7.1, 9.4, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 1), 8, 13, 9.4, 7.3, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 1), 1, 13, 8.0, 9.2, 9.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'SEMIFINAL', 1), 2, 9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 2), 4, 4, 5.1, 5.9, 5.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 2), 8, 13, 7.1, 8.9, 7.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 1, 2), 1, 13, 9.0, 7.6, 7.2);
-- SEMIFINAL #2: Trovão x Rajada
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'SEMIFINAL', 2), 1, 5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 1), 4, 18, 9.7, 8.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 1), 8, 18, 8.8, 8.3, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 1), 1, 18, 8.3, 8.9, 8.5);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'SEMIFINAL', 2), 2, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 2), 4, 18, 8.3, 7.7, 6.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 2), 8, 10, 8.8, 7.7, 9.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 2), 1, 10, 7.7, 7.1, 9.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'SEMIFINAL', 2), 3, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 3), 4, 18, 4.8, 4.1, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 3), 8, 10, 9.7, 8.6, 7.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'SEMIFINAL', 2, 3), 1, 10, 9.6, 10.0, 9.6);
-- FINAL #1: Sem Freio x Trovão
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'FINAL', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 1), 4, 10, 8.3, 7.4, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 1), 8, 10, 8.5, 7.4, 8.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 1), 1, 10, 7.1, 9.0, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(10, 'FINAL', 1), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 2), 4, 10, 9.5, 7.7, 8.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 2), 8, 10, 9.7, 9.6, 7.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(10, 'FINAL', 1, 2), 1, 10, 7.7, 9.1, 9.6);
-- edição encerrada: distribui os pontos no ranking anual
CALL sp_fechar_edicao(10);

-- ============================================== EDIÇÃO 11 (andamento)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (11, '2026-11-27', 'Escada do ICC Norte - UnB', 220);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 5, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 15, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 8, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 19, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 10, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 17, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (11, 3, FALSE);
-- 1ª fase: oitavas (as próximas fases são criadas pelo trigger trg_avanca_chave)
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 1, 22, 24);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 2, 1, 5);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 3, 4, 14);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 4, 15, 8);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 5, 23, 19);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 6, 10, 13);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 7, 21, 18);
INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2) VALUES (11, 'OITAVAS', 8, 9, 6);
-- OITAVAS #1: Faísca x Estopim
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 1), 1, 10);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 1), 9, 24, 9.6, 8.8, 9.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 1), 6, 24, 8.0, 7.7, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 1), 1, 22, 7.9, 6.6, 7.0);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 1), 2, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 2), 9, 22, 7.1, 8.8, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 2), 6, 22, 7.3, 7.5, 9.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 2), 1, 22, 7.4, 9.8, 7.7);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 1), 3, 14);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 3), 9, 24, 5.8, 5.1, 6.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 3), 6, 22, 7.1, 9.1, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 1, 3), 1, 22, 9.4, 8.9, 7.5);
-- OITAVAS #2: Verso Livre x Dona Rima
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 2), 1, 6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 1), 9, 1, 9.1, 7.7, 7.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 1), 6, 1, 8.4, 8.4, 8.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 1), 1, 5, 8.3, 7.3, 5.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 2), 2, 7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 2), 9, 1, 10.0, 9.8, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 2), 6, 1, 8.3, 7.9, 8.3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 2, 2), 1, 1, 7.6, 8.6, 9.3);
-- OITAVAS #3: Pólvora x Caneta Azul
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 3), 1, 2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 1), 9, 4, 8.4, 9.8, 8.4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 1), 6, 14, 8.5, 5.7, 7.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 1), 1, 4, 7.9, 9.1, 7.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 3), 2, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 2), 9, 4, 6.4, 7.9, 4.8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 2), 6, 14, 8.7, 9.2, 9.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 2), 1, 14, 8.1, 8.7, 8.3);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 3), 3, 4);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 3), 9, 14, 9.4, 8.8, 10.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 3), 6, 4, 7.6, 7.1, 6.2);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 3, 3), 1, 14, 7.9, 8.4, 9.7);
-- OITAVAS #4: Zumbi x Sabotage Jr
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 4), 1, 13);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 1), 9, 8, 6.3, 7.0, 7.5);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 1), 6, 15, 9.9, 8.9, 8.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 1), 1, 15, 9.5, 8.2, 8.9);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 4), 2, 8);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 2), 9, 8, 9.2, 9.5, 7.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 2), 6, 15, 5.3, 8.3, 7.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 2), 1, 8, 8.9, 8.0, 9.6);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 4), 3, 1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 3), 9, 8, 9.3, 8.8, 7.6);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 3), 6, 8, 8.6, 8.0, 9.7);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 4, 3), 1, 8, 8.6, 9.4, 8.0);
-- OITAVAS #5: Mandinga x Profeta
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 5), 1, 15);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 1), 9, 23, 7.6, 9.9, 9.9);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 1), 6, 23, 9.1, 9.5, 8.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 1), 1, 23, 7.4, 8.4, 8.1);
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 5), 2, 12);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 2), 9, 23, 9.6, 9.4, 8.1);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 2), 6, 19, 7.2, 5.8, 4.0);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 5, 2), 1, 23, 7.6, 9.7, 9.5);
-- OITAVAS #6 em andamento: round 1 com apenas 1 voto
INSERT INTO round (id_confronto, numero_round, id_beat) VALUES (pg_temp.conf(11, 'OITAVAS', 6), 1, 3);
INSERT INTO voto_jurado (id_round, id_jurado, id_mc_votado, nota_flow, nota_conteudo, nota_presenca) VALUES (pg_temp.rnd(11, 'OITAVAS', 6, 1), 9, 13, 9.4, 8.3, 9.5);

-- ============================================== EDIÇÃO 12 (inscricoes)
INSERT INTO edicao (numero_edicao, data_realizacao, local_evento, publico_estimado) VALUES (12, '2026-12-11', 'Escada do ICC Norte - UnB - Final de Temporada', NULL);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 4, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 11, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 13, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 22, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 6, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 9, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 17, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 21, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 7, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 14, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 24, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 18, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 23, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 12, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 1, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 3, TRUE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 19, FALSE);
INSERT INTO inscricao (id_edicao, id_mc, status_check_in) VALUES (12, 10, FALSE);

-- ------------------------------------------------------------ Premiações
-- (prêmio da edição 11 ainda sem ganhador: id_mc_ganhador NULL)
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (1, 3, 20, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (1, 6, 20, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (1, 1, 16, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (2, 3, 13, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (2, 5, 13, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (2, 1, 16, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (3, 3, 4, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (3, 10, 4, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (3, 1, 9, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (4, 3, 9, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (4, 4, 9, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (4, 1, 13, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (5, 3, 4, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (5, 1, 4, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (5, 1, 9, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (6, 3, 20, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (6, 1, 20, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (6, 1, 11, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (7, 3, 13, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (7, 2, 13, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (7, 1, 11, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (8, 3, 21, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (8, 2, 21, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (8, 1, 11, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (9, 3, 12, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (9, 9, 12, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (9, 1, 9, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (10, 3, 10, '1º lugar: 4 horas de gravação no Estúdio Beco', 400);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (10, 4, 10, '1º lugar: kit da marca + troféu', 150);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (10, 1, 13, '2º lugar: kit de bottons personalizados Art Bottons', 60);
INSERT INTO premiacao (id_edicao, id_patrocinador, id_mc_ganhador, descricao_premio, valor_estimado) VALUES (11, 2, NULL, '1º lugar: camiseta + boné Escada Wear', 180);

-- ------------------------------------------------------------ Dado binário (BYTEA)
-- cartaz da edição 10 gravado como bytes (decode de hexadecimal -> BYTEA)
UPDATE edicao SET cartaz_divulgacao = decode('89504e470d0a1a0a0000000d494844520000025800000348080200000094a506a400007d1a4944415478daeddd777814d5fec7f1ef6c49af240142492040083d4028d28b022aa0a0a2a062ef8af767bf62c1debd76b0f75e5140419126bdf7de3b0412d293dd9df9fd1158974db23bdb52dfafe73ef721eb96d9b367ce67e6cc39679479f592050080baca40110000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000410800004108000041080000410800004108000041080040ad67aa6e1bf4b15634554afcf8864611b328469110512244c245891543bc28f18aa1891892c5584f946a55029ac8cd5ade7151bd3eb4f94089f4e24bf9bde42bcd134a5827cf6b72559573a07f948e627a5209ab41fbaf7f3778a296bf516c1ebde42209ba4e09a9953b356a6a10fa9d4dc4269a88e48b76e2dfc744b4d37f4489d24e4ced14637731d5af06a7c8ebc5eaf50e2322aac83cb18c92202a37e50c2a1be81ad52547b4c562f9402bba59cbbb5fcb9f2525557b5a3447b3f8fc0e25fcac9433a86c2008bdb15d6cef6845376ab9d3a4c456151b5024da62b1faf826fb44dd29367e4dca1954361084de9f237ea015ddabe51ff2a137c33b8bc45a64efb4f5c1df3e1f81d66e9433a86c2008dddb23b6fbb4fc753e1fca49e576a1945a20168e1e296750d94010faaa40b467b4c2cd95d523715cd40d7ecadd1cd156546e84d7209433a86c20083d502cda8b5ac1297ff46cb83f72148b1f3fe66faeae53cea0b28120f48b2cd1ded38a2ae183e6faf51ac00ab1e6544a7ed7389433a86c20083db6502cdb03dc41ba456cfe1d9b631359205c5da79c41650341e827d302dc29118821610c33a39c41650341e8378bc55214b04e891291850138d0db29b67d953e03a43aa39c416583d4ca25d65caf55a88a14887652b49d625ba2595688d5e66db5de2cb6ce8129b16562c90f4ccaced14aae09f03a8a3508e50c2a1beae25aa30691085122444912c340c57c50d4d7b442ef2ef86dd26c9d15534de9422935572c574b889e13ffeb9490ebc4a7bd6bad581fd70a3c7dd5774a54504deeaaf2b49c21f48b52d9e81aad5a8dc5f09412d6528c5ebcf660607a24b2445b13b0e94159a2ad65ee11e50c2a1b08424721a2dca98478714793a38109c2f962f1e87dc33cbc1b0b57d7296750d940103a6b26c634cf4f0a03d4e3efe924d91b94108f367da9580a987b443983ca0682d0497bcfaf8f1607a0e6ed12db5e4f4e342344e92f668fee435b22b2b0ce77a450cea0b281207416ab289e8f2c52aa7c41de73c46412e9a7985999897206950d0461650bf77710da44e67938d3a8746fe921268f465a6e16db913a3cf7887206950d046139b2358ffb39ebf93b08577ab87260ac28a53dbaa1a274157395dc0ba626a29c41650341588e8d9ef7b0b7f06ad2851feb711f312bff1e459aaa70157ca9d55d559433a86c0461edb74f542fee3298a6f83308f3445bee55174aa9ae62f668c8f5315137495dbcaf27e50c2a1b0842293be0ea6dadd0d3cef52851d2fdba10cf7cb178744eda400cad1c4e4983447a78b83d75f3ea3ae50c2a1b08c2b31c11f5712d7fabe7875183c46cacd22e947e65ae1ff4f57098d922b116d7bdb9479433a86ca8eb41a88ae489b65fd4796279492bbc53cbf3a2533442944b95603f6ed501513d5defb4ece8ea4e628af2a423a550b425756cee11e50c2a1ba42e2cbabd4eac176b3901fd88eb959008bf0e19f57485a466626c5ae6a8c528d24bcc7f4889479fdbdfc3434ea94b0b1f53ceb572ffa5b281ae515f5d204183c49ff54cf37ca651df0a869379da91b24eac27eaccdc23ca19543610847e70a104dde4ef5b7fadf5bce2f6ad2089db8a31ce9353554d64aed495b9479433a86c20087d1226caed4ac84d5edda742fc7a45bdb518eb57f04b29227d98844b3983ca0682d0bfcc22e78af94d257c88f8ff96b15e5cdc76bd08a1a71d295e5cd2af89286750d940107aef5c09ba5c098e0b4ce12cf470b8b341a4b7cbc3c396624cf47053ebc2cdcc286750d940107aef7729b959cb9ba415ec08c041d61c0f27c07614538cbb0b067d3dec4859e0e1b45fa9915d559433a86c2008c5a731606bc47abf96ffba56e8c7fbf11ef57c49243d9d249e76a478b11054cd423983ca0682d06f7138472c0f68f987fc343ad9d34572cd22e7e898ebd9540cc974a450cea0b281200c9083a23ea0e5eff347167a3ab8ab8b98742ec2ebe9f1e32ab19e128d217c9433a86c2008f5763b3cad15e4f856c93689eda88769aaffa6d59e5e51b089ccafa51d299433a86c200803e298a8af6a85e2d30a4c9e5d510f11a59bee3da181185a7b78bbc4dada91423983ca06a96b6b8d7614d3934a98b8bcef52816839a2ed15db76cdb6502c27bc3ab75b23d6c56239c7abe5d64a44167938d3a887983c9ac6d847316fd53cb868bf5b6c7bc4d6ccdf771b96aabec716e50c2a1bbf4e9d0b42b782448244891125490c7d15f37512b2482c1f6a45273d8fc38fb5e21e8ad98bf3e8256229f0f0e3fa797885a08f983f9222cdc3cb1bd729b56a9fa19c6bdf81ac47266af91b2b6b6a39954de81aadb91491de627e438968eef971d33151577975d3134fbb2c223dbf0f70ac281d3c7cc93cb1a875fb76139433a86ca8bbd708234499a484797173a5d99ef7c29f146d9d87f1d9cbabfb007b3acc2c5bb4d5b5e866669433a86c5436a16bd423d1a28c51823fd28a3c7ad54ab1a8126a08f031da4c2999e9e17578af8f6abb2ab5a41a50cea0b251d93823f4587f312b9e5f21dfe7e14588bf2ba5f67b679958f26bcbdc23ca1954362a1b41e8cd496192e785b0c39399433bc4b6bf1adf36d322f24fad987b443983ca46652308bd54cff34238aea9b5e95661b563ee11e50c2a1b958d2014af6fc0ebe94bf4773bd488b51eb68aed90d4ec81669433a86c543682d07b5e74a6eb7fc972b1e6d684cefa9a7e876bca1954362a1b41e8bd4ccf8f9b9480dda8acaaccf57005fd9a7e4338ca1954361084629f0c74c0f3200cd6178539a2ada821137a8e8bbabec6ce3da29c4165a3b21184bedc4bcc9b83bb487d41385f2c36aeff071ee50c2a1b958d20f4fe74f047af7a391a2a86da570b178bb5a866ce3da29c4165a3b21184e25d17c7242dbfc0ab5ad25447b9ed1375a7d4a0634729126d510dec48a19c4165a3b211841e5345e68b658296e7dd4de7434449d1b15af7df35e48a7a4def48a19c4165a3b2096b8d8a8e45d10a453b25da5eb16dd36cff8825cb87ee828e6234eac8da791ece348a10e55325d2bf774f795a2bf0e8c2fe06b11e1735a1e61c1e51ce65ad13ebc55a4e800afc432522aeae762351d908c26a2da07b7e5903752c06bf46ac9e666d4f31f9fd1e62bd14f30acd837d4613992b96cb24b8a6fcf49433a86c5436a16bb4922588a1bb8e3bd47bd11dd14b31fb7d6bbb7bbe1fd6ac8e14ca1954362a1b4158d9c62ac16e6b6181684b3dec420917a55300cece2344e9e8e1db1e12756b0d190e403983ca466523082b5b07310dd4713af88f583cbda4de23005d28a5cef1fcb6643565b95eca1954362a1b4158a96244f98f12aad49c2e14397d95c26c08fc3e2f75b8abaad69733a86c04214e77473ca184c7e95850e688a89b3dec850813253d60a396a24469e7e19be78bb6bcda2fae4f3983ca466523082b4f43313ca78427eb2b2b2fba20ba8929a083776b65470ae50c2a1b958d20ac24fdc4fcb212de545f41958e54966ad385727a9f11b3a7775c5cedf948f1ca443983ca466523082b434b314e52c2ee51422374df7669a3588f79b85a4da8289d033c9b33569434317ab1f84eb5fd69286750d9a86c04a10474898173c4fcb812f6b212ee692fbf179d0f19620a0afc973ac7f3e3d3eabc9a14e50c2a1b958d20f4bf78310c10f33d4ae8274ae4834aa8170774c55ead6fdb4ba98cc57dcef1fcebec157557b59c7b443983ca46656389356f282246119328412211a2448a122d4a7d3134500c8dc5d0528c511edc765efc75c7931051ba8a592a65419c5662dceee13e3047b3a42846a9f97796a19c4165a3b2b90a8879f59229050080d0350a00004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080040a5335104a8dd6c22bbc4b6456cfb35f5b0a859a29e12ad58348b885124589460916051c2458917255e0c718a21419426626822c62ad93d7244db29b69d623baca999a29d10355fb4629162d1349120514245a2c5504f94c66268a2185a8931598c467e69c05bcabc7ac9d56453fe14cbdb5aa1deed163188282226518244cca2848a848a12214a9428d1a2c42b86045112c5d0488c4135eaab957ebb779588fad5f27cddd3efe2a3c94a44a257e5a089ac11eb5ccdb24cac85a279f10e4691c6624816638a626c2bc696810c1b4d6493d8966b9615623d20aaa72f0f15a58b987a2aa6ae620a13a596d55e5a861ad1327046580534119b888858452b3afd40996788888841a4891852c5d851316504a099d0e36fadc4d36ff7b758ae90602aa8779688f54bad68bfe789e2742ab94fd47da22ed02c22122c4a6b31b6558c174b5088ff6a519e687f8a65965672d887ad2d146da158166a16934867318d54823af86fd7ae59b5979601748d96433dd39cfda5598244ba8a79a062ee26a64aabf58745dd7c7adff4c01ccd72b912ac50433d744ab4d7b5c25562f5fb3b178bb64eaceb346b7fc59ce88f46b348b4dfa4e467ada4c0ab13d6725945968b75b9666d21c68b95a05e6236527b691940103a2a11592c96c59a25490c6394e0de62ae84fa3447b378f1aaa3a26e125b3be1d28f07f68a3a49cbcff25fae04ce2ab1bead159e08d8a6ee14db2b5a61bc6268e35b15aa23b597964118355a07ed13f565adf0212dff806fbd677aba32e688452aa5dba48edb27eac49a90821691c95ad1935ac1896abfa975b0f6d232108475ce56b1fd9f9637550258abd68bf5b8b77bd442b116d584939bea205fb467b482bc6a5f5c39a23da6e5cf949ad190d5d9da4bcb4010d62d16918fb5a237b5429b04e862b8457cb886b42400d7ba6aa58fb5a2a3013e84f7dd49d11ed4f2bdb82c5455ea72eda5652008eb9cd96279422bf0fbe19feff5d597bd45ea52a7e86cb1d48873c1c3d53eada9bdb40c0461ddb54eaccf6b05fe3dcafac7e71e0c5ffa4fea8e5fb462adda4fea7f462b3850a37e4a6a2f2d83306ab40e5a25d6b7b4c2ff28a1e2b75161257eb9a23e866943e27abc9fde662a4c946e626aaf989a88a1be28a1a2048b2222c5a2e5889625da4151f76bb61d62db29aa1f2fc37caa156df5aa47b4911832c4d45a313616439c1842443188148b962fda71d10e89ba43b36d14ebfe00b489d45e5a0682b05a735a6dc42652225abe6827453b24ea1ecdb6416c3bc5e6453336572c6dc53844fcb0e244e92867bf8cb11ea304d7829f294036e95b384611b944822f518242cb9b0218264a98280d45da8851147369a5da24d6e59a7585580ff91633ebc4faabe7c32ece11f36825a85579a3e44bb73641a4ad18cf55cc22725cd40562f95bb3f8eba4b386d65e5a06d4dd3342a348a828a1a2c48ba49e69c8b2449b2b96695ac9090f9b860fb4a20e8ac9f716fc6fcda2f96fd66d1ba60d498503fcf43ced2625e4024f5a31a348073175504cd78b1c14758e66992d255ecccdb089bc57bac2896e0dc4304109f568a2588218464bf0282578a5587fd48a7d1f8f533b6a2f2d03a48e5f238c156594044d5122ae5142823cec6afbc0c396abdc8e8bb93a866f2489c1ccb421df1cd2543de57c810fc7f28dc5709512fc811279bf12dac1c39547fe90128fced23a8ae91525dcbbe9d28a4886989e53c21f52c27c69af6b77eda565409d1b2c6316192541af7ad847b752ac6b7c1bd3b551ac7a46f39fa70475d17152be50acd4f78a64ea28e72efee8f9308af416f3534a5843dd754915f9c593a6aaa3981e51c222c4d7554d7a8ae97525e2120936527b69194010966a22861794f0a69e7cd99f7d3bd4d233b85911e923e63e8afb23bf02d1160ba3a5a58291e8ee452b5553cf178945ffd0be06627840090df2d34707895cad04a77a756659776a2f2d03ead6f48928511ef7e4587bad58f77a3beea048b4453a0e1b3b88295694ee62d2732b03a60df974d6a8a9d57c42ba22324109f5fd5cd02f53dcea54eda56540dd9a47182f86db9510fdcf5fe06d0d5ba46f92505fc52c22c1a274d3d107b24eac279836541e3d4dd822b11454fa9254f9a2add5dd8dd65bccd56419e53a587b691950b726d4f7f2a4b959e4fd92b8163d179cce3953cbf5f481f8b2446fed16a92308b3447b512bccafdc2c5c2556fd6337abcf38f8ba597b691908c2ba6594ee16e790a85eacdd704cd48d3ace033a8bc97e2ad3554ce1f481784be760873562bd4dcbfb5e8a2bed9e0f9b35bd39d85a8c49d5634faccbb597968120ac43ba8a2946f7f5002f56039923ba2609f57338d63389f4d4d1077248d4ad3567bde64ad34131ea5fedf34badf8462df73e2dff53ad68a9584f063214f5ff58bd14733529ccba5c7b69198409f57547e95cabbff475266cd76c7d3c6ca4f4dc6c335894ee67977c5fc53c5bc70b676b96d64a8d993f7b9b96e7cbcbdb88f13925dcedd3d2c414241e2cdca289ec10db0eb189562222b1a2a488b185185b28c6966288f3d3a1a126b24f77db945e6d76c3ba5c7b69193823ac5b5a2b7adb9d231e76806c149b9e97742b331eaca398a2751c8dfe2316a60d49997902837c982c9f25da4ab17e27c5cf69053768793768b92f6a857f48c911df06209c14bddd5541224dabc76e48eda5652008eb9066babff5310fbbce74aea5dbb7ccb1a441a497e89a36b4940be3655ca204f9eb60f884688bc432452bba55cb9ba0e57d27c5deadf1afff558dc568a82ea78375bdf6d2321084754882ee6f9ded4923582cda421d17c3c3442977cd887efa7a5ab8305eee0f1a885197fb44fd4a2bbe59cb7b412bdce9e1359853ba1bcab86a307790da4bcb4010d639d1ba9b9e624fde76b1bedb209c232673f9d7ba8cf13a7e8e35623d211a15d7c91809ee1e982b6d9ac862b1dca7e5bfa615e6ea2ef912ddcf8caa1e4148eda5652008a5ae8d9731eb3e94137f2f23d2b782e33b45a48f8ea65c1399275c0e28a7f4ee51423b046cd449e95ac913b43c9dc3f38a3d58f452a929d3076b7deda5652008eb162d004b3fafd7d1fb112d4ac78aeb745ffa407c1022cae34ad808090a5cb06489f6a896bfcdaf43d595eab17039b597968120ac5b54d1bbf255b0ee66ea6f7d93847a8bd94589b71063231dbfc80151b7316d48ca9f0c748312f2ac12de2260cb9595883ca715b85dd42ac88337acfaee2c6a2f2d034158e7e81fc8a07ffdc1b9bef57ed8f5110efd7cd5468caf28e11395b08e81e929cd12ed1d77f7a5d3df50e6568320a4f6d2321084758efea1edb1faca67b3d80ee978cf0431a4b93b53d13942ec1fb150dfc5dd94ac2795b0779588ab94e05431fab70772a558b7bb3cf4d63f04a6ca0738507b691960aa83df7997eede83fafaaabbcefb44f7d17173f326626826c63deeb6304fb46562e92de6ea5cce933dbceb69203410c3a5127ca9129c27da26b16dd6ac5bc5b653d4629fe3e717ade47e25b4e29aa337080f884dadd203526a2f2d03ea62106ed1bd1a72431dcd5989c8427d5716741ed3f5514c7b746ce16ccdd25ba1ba8bfebb3575175377c524223691bd62db26b6ad9a6d93d88e7a35657ead58b58a87bad4138349df05a7129103a256d5a2dbd45e5a06481dec1a554556eabe4b5c4b1dcbf72dd177afbbc66268ae6f04475f7d47736bc49ac5b421af184552c4384c82ee5642df55223e54226e57423aeb382a773af4767102a18824eb1eb0b35a7785f43b6a2f2d03eae219e112b1e81f9e90a6a382eabc3a7d50d48bb51cffeeb773c532ca87653621a7d776310c91a0214ad011513fd78a17ea5eaa6aafa82e86a7a68a51e77a348b35cb454a50759e3e58176a2f2d0367845277a60ffeac95e85e04d2fdbd084e88bab6ea0ee7e768cc9ff5a78662b85f09bd5482fd32e0b38deebb016c11dbbeaab8c938b5979601753108e78a65bbfebbc4e9e888d0798fb100d927ea0ea60df9db5825b881befd224773f5e3771193fec98cdf6bc5525def3e58176a2f2d034158571c11f57d77d3bfc4c3d51ce654f5ac1da60d4900ae2066e8bb64e07a2e7c84289d745f7af8472c9b2abde5a2f6d232a06e0561966893b48202ddd700d2c5e47620df56b11dac8a1e2d47f3c562a516fb5b8ca2f865799141ba07ef69226f6885799538c681da4bcb80ba15847bc4f68096efd1bd342fd6317861763538e6ca136d79ddbe0fd93f6299a2151df56bbb93ade96a1623dce5e53962d67f679f23a2bea81596f86f5ec4175ab18b05b7a8bdb40ca82b415822f2bd14dfafe57b747bd5ae624a77d7a95522b2b07ad4b3d975bb0fa444e40f29b94dcb7b412b5ce78fe109aac8327def93e0ee8cd028e2d170d075627d5a2bc8f7f9bc70a958ffa3e5fd20c5366a2f2d03a40e4f9f3821da1c2999ae95783aa52648e4462544475b63c9976a315967b558b3458ba91e77f391aa9b04b6582c8b354b23310c50ccfdc5dcc0db83bc4fb5229d8d63531d63e8cf97a03fa4e480eed6769d58efd5f22728a16dbd5a377c9558bfd78a37bbbbdc58976b2f2d036a6710aa2225a2e58b7652b443a2eed26c1bc4b64b6cde55c61b95103d0b83559f6bd136917962b988694322227248d4afb4e2afa4b88518bb89a98b626a2146a3ee26f213ad6881bec3f930519aeaa82746919b9490c7b502f164ecc6442dbf97982f56825ae98bc3e3a2fe23d6d99adec4ad23b597968196a13607e16d5a5e80de79809887e8a8372745abc24942e52e69585533b203fd33c588f28912e9c50b778a6da7d8bed18a83454915633331242bc606a2c489214a9460514c22c5a2158a1c1175afd8566bd69562d5ffa376d5bd124d27318d90a0df3cb969aa26b2502c0b354b63316488a9b5626c2cc63851424431889488962b5aa6680745dda9d9368ad5a36988b5b8f6d232d488968120acd6ba88e9ce8a975196b3661d95a8faeeb9fa9e1291e0c385d8f96279552b141d4b9cec145be06ec257a3158bb65eacebfd7dd3d57e9e2ce778ad12b24db36df57c82c441510ffafb9685d45e5a0608b7612a5747313da48499fc3a47a78398127c2be19e620ed5d7c5cfb4a1cad4440c199e1c441a45262a614daac7ee46eda5650041588e73c5fcb812a6b30761bbd8745e8919e4f31af04122bdf435b80bc4c24a1295e66a25c4d3110851a23ca18437acea3d8eda4bcb0082b09cfa74831272a7126af4f7a0e410517afaa3e779a0be7d2647b4e5c20cdacad05fcc3dbcfa65e3447951094fabd27e2a6a2f2d0308c2b3b413e36b4ac4084f46555944fed137aab0979842fc3170b99dee5e94bf596937f05a8bf10e7d978b2a3a2f7c4a091f524503f9a8bdb40c2008ffd5428c0f29614f2be18d3c2c816562d1b90ed6203fdd1b5311e9afef3e642bc59ac37dc824b0978b26e9ee28ab8859e47625e45125ac5ea54ff0a2f6d2328020941051fa8af93125ec1525bca7873762f5e8ca738218daf96f44aece3e90d2694375ad067715d3354a48cb00f7371a45ae90e0494a58a89fd2abab98de5122c629c1618189c31662bc47094d3dbb58a8bdb40c90ba397dc228d2548c6962eca818bb8a29d88776274b349d37131f28663f366f8dc5d04a8c7a6e13335bb38ca863d386a245192541a394a063a22e12eb62cdb25d6caa5feb4f2f318f538213fd7dd41822ca18093e5f09fa534a66699623fe582ed528d2594c2395a08e65766d6a2f2d0381570b83501131889844318b048b122a122a4a842851a2c48812af1812c4d0480c8dc4e0af2f394f2caa5f8fd43c3af4dbaed9f42c22bc5b6ccdebe4b4a1fa62b858822e56828a44db22b64d9a6da358b78badc4dbdad54a8c3d14d340090a681f66a428a325789412bc496ccb34cb4ab11ef03c114344e92ca69e8a29434ce1156c6ddda9bdb40cb40c1ed79979f5922905d456369123a21e16f590a88734f588a8b9a2158a56245a9148a168a52d66b0489428d1a234144323c59022c65431864bd52cd2784ab4d265710e6b6aa66899a2e68b562252229a2212264ab82861a2448b922c86668ab199189b8881160e200801001006cb000040100200401002004010020040100200401002004010020040100200401002004010020040100200084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200002a81121b1b4b290000382304008020040080200400802004008020040080200400802004008020040080200400802004008020040080200400802004008020040080200400802004008020040080200400a09a536af1778b8d8de5070600b8661291f1e3c7d7be2ff6d9679ff1eb020084ae510000084200000842000008420000084200000842000008420000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080040f564a20810208de295ff8c350eec6a4888514ee4684b376adfcfb6cd59a13a3ded8389e661e79c3e20eb7563c9be231a45078020448dd72e45f9e619736ca452fa67837acac8becac8be8635dbb487dfb1acdbf16fdaa53553ecffceca250501085da3a8f1cc2679f7bfffa6a0a3f45465daff825ebacb949aa44486cb7fae30364b3cfdb4ec5cc9cda7f0007046889a6f781f833ddeca39f85264ec50e3d8a146a7c7e7af51293a009c11a23618d0e5df7ab564839a714d498feb4a5efec29a53f1099f4d95293f5a293a0004216a83a486ff9e0e4e9c6c3d72423b785c7bed1b5bbf5b4abe9e6553cbbb0e38e97dabe385430010ba46517345479c0e428b55b6edfb37de32b3b5fbdfb07e30d576dd7063bfce86c478a5b058566f55dff9d1b6702dfda2000842d416836e2f71f15fb7eed51e7a9b5e500042d72800000421000042d728022f2e5ae9d646e9d8ca909aac348a571ad693b050252448ac36c9cdd74ee5cbb193daa6ddda869ddadaedeaf6fdb567dc4a6498746f67e8d4cad0a699d2b8be921877fa8babaa14164b769e76e8b8b6f788b67e87b66a8bba7ea7a6316447242a5c067635f4ec60484d52921b2a51e14a48b014154b4ebeb6f788b675afb678bd3a7795cabc4fd40e8a888c1f3fbecab7e3c9b1ff244415f8f73ddffdd9f6d487155e8b5af87e5072c573dd4444d344d54455a5d822c5255a7ea1e4164856ae96992d8732b57d47b41dfbb58dbbfdd316b8de98190bd59b9fb3781903e172d960e3c8be862e690683a2f755bb0f69bf2f527f5b605bbfd3a75898f15a50c796ee3fb5f74d257b0ffb397f4c4639bf9761cc60639f748359f7f1deb193da8c45ea67336c8e637caa4a428c929eaaa4a71ad25b2be9ad0cd111153e73d36e6dc85d257ef9d0564d95bb2f379ddfcb101ce4e699452532fd1fdbebdfda761de4d8019c11d6d66304458c8a180d62364944a81217fdefa18363586eddabfdb55cfd694eb5683a1dc5462a132e375e39cc1816e2f16b9b37526ebfd478fba5c6a51bd4b77e286781509d4daa9e1414914b07195ff9d26fc3670c8a5c36d878ef55c646f18aa7afad5f4fb976b8f1dae1c6392bd4a73eb256f26f1a1e221d5a1a3ab756d2530de9a94ae304a5323f3d3848fe7b8de9ba1146a3be0b26214172c920e345fd8deffd627be973ab85f14f2008eb6c58a63553d29a19efbcccb86a8bfada37b6bf57548b690063871a1fbbde1419eeebfbf4686fe8d1def0c267d637bfb379fadacb061b753ef392418657bf12bff449364b54debadf9c9eea6b840ccc30f4eb1234e547db4b5f58adb64afad5deb8cf3cb467d55cb6af5f4ff97c92b95d8ae2c599f7ed97187b77348c9f6439718a5343088365eab42e6986cf26997f78deecbac7b512ce2a3e78c4fcd25d7e4841bbd060c58bd3b2d103f5d6aea4064af7767ea88a437b1a66be19e47b0a96321ae48ecb8c3fbd608e8b566a77d5ad5f4ff9e5256f52d0ae532be5e7176b7f418120842e3ddb1bfe7a2be8d241c62af9f48458e5c7178286f5acfa9fb54fbaa1619c07cde2a5837cdde631e71adf7bd81c1e227e3fbef9e5257325f75256a69020f9ec717352035fbf604a63e593c74c66fa98401042444283e5b57b4cf75e59d94d424ca47cfb8cb97d8b6ad1647b1a6cc3fb184382bcffb8213d0c2f4d301903539d9b37523e7fc21c155e3babebc4eb4cfeaa339d5b1beebf9a2404418833fe6facf1814a6c144c46f9e851736a52b548c1f01039bf97d1d3490ef6dbf37aaa6513e5ed07ccc640d6e5d424e5edfbcdb5af96766ca55c3bdcd52fb5efa8f6e05bd65e3794b4185ddceb869207dfb2ee3beaea42e0ada38d8e37980484c13275dc84cb8d078f6b5ffe5119632deebbcad4bdadae28c82f9205abd5bf57a8eb76a8274ec989535a7090d48b52e2a295f629ca391d0c3d3b2809313eb56517f63186067b711269fc659eeac511c01bf79af57cdcb193da6fffa8b396aafb8f6847b3b4d060a91fab74686918dec730b08bc164723f7ce6eaf38d9fff6eab4d55f491eb4c4ac53ff5daedda958f9564e7fe1b8a5ffe619bb150fdf2297345e3810d8a3c7cad69fc240bbb3f08423f5bbdabc17b7f76f2e8259f7df6596c6cacd79fe83875cfa048548444472871d14a7aaad235cdd0375da917a52b2a9ebcd9b47aabba69776047d3b56daedc7ea9fb33308b553e9f617bed1bdbc99cb3b6a7c422b9f9dadec3daaa2df2d90c9ba248af8e866b2e300eebe5c1d443df2ff8f5ed6ca85f4f3976d2b3b21a37d4d8b1959badb4a9f2fe2fb697bfb01639ccb52b2e91ec5c6ddb3edb8f7fdbd29a292fdd65eadcdacd66fff75ad36fffd8ecc1106899d9dadaeddadaedeaea6ddaa93cf9f5653f9f927668a1f4ea58e1572e2e91db5eb094fdb259b9da1d2f5afe7e27a8a2cb8183320ca9494a759b4d047046e8135593ec5cc9ce3d1d151ffd6a0b0e92d1038db78e32b668a2b89d9bf5d204f3f07b4a02ba5ec913379bdc265666b676cd1396b5dbdd6f87a6c9c2b5eac2b56a6a92f2e8f5a681199ea55ae304e59c0e15bea4a0482a9ad76834c8e80186293fd93c1ae8f17fe38c6e53f0f6172cd317ba3ad7dcb2471bf580e5bd87cd437a185cafb772c7a5a6673e0ed48cb9fc426de90675f5366dcd3675ed766dbf432764b3000c451e7fa1aba2fbe20fdbbe235a45eb2d7c35d3764dc52fbffa7ce3a3ef32af10c235c2daacb844be9e691b32a1444f4759a756ca2503033888b46b9ac145f0943a7242bbe87e5d29e868db3eedea49969b9fb31ccff6e085970c32b8e86d7be90b6b7189abde518fb6f0e2fe46b7bdb813275b5da76029ab4d6e7ddeb262b39b675e39cc9b5e5f9d26bc62bde421cbd31f59a7fda3ee3faa05faa2b2eb8bb23fcd7155b75d77625fd0db551d0008c25a1587ff7ddbfaf87bee8f7cf5f45b7aedfa9146b767b477bd6cf57a0db3190bd58f7ff3e02ccd45ea5badf2fd6cdb9c9515b6a169cd148f66b35d39cc4d055eba41fd42f755bd128b3cf0a69be9f351e132a2afb116d4deae6d0cb1911516756ebeb8be4ff2aa2d6a617185ffb5413dbd8b0a0104616df0e1af36b7e785a9494acff686004dd570dd9b27221f4cb52d5eaf56daaa022eba8be7ad56b373e5d7f936bfac47d3a09e929eeae6bb3ffebed5d393e0af66baf935bd1edd5aadf468e72aa836ec525d77e6db54d9b45b75f9feb42d2008eb9227deb71ecf7273be7561ef801475ffce06d73d7516ab4cfed1564da60ffeba4015913f97a9054552716fa7c1a42f0a0765b8e97f5bbf53dbe0f9a2e1dfcc72535c7dd3dd0f31adfebab81c19b4e380fb72dbe9f2395dd2685b4010d6254525f2f60f36b783ef03f1d1dddd9d68feb6c0e636a4fdc56c929115771b1697c8ccc53611292c96bf96577832111fa3f4ef62d0d794bbe97cfb798e374700eb7668aeef42151a2c69c935bedfcff594d383c7dcd79983c7bd7f7f8020ac85befdd36653dd2c06ad73c68547dcaeab396b69e52d027e5e0f434c6485fff5ef156a5ee19953437ff48eb66fe9a6f62ed9e8e5775fe6ee851d5ad6ec1dc76c92262ed7543b9ee5fe4d5c1f60354b54182f0361fa841f754e393af996591ebd24d110f1ded4cadbc2dc02d9b053ebe472425b9be6cac2b57e3e396be96efec6f24d5a25f68bba0ab0a90ee1f7f70a35b74022c3a4a2f5d2a2c22527dffd8d26c4e545acad7bbdfcee6ee77d366b58b3dbf88418c5f57c9bec3cf74577cae57382cc121ba938cd58053823ace596ba3b8d68e2ef859b4383c5f559e69113dad19395d412d58b52067575357d70b64377688945662db1b96843dd8ecc8c0cab30474bed3dac157b7babda2dee12b4510d5f833b3ed6ed8c46d1b344919b4f89a155004158c71cc9d4dcddecc6dfcd99bb2974c7b32befeb5f3cc0d51092594b9d47db970e9c910a7b47ddd4cc5877fdccd9b9de1f019c72773e542faa66d7d5c83037a5e7626a845d51b1af9f0248f5e91afdecb3cfaa7c3bee1f9e9010e5e7e9595959592ebbce12448c154f292bc9caf22c46f61f0915897679d0519c9595ebc5c6b83823f4b14197caea172d7b51b0742a4545d71433da1892131517731fdddeaa22b7d0fbef9257e0e60921c1357bb70f72b7589b4dd5f42c41e0e3a700d52808c78c1953e5db1111b15ca4d08f6fd8be7dfb316392bcfec4264d9a8c1933c4a34fecd4225364938b27746cdf7acc98143f7efd60b31f3ab8c44f43105d4ca0cec997b293e8ad56f97db16dec10a38b647de54babd7df5dcf398dd7e5166caed9e73a66a3fb650545c7527c6e8290051c21748d4a5dbb0da19b23648bcdcfa55dec6e89fff0d0ca3a1d7439cef3f7c5368bb5dca91daad74bb5b9fdeebe2c841616e2b6e46bf618108bbb93393d8badbb1d145ac26aa32008eb9a88108bbbd6d3cfa5edf6224d7444659cb81814193dc0e53cfaf9e507dec2b56a66c5ab98263550ba57bc3a4991bb8130913e1c044486bb9f395ab383d0e276255245cf1c0cb74bd6010461dd522fd24d2e65e7fbf9ca52e629cddd28f9caf8e27dd20d0de32a6c374fe6680bd7aa15cd7098b148f56e9d9a2c77e3f27d390870fbda93a76a765dcd29d07c3f9f76fb9cdc02e64e409847e8372b76c4bf3dbd6d35dfc8d68dddb48e2772fc1c8405459295abb9583ab9619ce2c51dfe3ce57afefbf485aa8b5115bfce57c75f50e1cb87f7313e3ac55aeee9576e81b898892822c9894a7090783783a2b5bb55510e1dafd94dfc896c3f74aa87b97bce891a7eb800ce08e199f0106bd3f83cd7cfd99f19eef7cfddb1df4d8bdcad8d12e02fee6611eaa92eefd7b36ca3ea62a6636498ab37777d3f0d93515a7bbb109adb3b60ec3d52b383f05896e67a388c8ba3ab7f9fe3f2bcd962757fd60e704658ab0c687fd8f5d881a3d9a17945fe1f4ebe669bd6cde5a9f2901e063d77e3f3da857ddcdc9fef87e7cd3ececaa8e8d677eb77aaed5b185ddf0061dd766f961bedd6d6cd01e2fa1d6a8daeae16ab1c38a62555bcca9a9e39aff5ebb9aaf1bb0f692a3908ce08eb8e60b36d589703ae9fb36e4f3da98ae56c46f63326c42a81ec170d6c15eadbd9505183bb6aab9b8676d4006f66a67668a1b85e30bab0d8fdd233d5dff67d9a8fab20354e70f9fefb8941108475c955037644845adc5ee60cc447cf5fadba1ec16836c9ada3037523d9c60981bacfa29dd150e190d4392bdc1c04746ca9b46deef141c0e5e7b929ae056b544bcd9f18b06aababd24b69e2bedc5a3675f5d3afdcacd2328020ac2b2ec8d8dfa7ed51d7cf3978227cdbc1e8407c7a4191fbfb4bdc74b1314071e57aaa9f0478cd9a2327b435dbdc9c763c71b3679dffad9a2a570d7313843317d786267ee9065745d7be85c168707380e5fa5e54cb3611842008eb8020937addb9db2eebbddbed3367ac6812b8cdf8f8379bdb797e6fdd6f4a4ef432b2ceef65b86e84d18b65d5fc25ad99d2be45f91bffe51f6ebefb391d0ce3861af5df9ce8f93b4dae6fba9b9b2fbffd63ab05b577c566353b575c8c81ea94eaaa71e8decee06205b56327b5b5dbe91a054158db23704087c34f5db9b25fbb236e9fbcfb68e4e22d0d02b731cb37a94b37b839fa6e18a74c7dc9dcb195e2e9e9d1a78f9bdf7fd89c50deeade5dd20c298d95aa5dc8f4e7b9361753f24b3d7bbb69584f839e3ed8771e30f768e7e6995fceb41514d5863a6cb5c9ef8b5d25baeb451246b9fcafd317a91a390882b0365114090fb6264417b54ccc392ffde06de76f7ef58625d70cda5e3fa650c75a56868fff4a0d749bf0f8fb56b723f4e26394a92f054dbac9a467647c8f7686c90f9a67bf1334b89bc18bd9ee7e77717f83c958fe0a2ffffbdae66e911499f25ff3c3d79a5cacd39d9aa4fcf4a2f9fc5e6ebe516ebebcf57ded5937ecf319ae8a6edc506345777c4c4d525c7706b87e6740983ee1858c96991fdf3ddf8b173efc59c6e1acb0cafc44275fcd6d1188e9834e36ecd4a6fc64bbfd12a3dbaebf1b2f328e1d6a9cbf4afd7b85ba6e879a992d2773b49020898d52ea4549bb14c339ed0d3d3b282e568ab1bfd5c8bec64aab00f131ca80ae86bf96a9e5f68e5e7e9ed1c592dfa55978fba5c64b06197e9dafce5aaaee3faa1dcbd24282a4413da5434bc385bd0d83330c261dbbc2739f5a5d7427faeec68b8c936ef266976cdb5c3930adc2592cddae2d395cde3dc2d6edd016af57cfe960a8e8de11ef3c68bef2514bd6d937b48a8f51de7ec06caaf8c79fb342ddb68ff3411084101191df9625cddd9058399ff5e2e7d61eed94ae69063d53e0cfef65707bf6e3da793d0c15dd41a9d4d8472c0bd6a81e2d58baf4e3a0c478c545ef68b94168b5c984972dbfbf1ee476c5af06f5949b2e36de74b197f93d6785fa59ad3bd179fa23ebb457832a1af1d4b1a532fd35f3dbdfdbe6af568f65690d6295fe5d0c778e3136ae787285aac9339fb0d83684ae5188884c5d9afcd3e26695f67156ab5cfb84b5d2266fb9ee193b9c59e1faa22e1ad09fe7aaae570688aae0d47ac701ed8e172d019dbebd6d9f76c74bb5700de9b5dbb54fa6b94af7a406ca0b779a167f18b4f3a7e0451f063d7787a9b1cb2986537eb26dd9c3e92008c23aafd8627c6f66da2f4b922bf973b372b52b265a3607be19aa17a50ceaeaaae6fc3847f522967ef8dbe6fa2eaf23fb5598beb396aaf7bd6eb50566c4feee43dad58f5b72f26b67757de663eb869dfea933abb7aa2f7dcee92008c23a6fd3fe9847bfe8ba784bfd2af9f4a327b5d10f9494db85e847170f707345ed87d936efcebad6edd0bcbb1985887cf797ed96672df9fe1ed2b97aab3aea01cbc1e3b5f62ca7a844c63f61d97f54f3fd70e1da27ad16721004615db6fd50d42b3f7778e9a78ec77342aa7033720be4da272d0fbd6dcd2df0db7b16166bfafb45576f55771cf0b255fdd1e54961461b433397b321ff58a20e9b50e2af196c3655def9d136ea418bdb191a35ddb193da45f75b36eef2fe6baedbae8d7ac072e2149da22008eb1e4d937dc723a62e4d7ef8b38c67bf4fdfb02fb69a6cd817bfdbfadc54f2d1af361f6f21bb74a33a7e92e5cdef6c8e43e75d0fd1fc7eb6f7e7a3bfcc7375cf2611b974b0d1ed79c9887b4aee7fc35aee3849fde6ad5287dc55f2ecc7566bdd38c53976521b795fc987bfda3cedd3b6a932e527dbc50f94d4fac30508a346eb68ce89a8aa62b5192c564391c5585862cc2d349fca0fcaca0b3e7e2ae45056d8bee3114525c6eab9f1274e698fbd677df94beb98738d23fb1ad25b1b0cbaa7bfef3baacd58a8febac0b6aeccd995eb28b258e5d705365fb679ee4af5dcee151e9f5d32d0f0ca97e27ab2b6aac9d7b36cdfcfb65dd0cb30e65c63ef4e06b3ee6a7e3c4b9bb148fd6c866debde3ad7ac1797c8e3ef59bffcc336618ce982deae168eb13f7ffa42dbebdfda761e200251b329223266cc180aa27afaeebbef626363fd3515af5b5ba5532b43aba64ae30425a9a1e23808b3b844566f5337efd636eed2d66c576bd3c0bfc830e9d1de909e6a486ba63449501ac649588812122caa4d0a8be554be76f0b8b6ef88b66e87b6728bba7e87c6922822121d2103330c3ddb195a272bc90d95c8f0d37739cec9d7f61dd1b6eed516af57ff5ea9e6e653542008517382b0ac36cd94df5f0f2a9d19bd69b736e2de92e2128a1c80708d1075c5e63dffce216bdb5cf9cf15f49303200851c7bcf3a3cd3e38e5b6d1c67217d706008210528bc70aee3b72fa9a98c9e4e69602004010a2b689899426f5ff3d0b6c9bc219210061fa046aa797ee32d95499bb52dd7e403b745c0b0e924e2d0d0f5e63721c254f0c022008516bc5462bc37a1aae3adfd52cc03a38790e00e81a953ab43a804bf945f2e31c9572024010a2d6ae06e7425ea1dcfe82e5e849ce0801085da3a89dee79ddf2e3df86be9d0d1d5b2a09b14a428ca228722a4fdb79509bbf5afd7aa67a9cb522011084a8c572f3e58f25ea1f4be8fc0400a16b140000821000008210004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020050dd99aaf6e3dbb66dfbf8e38feb7cb2c562b9eaaaabcafd4f9191917dfaf4e9d0a143525252646464505090c562c9cfcf3f79f2e4b163c7f6efdfbf73e7ce6ddbb6151616eaff74abd55a5858989999b973e7ce65cb96ad5bb74ed3b4006dbf5d9b366d3a74e8909696161f1f1f1919f9e5975fe6e5e51d397264d3a64dfffcf3cf1f7ffc71e4c811c7e7f7e9d3e7d75f7f757ce4eebbeffefcf3cf2bfcbd4da64d9b36c5c7c73b3ddebd7bf71d3b7654f42a4f3fc50bf5ead5bbecb2cbfaf7efdfae5dbb7af5ea8584841417179f3a75eaf0e1c37bf6ecd9bc79f3ead5ab972f5f9e9b9bebaa36fbe9db89c895575ef9fbefbf977df2c993271dffbcf5d65bbffbee3b179bd4b973e7010306f4e8d1a3458b16313131d1d1d1168b252f2fefc081033b76ec58b162c582050bb66cd9e275990707071f3e7cd8f1912fbef862c28409aebf5d458a8b8b13131369164110d63ce79e7bee55575d151a1aead440040707d7ab57af65cb96f69d7cfcf8f11e148dc9141919191919d9bc79f373cf3d77dfbe7defbcf3ceeeddbb03f42d7af6ec79c92597242525393d1e1313131313939696367af4e8975e7a69dab469b7df7ebb53a2eb77de79e795cd0911b9e28a2b9e7efae9aafa05afbdf6da279f7c322222c2f1c1b0b0b0b0b0b0c4c4c42e5dba943e525858d8b871e3caf9768f3cf2c8cc99335555f5fa4b0d1d3af49e7beee9d6ad5bd97a151a1a9a9090d0b973e7cb2ebb4c44366fdefcdc73cf4d9b368df60810ba46bd3062c4889b6ebac92905cbffaa069fbe6c5252d2a44993525353fdfe15828383efb8e38efffbbfff2b9b824e8c46e345175d141919e9f5675d71c515e53e3e66cc184551aae417bcf3ce3b5f7df555a714f4ee17f4e3b76bd3a6cda5975eeadd370a0d0d7dedb5d7befefaebb22958d1670d193284c6082008bdd1b061c38adabe40080909b9f3ce3bcd66b33f4fc94da6871e7aa85fbf7e95b0fd3131311535b84d9a34e9dbb76fe5ff822929298f3cf248f5fc76fffdef7fbdf8adcd66f3975f7ee951df0300a9f2ae51d71739026ac080014ed7d86ebae9a60f3ef840e7cb9f7efa6993e9dfde5d9bcdf6c4134f7cfffdf77bf6ec5155b57efdfae9e9e903060c1833664cd3a64d555575faa62e3edd64322525258d1b37ee91471e090e0eb63fa1418306252525df7fffbd5fb65f443ef8e083b66ddb3a3db874e9d2b7de7a6bfefcf9478f1e0d0a0a4a4c4c3ce79c73468d1a357cf870a3d178ead4a9acacacd26796bd6656505060ffaf654f981cbf8b9351a3464d9d3ab5dcffe4d1a7942b3636b6dcc7c78e1d1b1414e4f80bbef8e28bbffcf2cbbe7dfb344d8b8f8fefd0a1439f3e7d2ebef862d79da222327af46817dfeef2cb2f9f3f7fbe479533393979fcf8f11f7ef8a147af7af1c517070c18e0f4e08e1d3b3efcf0c37ffef9e7c08103050505d1d1d18d1b37eedcb9f3e0c183cf3df75c179b1d087ebfbe0bd486201c397264557d7cfbf6ed9d1ee9d4a993feed19316284e39f3ffcf0c3dab56b5353531d3b30e7cf9fbf60c1822e5dba5c7cf1c54eefecf6d3d7ad5bf7cd37df5c73cd358ecfb9e1861b8a8b8bfdb2fd2d5ab4b8fefaeb9d1efce28b2f4a83363d3dddfe605656d6471f7d346ddab46baeb966c89021d9d9d95e6cc0dd77dfedf8e7962d5bd2d2d21ca362c68c194545457eff995c0cd670ea3c7cf5d5575f7ae925fb9f870e1d3a74e8d0cc99331f7becb173cf3df78e3bee10ddfda2cb972f777cf3912347de7ffffd0505051ed5cffbefbfffabafbed27f45b653a74e65cf055f7ffdf5a79f7eda66b3d91fc9cccccccccc5cbb76ed279f7c12151575fdf5d7ebe9190620748d96151d1dedf8e7ae5dbbca7d9aa6692b57ae7cf4d147bdf888254b96383d121717e7afedbfe28a2b9cae5dcd9831c37eba59d6b163c75e7ae9257b0a7aa451a346ad5bb7767c64f2e4c9797979e2d0f17bce39e754f22fe834b665fdfaf515fd827ffef9e7c5175fece290222323c3f1917beeb9c7f19c353c3cdce9b0498ffaf5ebdf72cb2dfa9f7fdf7df739fda09f7df6d9134f3ce198824e7272725e7bedb52a1ca904a06607a1fdccac54bf7efdfc3ee2237043488282821ccff944a4a8a8e88b2fbe08d0c70d1a34c8f1cfbd7bf7eed9b367f1e2c58e0f0e1c38b0927f41a793ad4b2eb9c4bb314d4ea7839b366ddab871a3d3384cfd979367cc9861fff78409139c8eb7a4e2414f4e859c9f9fffc4134fd0ca00046100394d66e8ddbbf75b6fbd75c5155774e8d0c15f7d4d3d7bf6747ae4c489137e79e7b4b434c7cb6322b262c58afcfcfc401494a228fdfbf7777c64c18205f6ffb7ebd8b1a31fcf77f5d8b06183e39f175d74d1e2c58b1f7cf0c1be7dfbc6c4c4e8ff7663c68c717ce4a79f7eb2ffbf5ddfbe7d1b356aa4e70d5f7ae9257b17714c4c8ce3b43c177af4e8e1347af9cf3ffff4e84a2a00611ea188dc79e79d77de7967b9ff69f2e4c97ffcf187e323b367cf1e3a74a89c3d3e70ecd8b172a62371ebd6adebd7af5fb264c9a953a73c3b403018121212faf5eb77f9e5973bfda7b56bd7fa65fb1312129c9eb06ddb3609d8b5d8faf5eb3b3ef2cf3fff88c8faf5eb4f9d3a653fe3511465c080013ffef863a5fddc5f7ef9a5d325d856ad5a3df8e083a5ffdebf7ffff2e5cbfff9e79fe9d3a71f3f7e5c2a9e11dfb46953c7477ef9e597d2ef78fcf8717b391b0c863163c6bcf6da6b6eb7eaf0e1c3efbffffe5d77dd256766cd4f9932c5c506d8eb9ed3232b56aca886fbfcebafbffefaebaf97fb9feebdf7de8f3ffe9866119c11d6245bb76e753110a37efdfa7dfbf6bdfdf6db3ffef8e3091326e839c3b8f3ce3ba74e9d3a75ead49f7ffef9bdf7debbeaaaab9c06d01f397264e9d2a57ed9f8a8a828a7473c4d6bfd9cfa3c77eedc59ba1c89aaaa0b172e948a7b50036dc58a1593274faee8bf366dda74f4e8d1afbefaeac68d1bdf7aebadb2870e7266988fe39f6bd6ac29bd5a6cb3d99caa87feded1d75e7b2d272747cecc0bbcefbefbdcbea4ecc974d9ce8371e3c69dacc075d75d477b041084def8f0c30f3ffae823d7e3fa8c46e3e0c1835f7bed351f978f2a2a2afadffffe67b55aa57a5f7d9432d7ae7af5ea2565fa451d4f0d1d4f6bec6bf1548e8913273ef2c8238ec376ca9d6d396edcb8050b16a4a4a44899d9eb4ee3577ffef9e772ff2d22a9a9a99d3b77d6b3555959596fbef9a6fdcf6baeb9c6ed7207657fd0b26bf20120080362ead4a937dd74d3871f7eb871e3468bc522154f65fbcf7ffee3f5a7ecd9b3e7e1871f2e775948ef943dffd33928c353e79c738ed3b52bc7b3c04d9b3639ad9f59c9278522f2ce3befa4a7a74f9c3871d1a2454e03a09c4ef1df79e71d293385c6e97a7069bfa89c19f4ebb43aabfe93c2c99327dbbb438382821e7ae821d7cfcfcccc0cdc0063005277ae11bef5d65b7ffef9a7a7afcacdcdfdf5d75f7ffdf557b3d9dcbc79f356ad5ab56ddbb673e7cee1e1e172f6f894264d9a1c387040cf7bda6cb682828263c78eeddcb973f1e2c5ab57afd67380af7ffbcb5e730ac4fa6d52a65f74ebd6adc78e1d733c6b59b870a1e3d482be7dfb7ef8e1872e46fc07c2c99327274f9e3c79f2e4e0e0e0f6eddb77e9d2a567cf9e83060d723a38e8debd7b6a6aaae3c554a7605bb162c5fefdfbed7faaaafacb2fbfdc7aebade230effe91471e7171c0240e8b06bcf2ca2bcf3fffbc9c59a7ed8d37de70f1fcb2f5aa6bd7aebe743f4899356bca3ddd2fbbd9c2847aa0ae2dba2d67dfe161dbb66ddbb66d9b3e7d7a5050d06db7dde6747ed3bc79731741e85d0c7b67cb962d2525258e0347333232c2c3c3fd3b70342e2eae53a74e8e8fb46eddbaa21564e4ccc5cb6eddba959d402995352566e5ca952b57ae7cfffdf74342425e79e515fbe8273933f0c71e848989894eabd3656464389de0962d902143864c9f3e5dcfc67cf2c927b7df7e7b69a7a8c160983871a28b272f5dbab4a8a8282424441c16018f8c8c745c97e7abafbefaeaabafec7d0c65af138b43dfac94b941879477d70ea747bc9b660a085da3b552494949d9235fa7190b55bb796bd6ac91b3d732bdf2ca2bc5df8bd8797131b2f22714567456f4d4534f4999155fc561356d2fe61d961d09ece2377ae18517ec7f5e78e185ae237cce9c3972f6ddc1dc76a856e4e0c1834ea7ad1d3b762cfbb40e1d3a383db277ef5eda35a00e05e18d37de386edc381757621a366c286516f2a83edbffedb7df3a3d72e185175e72c92552f145b2fbefbf5fff04bbd220f462c33232327cb9c7857ecf3efbec430f3de4621053b366cda4e2a198fa23cdd1902143ca3dbbaae837d27f61f8e5975f767ae4b6db6ef3eeca74515191d3449df3ce3bcf69968888941d6b5a55a7f2004158356263632fbffcf20f3ffcf0c5175f1c33664c972e5d121212424242cc66734242c279e79df7c0030fc8d9a3f8023757cf0b3b76ec983d7bb6d383e3c78f7fe18517faf5eb171f1f6f32994242421a356a3470e0c0fffef7bf53a64ce9d3a78ffe33bc962d5bba1deb28158cd2ac9c9b513468d0e081071ed8b061c3ac59b3eebbefbec183073769d2242c2c2c3838b8499326575f7df5279f7ce2f40bae5ab54acedcf3d671ad54f1644d9fd1a347eb7cb2aaaacf3cf38cce27af5ebdfacb2fbf747af0b1c71efbfbefbfafbcf2ca949494d0d0d0a0a0a0848484fefdfbbbed9c705a6c2f3838f8a79f7e1a3a7468e9ada7dbb56bf7c1071f381de82c5fbe3c70b7cc04846b8452d513ea45e4e9a79f5ebe7cb99419b6deba756ba78534cbb572e5cac0cdd5f36efb274f9e9c9898e874038ab4b434ef9a7871d9c369b158c68f1f5fd1608a575f7db5458b16e23076d471a531df7f267139f1202323c369b1d072fdf9e79ff641464ea783c5c5c5a9a9a915ddc27ece9c398ed74aafb8e20afd3709993e7dfaca952b758e7cb9efbefb5252529c566d4d4f4f779c8ca1d3e79f7f7ee79d773a9e05b668d1e2ebafbfaee8f99aa63df7dc73e2c3847a11193b76eccc99336919c11961ed74ead4298f6e90249535bae7c9279ff4f40e417a188d46a7b3ba152b56b81852e8b4dc5aab56adca2e9552b53233331f7ef861393384d2e9ac6ed6ac5915a5a094596ead4b972ead5ab5d2ffd1652f554ac5570a2fbffc72bfacce53545474d55557b99e61e9e885175e983b772e8d1a50b78270d5aa553ae7426cdfbefde1871f2e5d4ea5ba292c2c7ce595575e7ef965b7c31c54555db46891ce7b0965646438cd3d701db70b162c709a1f5209436666cf9ebd7dfb769dbff5f0e1c3ed371839efbcf39cee5ce13a7b7efae927a76fe7d12d9de7cf9f3f6fde3c9d4fcecbcbbbe9a69b6ebcf1c6cd9b37bb7db2a669cb962dbbe38e3beca349e5ecdb710c1c38d0ede9f58913276eb9e596175f7c91160d90ba367d62f6ecd9b367cf6ed4a851bb76ed5ab76eddb871e3faf5eb8787870707075badd682828223478eecdcb973c99225ebd7afafe6cb7c2c58b060c18205eddbb74f4f4f6fd3a64dfdfaf52322224242428a8a8a4e9e3cb96fdfbef5ebd72f5dba54ff92df4e31565454e47ae9cbcccccc2d5bb6b469d3461c06da7cf1c517012db7d2e9042d5ab438e79c73ba75eb567a51333a3a3a3434d462b1e4e6e6eedebd7beddab5d3a74f77ca69a77ed1fcfcfc59b36689cb4198cb962debd1a387388c387de699675455d5b9a94f3ef964d90bbaaea3f7a79f7eead3a74ffffefd7bf6ecd9b469d3d8d8d8b0b0b08282829c9c9c3d7bf66cddba75c58a15b367cf76bd8ae9ce9d3b870e1ddabd7bf791234776eddab559b366d1d1d146a3313737f7d8b1636bd6ac99376fde2fbffce262210200ae2952a537e6455df0ebafbf5674877a0010ba46010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100042100000421000004210000042100000421000004210000042100000421000004210000042100000421000004210000042180bae7f0e1c327cf76e18517522ca8b94c55be0546a3b169d3a6292929cd9b374f4e4e8e8a8a0a0f0f8f8888080909292929292a2acacccc3c74e8d0e6cd9b57ac5871ecd8319d6f6b369bbb76ed9a9191d1aa55ab989898c8c8c8bcbcbcececec9d3b77ae58b162f9f2e5252525fa375251948f3ffe38363656444a4a4aaebcf24afbcb2322229292929a3a888b8b737af9cc9933df79e71dfd1f57691b7ffa68c860484d4dedd8b163f3e6cd9392924a7f02abd55a505070ecd8b15dbb76ad5cb972d5aa55369bcdbbed0f0f0fcfcecececccc5cb366cdac59b366ce9c595454a4a76274e9d2a57ffffeeddbb74f4b4b8b8b8b8b8a8ab25aad393939fbf7ef5fb76edd9f7ffe397bf66cabd5ea517d4b4a4a3aefbcf3060e1cd8a2458bb8b8b8989898bcbcbc43870ead5ab5eacf3fff9c3973a647651b68b1b1b1adcf484b4b6bddba756262a2d3733ef9e4937beeb947e71b8686869e7beeb983060d4a4b4b6bd6ac59e98e565c5c9c9797b777efde2d5bb6cc9e3dfbafbffe2a2828a07144dda188c8c89123ab700b2eb9e492f1e3c7eb79a6a6698b172ffee8a38f8e1f3feefa99bd7af5baf6da6b1b346850d1134e9c38f1c9279fcc9f3f5fe746b66ad5eae5975f2efdf7d2a54b9f7df659fb7ffafaebafc3c2c25cbfdca320accc8d4f4d4d3df7dc737bf7ee1d1111e1fa4d4e9e3cf9f1c71febf950b7db7fe8d0a1499326fdf0c30f153da16bd7ae575d75d545175d141313e3fab38e1c39f2e8a38ffef8e38f3a23f0a1871e1a33668cc1607051b66fbef9e6fbefbf5f5858581df6cf3d7bf6444545b97e8ece205414e5965b6eb9efbefbead5abe7fa995959592fbffcf2942953344dabe88c303838d8f191abafbe7afaf4e9b4a7a8c16784bffefa6b156e41dbb66df59fd9f4ead52b353575f0e0c1ebd6adabe869cf3ffffc830f3ee8faade2e2e2eebdf7dea0a0a0bbefbebba2bdddd133cf3c63fff7bbefbeeb5862168b454f73a6b3902b73e3e3e3e3a74e9daab3f0ebd5ab77efbdf7464444dc76db6d2e3e54cff6376ad4e8bdf7deebd0a143b9db1f1f1fffe79f7feadcaa860d1bbefffefb191919aeb7aaf4684fcf214b5c5cdca449930e1e3cf8c1071f947b7e56530f7815e5dd77dfbdf4d24b759e863ef3cc33ddbb77bfe1861b5455a595449d08c221438654e116b46ad5caa3e7c7c7c74f9b36ede69b6f2e77171d3f7efc95575ea9f3adeebaebaec68d1bbffbeebb6e9f697f4f4dd3f2f2f21c4bcc6472dfbddca449133d855cc91b1f1d1dede98f75cb2db70407077ffdf5d781db7ebf6f95880c1d3af4fffeefff1445d1f986eddab52bfb7bcd9a35abe6eee7d75f7fbdce14b4bbe8a28b962d5b3679f2645a49088365aaa1a64d9b76eedcb9ece3ad5bb71e3b76ac476f356ad4a88e1d3bba7e4e626262727272e9bf376edc78ead4a9407ca99ab2f1e3c68d2bb76f2d40dbefe35689486a6aea840913f4a760ad74fbedb77bf7aa3a5e6e60b04c25b1582c5bb66cd9b469d3a64d9b8e1c399293939393935352521211119192923274e8d0810307967b1eb972e54aa707efb8e38eb2977f66cc98f1e38f3f1e3d7a343e3efea28b2e1a356a949cdd6574e79d77de7cf3cde2f2a297fddf8b172f76faaf3939397bf6ecd9e7e0b1c71ef3f434b7aa36de2e373777debc798b172fdeb3674f7676764c4c4cb76eddaebaeaaaf8f878a767060505f5e9d3a76c4f6f20b6dff7ad32994c0f3ffc70d9b3f64d9b36fdf1c71f9b376f3e7efcb8c562898989494d4dedd1a3c7800103424242aacffe79f2e4c9cd9b376fdbb66dcb962d5bb76eddb66ddb679f7d969e9eeed19b242626366fdedce9c1e2e2e2a79e7aeab7df7e3b76ec585c5cdcf9e79f3f69d2a4f0f070c7e7346edc38393979cf9e3d3494200803eba79f7efae9a79fca3e7eead4a9d5ab57af5ebdfac89123654f359cf6581169d1a245ebd6ada54c77d6ebafbf2e67aef04f9932c560305c74d1458ecf494e4e6edfbefd860d1b2adac273ce39c745965c7bedb5be1742556d7c69d87cfbedb7d3a64d731c1e929999f9fbefbf2f5ebcf8b5d75e2b3b4cb1eca6fa7dfbfdb255223270e040a7676a9af6f6db6ffff6db6f8e0f6666666666662e5ab4e8bdf7debbecb2cbf40c6aad1c5dba74f1fd4dead7af5ff6c1279f7cd2deed79e8d0a10f3ffc50d334fba02abb8484048f82f0fcf3cf1f356a54d7ae5d1b366c68b3d90e1e3c3877eedc77df7d973485d035ea8b152b56947ba4ecf4c879e79d57f6695f7df595d323df7df75dd95115e79e7b6e459f1e1515d5ae5dbbd27fefdbb7efe0c18381f88e55b2f19aa6cd9e3dfb861b6ef8fefbefcb1d24999d9dfde9a79f967dbcec604e3f6ebf1fb74a44468f1e5d761b9c52d0517e7efe279f7c3267ce9cdab493e7e6e6ead9ad56af5eadf3b5e56ad9b2e5efbffffee5975f5e7ae9a5cd9b370f0d0d8d888868ddbaf52db7dcb264c99271e3c6d1da823342ef75edda55cacca358be7cb9b81b7d7af8f0e1c3870f3b3d989999b977efde66cd9ae91cb9daa3470f7b8f9f8bae45f1f7d0d94ad8f89c9c9c175f7cd1f586ad5fbf5ecaebcd0edcf6fb71abead7af9f9292e2f49cefbfffbe79f3e6175c7041a74e9dead7af6f32994a2726ae5ebd7ae6cc99595959b56f27dfbd7b776666a6537f72d7ae5d9d76a2b2679fd9d9d9dbb76fd7b993befefaeb155da60d0a0a7af3cd378f1e3d3a7bf66cda5c1084ba37cb648a8a8a6adebcf9a04183060f1eecf45fa74f9f7ee0c001a7e73b35792252516fcceeddbb9ddae2a4a4a4909090723bc4dc762dfae5cb56db8d379bcd651fdcbb776fe56cbf2f5b2522eddbb7777ae4c0810337de78e3b061c3e4ec2913717171e9e9e9e3c68dfbeebbefbefcf24b3d93526a104dd3de7df7dd8913273a3ef8d8638f89c8b469d38e1f3f5eaf5ebd0b2eb860d2a4494e2f7cf7dd7775aea2f09ffffc47dccddf78f1c517bb75ebc67c0c1084e27af6d237df7ce37697feedb7dfca0ee98e8f8f2fdb3866666696fb26651f571425313171f7eedd658f64ede7a35959595bb66c09c417afce1bdfa953a7b20f2e5cb8b012b6dfc7ad92f266e6346fdebcecb011bbe0e0e0abafbeba55ab564f3ef9a4fe6574e4ecd98a9f7cf28994998259e53bd71b6fbc9191913174e850fb23212121cf3efbace3ea0a4efefaebaffffdef7f7edc86e6cd9bf7eddb77debc7934bb10ae117ac766b34d9f3efdd65b6f7dfbedb7cb1e5496bb304a5e5e9e54701da8ec836547df8848e7ce9ded6308972c5912a013856abbf1a1a1a1575c718594b9b6b46ddbb64ad87e1fb74a2ab86ae856cf9e3d5d0fc4ad892c16cb55575df5e8a38feae9fbcdcece9e3469d2d8b1633d5a6d4ed3b4c9932777ebd62d3131b14f9f3ee5065e9f3e7d687341108a2f4b920e1a3468c48811e51e5f97bb6248456bbe94bb7b97fb0e8e5d8b8b162d0ad057ab9e1b6f341aefbfff7ea72197393939afbdf65ae56cbf8f5b2522919191defd22175d749153ff6d2d60b3d9de79e79d091326385d5690320be0dd7df7dd6fbdf596a7e7c44f3ef9e4c4891377eedc595c5cbc69d3a6b163c7965d0ab14d9b36b4b920087d121a1a3a7cf8f0f7de7bafecb51fa9e0b284fec7cb3ea8284acf9e3d4bff5d5454b466cd1aa9dc35b1aa70e34343431f7df4d1debd7bcbd933cf1e7ffc71b70bbdfa65fbfdb2554eeb618ac3409ec71f7ffcf2cb2f1f3366ccc48913f7eddb57767baa7601de40e8debdfba2458b3efffcf3264d9a88cb05f03efdf4d3458b16391e48898e4504df7aeb2dc7478a8a8a962c5922d5af9718a80d2bcb4446463efdf4d34e6b3a97bb587eb9432a2a7abc6c975d5a5a9a7d6dc9952b5706eea604d56de31b356af4faebaf3bb583a579b369d3a6cad97edfb7aaa20db3582c0f3cf0c092254bb2b3b34f9d3ab562c58afbeebbafec3c8db263956bb4f3cf3fffb7df7e2b77aaa554b01ccfd4a953870f1faef3f9d3a74f2f7b065976d8b0477de080d4c1c132595959f68bf94141413131314949493d7bf61c366c9853eb191a1a7acd35d7380eb22fb725ade88e0ae5f698957d07c73559ca0ec4f0a36ab5f1ddbb777fe8a1879c1aacbcbcbcc71f7fbca269fb81d87edfb7aaa2b75db26489d3cdbc4e9d3a356fde3ca7a1a40d1a34301a8dde0d99a96e121212264f9eecb413eddcb9f3e5975f5eb468d1b163c71212127af4e8f1e0830fb66cd9d27130f0db6fbfbd74e9523d7d00e50ec52a7b78c1826d20083d50525272ecd8b163c78ead58b162e6cc99afbcf28a533757af5ebd0c06837dd44ce942594ebb7ad985b8e4cc707929739dffc891235266d044e93f54555db66c59e0be6c35d9784551c68d1b77f5d5573bb556478f1e7de49147caf61f0674fb7ddfaad20d93f2fa45a5bc0b63653f3722222240ebca56b22bafbcd2e95e4e595959c3860d3b71e2849c995572e0c081850b172e5cb8d0f10e1b919191e3c78f7fe59557dc7e444e4e8e94775592161642d7a85f6cdfbe7de9d2a552e67251424282fd4fabd55a76fc7d4503e5cb4e7adbbf7fbfd3d16be3c68d9392924affbd61c306fdeb6b78a13a6c7c5858d8e38f3f3e7efc78a7bc59b972e51d77dce13a6ffcbefd7ed92a11293b8eb43477755ea4f4e29684bffefa6bbd32aa7c0fb21f15d9fdfdf7dff61414879b3bfef3cf3f6e5f5bae726707d6b2e9982008a5ca67048bbbab4d1b376e747a4283060d1a376e2c65561b69dab4a9d383655f5b39e345abc9c6272525bdf9e69b6507477cfbedb713274ed493a3fedd7e7f6d55b9fd758d1a3592f296a59632d33faad5adea7de14b1833bc050461c05d73cd35575d7595ebf95e2d5ab428f7b0d469b9d1bffefaabec73caaed67dc51557943dfc2ffb5ac7f6b7ece037bfabc28defddbbf71b6fbce13492b0b0b0f0c9279ffce8a38f741ed4fb77fbfdb555274e9c287b03e79e3d7b3a2d421d1d1dddbf7f7fa7a7b9b8f3738d939d9d2d65d6222f7b93e1060d1a388dc82df7b580708dd0bfa2a3a32fbcf0c271e3c6ad59b366f9f2e5dbb66d3b74e850e9c17e646464727272cf9e3d2fb8e082b2e3e0f7eddbe7342670c78e1ddbb66d4b4d4d95b31783b65aad3ffcf043e99d80468d1a75e18517967d2ba70117d1d1d1f6b5aa77efde5dee5525ffaa928d5714e59a6bae291b4e070e1c78e28927dc763c0668fbfdb85522327dfa74a75b1e9acde6175f7c71ca94299b376fd6342d3535f5965b6e090d0d757a61d94ec29a6bfbf6ed4e2b9bd7ab576fe6cc992fbdf4d2a2458b323333e3e2e24a8723953dffd3b9d62840108aef93e5bb76edead180f53ffef8a3ec83efbcf3cefffef73fa706f4fcf3cf3ffffcf3a5e24ed7b7df7e5bcaac556d7f13b74b74befefaeb696969ae9f73e185173a65c0afbffeeaf4b995bff14d9a3429f756ba4d9a3479fffdf7c5e5c888cb2ebb2c4085efdfad9a376fdec89123ed470672a623f489279e70f156fbf6edab2637a0f8f3cf3fddee17d75e7badd3bdc03ef8e083071e78c0fee76fbffd76db6db749999b45bcfbeebb6e3760dab469b49210ba46aba1ad5bb7fef2cb2f651fdfbc79f3b7df7eebd15b4d9d3ab5ec64739d37b3f5af1abdf17edc7ef1f7d5e5575e79a5dc098515292a2a7af1c5176bd3dad04b962c993973a6172f9c3d7b766d3a33066a4f10ae5bb7ee91471ea96864f6c71f7ffcc30f3fe87cab69d3a64d993245ca2c4762bf1f4d66666665760dd5e88df7cbf607c2c18307efbfff7e9d1321f2f3f39f7aeaa9dad71f78c71d77947bbb41d73b5ad9f34840e81af5bb4f3ffdf4f8f1e3c3870faf68da999c3d75ecabafbe9a356b96eba3f5f7df7f7febd6ad37dd7453b937e6b687c4471f7d54eeddd1ba74e962bf2419b885b66be5c6fbbefd12b04bb077de79e74d37ddd4af5f3f71790be837df7cd3c5a4c69aebe4c993c3870fffbffffbbf3beeb8a3ec055127c5c5c553a64c79f9e597f5acf8031084be3a75ead4d75f7ffdcd37dfb46eddba7bf7ee2d5bb64c4a4a8a8e8e0e0d0d2d2929292c2ccccece3e70e0c0ae5dbb4a6f2fa0b3659f3f7ffe92254bba77efdea3478fd4d4d4d8d8d8f0f0f0fcfcfcececec1d3b762c5dba74c99225c5c5c5e5beb6126e40588b37dec7ed0f9c63c78e3df3cc335f7df555af5ebdba74e952bf7efde8e86811c9cdcd3d7cf8f0faf5eb172c58b06bd7ae5abcab1716163efbecb36fbcf1c6b061c3faf6eddba64d9ba64d9b464444848686161515e5e5e51d387060f3e6cd0b172e9c316346b913e481da4a11912143865010f6218bdf7cf34de9748ec2c2c24b2fbdd46ab5b2f1109159b366959d720040b84658cbb46ddbd63ea971f9f2e5352b486af4c6030041582d54f282326c3c001084d5344b6c36dbf2e5cbd9780010ae110210ae11029c110200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002001028268a20a06263636fbcf146fb9fb367cf5eb56a559ddd0c0020089d0d1b36ac43870e6e9fb67af5eabffefa8b5faba670fa597ff8e187ddbb7797fbcca0a0a0d6ad5b272525356cd8303434343838d866b31514149c3871e2e0c183dbb76f3f71e2847f5fe87a536d36db871f7e78ead429c7e72427278f1933e6fefbef2ffdf39d77de993b772ebfb2935b6fbd75d0a041f63f9f7df6d9356bd6383ea171e3c6fffbdfffec7fae5dbbf699679ef1fbe7da592c96a2a2a2cccccc3d7bf6ac58b162c58a159aa6f13381334254238aa2f4e8d1a37bf7eec1c1c18e8f1b0c86e8e8e8e8e8e8949494be7dfbfefefbef1b366cf0cb0bf5301a8dbd7bf79e3163467528a2c18307df72cb2df63f274c9870e4c8116a8e4e66b3d96c36474646366fde7ce0c081dbb76f7fe18517727272281908d708511d0405055d7ef9e57dfbf6750ab3729fe99717ead7b66ddbf8f8787ea35aa655ab5637df7c33e5801a7046e8a20f0db5e7e0cb60b8f8e28b9b366d2a0ebd582b57aedcb2654b7676b6a228919191c9c9c9e9e9e97171717e79a1a7a7aa7dfbf6fdf9e79ff9a56a227b976c787878dfbe7dafbbee3a45514aff534646467878787e7e3ea584728270d6ac5955f5f1eddbb777bc42b36ad5aae5cb97d7a6f26dd4a891e32895cd9b3757496957f266b8fe592fb9e492e4e464fb9f393939f7df7fffae5dbbca06d2b061c32c168bfdf2b0d72fd4bfa9a55ab66c79e0c0814d9b3695fed9a54b973163c6d8ff6b7e7e7e56565625fc6a4e4df6a953a7fcf2b9b1b1b175a169cbcfcfffe38f3f7af5ea959696663f908a8f8f2708517e10f6ebd7afaa3ebe61c3864ead526868a89e17a6a4a474e8d0a151a3465151512693a9a8a8282f2f2f3b3bfbd0a143bb77ef3e78f0a0d3857193c9d4ae5dbb962d5b2626268687871b0c86dcdcdc93274f6ed9b265f3e6cd858585e2d0a5969494949c9cdca44993d8d8d8d0d05083c150525292939373f8f0e14d9b36edd8b1a3dc4d6ad3a64d464646c3860d4d26536e6eeeae5dbb162f5e6c3f1ab5b7b08ea5edf567b9e0c566940a0909494f4f4f4949a95fbf7ee9af50505070e4c8911d3b76ac5bb7ce62b1f8e567351a8de3c78f77fcafb366cd6ad2a44993264d2a4a82d24df5fa851e6daadd3df7dcf3d9679f95febb79f3e68effa975ebd6454545be94decd37dfdca04183d27fefdebdfb8b2fbe888d8dedddbb774a4a4a5454d49e3d7b0a0a0adab56be7f4119f7efaa9fddfc78f1f9f32658a9cdd15dca953a7962d5b3668d020343454d3b4dcdcdc7dfbf6ad59b366fffefdf6a7cd9f3fbf7ab6442fbdf492fd2867fdfaf54f3df554a74e9d860c19929a9a1a1111919797b769d3a69f7ffe79cf9e3dbe7c4a5e5e1e8d3e6ac96099112346a4a7a73b3e12161616161656bf7efdd4d4d40103067cf3cd37dbb76f774ccd9123474646463a1d17c7c6c6b668d1222525e5871f7eb03f7ec10517943d45080909090909a95fbf7ea74e9d76eddaf5fdf7df979494389e828c1c39b263c78e8e6fdeb56bd7f4f4f479f3e6b9f8225e7c96b8ecd3f36e3344a45dbb76175e78a1d385b7a8a8a8a8a8a8d4d4d47efdfa4d9d3ab5ecb99717929393c3c2c2ec7f6666666edebc39a02ff4c8ce9d3b5bb46851fa712d5ab4d8b973a79e57f9587a898989575e79a5ce43c072a5a5a50d1f3edce91dead5ab57af5ebdf4f4f4b56bd74e9f3edd66b349cd19e772d75d77f5eddbd7fe487474f439e79c939191f1fcf3cfaf5fbf5ecf9b848585f5e9d3a775ebd6f64776ecd8a1732c3108c2aa346edcb8721f7fe595570a0a0a4aff9d9a9aea9482aeb56eddfab2cb2e733a25f2454a4aca05175cf0cb2fbfd81f1930608063fc88c310c4720776fbf2592e78bd191d3b76bce8a28b5c3c21222262ecd8b15f7ffdb5ef59e8d8b7591a3c817ea147e6cc99531a84223270e0403d9fe263e90507075f7ae9a58e19e6695d6dd7aedde8d1a35d3ca153a74ec1c1c1df7fff7d4d6995d2d2d2ecfd994e0179ebadb7de75d75daaaa56f4da871f7eb8dcc78f1d3bf6c61b6fd0e2a3969c11b66cd9d2feef5dbb76cd9c39332b2bcb6432454646464545356bd6ac79f3e6f67ed1d0d0d09123473ab62cebd7af5fb264c9f1e3c7838383636262525252c2c3c31ddfbfa8a868ddba755bb76e3d79f2647e7e7e61616170707083060dfaf7ef9f94942467fafafefefbefd2a1d8515151bd7af5b2bfbcb8b878dab469dbb76f379bcdddba7573dd3be7e967b9e0f5668487879f7ffef9f63f4b4a4a66cc98b175eb5683c1d0a14387214386180c061131180c23468c78fbedb7ad56ab2f3f9fd379b9fe2374af5fe891a3478f6ed8b0a17dfbf6a5276a6ddbb6b55f290c50e9356ad44844162c58b06ad5aaa2a2a2c68d1ba7a4a4cc9e3dfba79f7eeadcb9f3f0e1c3edcf7cfbedb74f9e3c59f6bcc7f139454545b366cddab66d9bc964cac8c8e8d3a78f3d5ad2d3d39d26f695ab77efde77df7db7fdcf8913273a76ae549abcbcbc77df7d77cd9a350d1b369c3061827d8454424242ebd6ad3ded0c282a2afae8a38f987c82da138466b3d9feefc3870f6766668a88cd662b2e2ececccc743ae8eedcb973484888fdcf952b57daa7881514141414141c3a74c8e9fdfff8e30fa7470a0b0bf7ecd9939b9b7bfbedb7db8fd99392924aa7a975e8d0a1b4b1b39f5294369d168b65debc790d1b364c4d4dade8bb78fa592e78bd199d3b77769c693067ce1c7bd7d3f2e5cb6363637bf4e861cfdab4b4342f26e7c9d91dbf8e7feaecf5f5e5859e9a3b776edbb66d4b0b73c080015bb66c71f164bf94de82050bec33f477efdeedd1c069a70d98366d9a3d24e6cc99131717d7a64d9bd23f7bf5eaa52708ab898f3ffe78e9d2a522b277efdecf3fffdcf13c2f2929c9d3200c090979e8a1877efbedb7cf3fff9c461fd53d08bffaea2bb79d51a5c9673f7a6ddfbefdf1e3c74f9e3c79e2c489c3870f1f3e7cd8b1dbc4699883ce91028d1a35ead0a14393264d6262628283838d46a38b1314a7c11aebd6ad73fc73eddab52e82d0d3cf72c1ebcd68d6ac99e39f4e6de59a356bec4db988242727fb18844ec34cf4cff6f3fa859ecacaca5abd7a75d7ae5d45242e2e2e3d3dddc5584ddf4b4f55d5254b9678bdb58e1b505858e814dbdbb76fb707615c5c5c4c4c8cd490019f0b172eb4ffe97426e778a9582a9e3e111a1adaaa55ab1b6eb821313151ce8c2dd8b871238b0ba2369c11ae5ebdba478f1ef6feccd2c5441cdb82d5ab57cf9b37afb40fca3142727373f58c19bbe0820b4a1b419d27a68e1f515454545c5c2c670f79f7e36789be9e438f36232222c2feef828202a7332da70c888a8af2f1e7cbcdcd75fc53ff843faf5fe885f9f3e777ecd8b1b4d8fbf6edeb62a119df4b2f3333b3ec1854f1aaab393434f491471e71f1e4802e14e0e902662eaef31d3b76ccf1bf3a95aa63cf870b858585ebd6ad7bf3cd379f7df659fb8343870e250821b56065998282828f3efa68d3a64de58e820b0d0dedd5abd7881123c4ab7107e9e9e97a92a9a277f6a82df0f1b3fcd52479f4e6beafd6b877ef5ec73fed235302f742f1ea02d5b265cbece9d5ad5bb7c0959ee3d41df16afabffe27fb323055cf8e29670f0212979ddb4ecf7731c9c145648a8e61c08e0785f64bef408d9f3e919d9dfde38f3f9acde6c68d1b272424d4ab572f2e2e2e2929c97ee6d4be7dfb59b366e5e7e7e7e4e4d88f822323234b272489cb2b6de2b0fef2ac59b3b66cd9929f9faf695a545494e32002c733157bdf4be9eacf8e3b9ee3d9aaef9fe5fa84c9bbcdc8cdcdb51751585858505090e301b8d3e46ba7d3322fecdbb7afa0a0c0debb151f1fdfa64d1b3d977cbc7ea177162d5ad4b56bd7d2b6db45e8fa5e7abeb4f24e1ba0674d1fb7cf59b870a163b7a47e8ed72ca4bc099a4e8f383dbf72389ec103b561d16d8bc5b267cf1efb04dbc4c444c7c553626363f3f3f377efde9d9292627fb0742d667139f6d2feef43870ead58b142ca1badeae8c081038e97df3a74e8e0f8aa72e73378fd592e78bd197bf6ec71bc929a9e9e6e3f192afdd3c5699917ac56ebc2850bcf3bef3cfb23175e78e1c993278f1e3d2ae58d04b15aada5c34fbc7ea1787b2d73e1c28583070f76fdb480969e5346967bfd78f7eeddf60d282c2c7cfdf5d73d5afac08f9c0e4a7af6ec3975ea54c7471c2f97967d7e80b468d1c2f1dc343b3b9b461fb5a16bb46bd7ae575f7d75efdebd939393e3e2e24242424a6f3be03433bdf4bacb9a356b1c2fc06464648c1c39b261c38646a3313434343131b17ffffec3860d93f216b54a4c4c4c4b4b339bcd111111ddba751b326448b9dbb37efd7ac7066be0c0816ddab431994c616161fdfaf5739ccf2b152fa0a5f3b35cf07a3356af5eedd8740e1c38b043870e66b3392424a45bb76e8ebd82393939ae8750eab46cd932c7f541424343afbbeeba810307d6af5fdf643299cde68484846eddbadd7aebadc3870f77ec4ff3fa855e6fa7db33e080969e53e761c78e1dcbf637ae59b3c67e0e1a1a1a7acd35d7b46eddba74eda4909090b8b8b8e4e4e45ebd7a8d1d3bf6e28b2f0ee88eb967cf1ec785905ab46871db6db73568d0c06834c6c5c58d1d3bb667cf9ee2b032cedab56b03ba3da1a1a11d3a74b8ebaebb1c1ff471a8173823942a9c509f9595f5d65b6fd9174b6bd6ac99d3683d27c78f1f2fed7829282898366dda25975c62bf94d2a953a74e9d3a557464ba79f366fb8c2593c974d96597b9dde69c9c9cc58b17f7eedd5bce5c08b9f4d24b751e417bfa5981d88cfcfcfcdf7fff7de4c89172663466b92da6aaaabffdf69b8f9308ed6ff5fdf7df5f71c515f6af6f369bfbf4e9639ff4e6f7177a7df2ba60c1820b2eb8a0aa4aefd0a143aaaadafb337bf5ea659f2a3a6bd6acd2d905f9f9f93366ccb07f686262a2e3b2a872f608d240efbf1f7cf0c1134f3c614feb8103070e1c38b0dcd278fffdf703b4d24d4513ea45a4a4a444e7da14e08cb0c6cbcdcdfde9a79f1cf3e69b6fbed1b9c6e0f2e5cbcb9dbfa169dadf7fff2d15cf3c2bb717ce66b3b97895779f252e27c079b11922b276edda9f7ffed969a0a95373ef9765651ccfd73ffdf4d379f3e6b9f8d072470c7afd42f1768872d939ec95567af9f9f92b57aed4d319f0c30f3fb8187b526976eddaf5ecb3cfbabef8979b9bfbf2cb2f57fe8cc653a74e3df7dc73e576a40335ef1ae18a152b0e1d3a949494d4b469d3e8e8e8f0f0f0d0d0505555f3f3f38f1f3fbe63c78eb56bd73a35823b76ec78f3cd37dbb76fefb8e8764e4ecec99327b76eddea7846a8aaead75f7f9d9191d1a953a7f8f8784551f2f2f2f6eddbb778f1e2bcbcbc8a162a5355f5975f7ed9b66d5bd7ae5d1313134d26534e4eceeeddbb172d5aa4288a8b5779f159ae4f98bcd80c7b97d18e1d3bd2d3d35bb46851ba6cb4a669858585478e1cd9be7dbba78b6e8bbe2194f3e7cf5fb26449fbf6ed939393131313c3c2c2424242ac566b7e7e7e6666e6fefdfbb76cd952b655f5fa85de9dbcce9d3bd7f50266012dbd9933671e3f7ebc63c78e0909092e6ec1b879f3e69d3b7796d6f0860d1b868585198dc6c2c2c2828282dcdcdc43870eeddbb7efc081035229570aefbefbee9e3d7b76eddab579f3e6d1d1d1212121c5c5c53939397bf7ee5dbb76ed82050b7c992ee251052b29293975ead4fefdfb57af5ebd60c1021f07e8a21653a44aef3e01a032cd9f3fbf8edc860910ee500f0000410800004108000041080000410800004108000041080000410800004108002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100f03385220050e3c4c6c65208f017938874efde9d820050532c5bb68c4280d0350a0000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108002008290200004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800807e0a450000552236369642a80e4c22d2b163470a02002ad3ba75eb2804a16b14000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000401052040000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100000821000008210000082100080caa150040000afc5c6c6d6f4af601291d4d4547e4b0080a7b66ddb26748d0200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020008428a0000401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200401002004010020040100200000000aa35454492929228080080d0350a000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004108000041080000410800004158a73c75b375c9fb2563cf5345a4619cb6f6b3924ead348a0500aa0953157e764a236dfa2b96d27f7f3bdb30e90353352ca0c119ea5bf75a4bff3df201f3f6fd8a472f6fd554bb74a02a228f5d6f359b8c59b94a9059b2726b6765f2b1ac6ad096bc75af7570866aff73f87de69d07955a5cc295fc7d1d5b86529a264525722c4b59bf53f971ae61c9068ee0bd2c49473655da5f1954ad3678f69b9646f19a88fcf68fe181b77d4d84fe9dd5290f9cde5fee7ad5f4d7f27fabcdbc772cf5633511c92b941e3704519f022b234d2bb6c890bbcdf3561bfe3bdef6e21dd6a327957d47144aa6e68a0a977ee9aae32323faa87c5fd7367f5d52fabf3b2fb579b10d8a22a1c192dc501bde5bfd78a2f5da0b6dde7d17d79be1e346a2ba59bdcda09de97debd2fadf7eb8c6095a690a8a4844a8a42669046160454768bb0e2afb8f2977ffcff4fb62435ea1bcf2b59162a9d1ceefa99acf3e541dd1475514be6f407c3bdbd0666c50bb7141973f6a3e9577fac1ff5c6e0b0ba1267a53928effab6ea7837e97932ff6ae8b2ea9ff1ebd3986a288744ed54cd40f37a7ea2b0c6dc67a5f5da6fc6c9cf2b351448a2d72cf1b94766d30a2efe9d385128b049945441ac56b5d5a6b2bb728d5bc36d6b8ef6ba76ab26e873263b1a1f45a7bb0595a34d6d6efa467056eacdaaab46ca28948dbe65ab0598a2da5c9a78a884d155515b349bab4564dd5fc3a537c8c76c725b676cd348b4d566e31bcf2b571c701c5e9f96306abed9a6bd1115a5ea11c3caeacdba1cc5a6658b6d1a03aa47e5ab2366e882d234d6b18a7d954d97358f97db1e1fbbf8db905ce9fd8b2b176fd085bcb26dace83caa50f9b5d5c9571f19e765d5b6b6387d8baa46a71d19a4d9543c79585eb0d9fff613870cc791f4e6fa58d1d62ebda5a4b88d16caaec3fa6cc5b65f87486e1448ee2e997f5b148f56fb37efadfd375a9a6256b3f3f6f716c1ff30b65f76165ee2ac3e7bf1bf30a035e3f1b27685d524f97f567bf1baf1a660b09121119d9c7b6728bc945b12735d06ebec8969aa41516cb3f6b0dfffbd67838d3e36277511b7596f097932ca587c3abb62a574e32fbebfbbad88972f3959eedff3d18bfe312db1d979c4ed68177988f9cf4b25215977856c73e9e6875b119cfdd66d3b3916e0b3940cd57a5b5bd3eb6a51eed9e6693dc38c276717f35314e3b7252f979aee1bd5fcbe92df371975fb5cd3066b05afa71ed5b9c3e7aeb9caa89c8b67d4ab145d25b69d5fd8c70547ff5da0b6ca59d30212203baa81d5a68c3fecf6cfff263cf531fbbde6a7f7e4c84c44468ed9a6b63cf53af78ccbc76fbe93a77d345b6bbc7d88c0eddc0ed53b4f629b6c83079fdbbb38afecaa1b6cb079fde1f0c2ef7503deff99fcb6db75c7cd6c586164db4164d6c970db2ddfb8669ceaa7f5f3ce132dbada36c8edd4da94db5d4a6b6d103d59b9f376ddaade8ffb23e16a9fe6dd64fff7beaffa5ecbf516498746ca1756c61bba8afead87b1620231d7a057ffbc7d0bc91563a8a64584ff5e94fc4622dff55970f56af1c7aba04428264441ff59cf6dab8c74dfbcf34a03e167b207e35afbfaffe9d483f8322ed52b4f3cf39fdb6bb0f294e8912b812f0fa23fcd57c550ebfb7a5ae774f83226fde63eddff9f40fdab4be36618cad5d8ae6b6c278bacbafdeaa38f488aa2bb718c3432535492bbd82585422e9ad6c8d13aa77105e71aeedff5e372d5a6f18d5dff6dff13611898bd6460fb07df6fbe912bff682d3f5f2e5af8cdffc65149126095ae754edc25e36f5cce1ddd01eea3d579c7edadaedcab39f99b6ef571ac6697d3b9573c17f747ff5d94f8d33169d751e56969ef71cd147b5ef369ffd6e7cef174344983c738bb56b9a161a2cafde6d1d7e9ff9e07145442ee8a5de36da567aaafef4c7a6e98b0ce121da23d7d90667a87151dadbf75acfbfc75c54a2ebcbfa58a4fab7d9838e35ddefa9a754b7ec551cfb0623c3a473aafadc6dd67a5192dc50bb61b8edd56f3cbe04bbea9392d0e0d39bf7dc676e5e3efccc38917d47956dfb95bf961b4a83212a5cfa77561d87a59ddd26daee7ad5b474a3a1677bf585dbada1c1121fa34dbad176c3b326df8b3d10bf9a2fdfb7dc9d68f3d7a7cfe0defed1f8d60f1efc46970f562f1f7cd6d9dfc6ddcabd6f981ccf51f494c075cf985c6c86ebffea5d21fba5f9f2bdc6ba28c91fe7181e79cfe4c7b654ffee79d920d59e829f4c37be37d51817adbd7c97b5619cf389b08fbbfcbea34a66b6121fa3894869df467a2bb5346e576d558a4ae4fae1d57e1ee1e77f18672e35e416c867bf1b73f2cf1c8535d61c87a294fe233b57292c92fc42d9ba4ff9e62fc3d54f9aedd70f6e1d75fa973b9527373d6f5eb743292c96dd8794cf7e37da6ba4dd57b38c9fff61749d823adff38611a79fb3ef88f2fce7c61339cade23ca7f279fde814382e4aaa1a7ebc14d234f3f73fa42c3377f19720be4c84965d287a7dfa7619c766e3755e797f5b148f56fb37efadfd3a35faa546e81cc5f63987be660bc77c7c08ede6c9fa2a5343a5d567f2e3388c89c55069beddf93a78a5ef8c54ce35fcb0db905f2e732c357b34e7f975e1dd4a6f535df8b3d10bf9a2fdf57e74ee4b5e4865a9fb38f62035702be7c845f9a2fa9c4617dfe6d4b5def9e579c67b307d58b5f1ab37265c701e5890fdd9f9879b1cbafdaa69c1914a32acae97ed1d2c7576f3354fd3c42b7166ff8b73664e72951e19a88c444fefb84adfb0cdddbaa22f2f42dd647ae933d87955d079555db943f169f3e1a0d0f95b4e4d35f7bde1a83e3d5bb72cd5fe3befee979cf8850699d74fa394b362af621bcfb8f29873395c6095ae979ba88d1f1dd46f65547f62d29b7977cda42f75fd6c722d5bfcdfa7f41efcac1f52fd52f5d1d3d406dd75c8b8fd142ce1e3892101be07ed1beffee75a52743a7f264f91643cf76aa88f4efac468649b95bbe64e3bfc5be6c9372c3887f93262b57f1a5d83dfdd5f45c17f4f1fbead989c493b18ea5338c1bc56b0f5f631b9ca14684ca23d7daf61e56fe59670850bdf5b190fdd57c89bf478dba98abedafb654cfee69369dee9c1491e59bfe2dcfd5db14fb802c3feef2abb62a43ba9786bda4343a7dcdfbe849a5f422fd9ec34ab3c4ea3d7de2e4a97f6b83adbc893dcf7ffeefc8949020494bd62ee8a53e72ad6dd6eb968e2d3511890efff7f8eb988ecbf299d9ee9fa3e73da31c9e939d77d6734ee6d80fc19cdfade2e8d5f47c591f8b54ff368b0753d0bc290717bfd40d236cef3e681dda436d52df79971011b32980030c8c06b9e0cc35aae3d9cada1dca998438fd8f20b30ceb59fef1e92987ef9e9dab384ed1f3b1d803f1abf9f87df5ec445e3894a93cfefebf4933e6cc65c8c095808f85ec7bf35599fcd296eadc3d2342ffbd78ec549ea7f215bfeff2abb71a1c2776776ca93a9e26aedaaa54f73342b75f71f31ee5dc094143baab9d53d566895a4a632d264244242c44ee1b671dffa4d9b158ebd7d37cff44a79faaa2f7cc71784e4cc459cf898db4378eceeff6fe54a38bfe6eb75fd6c722d5bfcde2c13c1e6fcaa1a252359be4f6d1367b693cf88e69d721c56693676fb58eeaef7ddf57976b754d48e8dd518d8b3ebd610931daa6af4aca1b5a62fbfe6f4305fd4ea7bf604ce4bfdf2ea7c0d7620fc4afe6e3f70d5c137e2247292c96d2cb634d1b68812e011f0bd9f7e6cbc71aeb11dfdb52fdbb675ea1a8dae92c742a4fa71303bfecf29bf62845c512127cba4b363c5444648d3d08b719460f500db560cae40f730c13df355d39c9dcebe6a00f7f3b1d24298d4544f20b65cbded35fb87fba1a19e6874fd4f39e7985b2edccd0f61eed34fbb8bb26f5b54609677aa8b71a4adf6debbed3ff796057d568f4fecbfa48ff3607e23df5946a7c8c669f46fdcb7cc3f6fd8acd2606453ab6a88cc3673dcba9744dd312e3cbd998ee6dfe7db07bdb7fffbd61a7e263b17bfaf22f27594a174ff972922570dfb79c23b033cf32f8d0e4c4456ba529585a61bc2801d79b51d17f0dc4ae51097b7425b7a5fa774f8b55b69d69f4bab5f9b73cd35b694efda27ed9e5ad3659b7d360bfcce4f47b950e2badd941f8d6bdd6fbafb465b4d112e335b3491262b4e486da99fe19b14f69b7f75dbcf790a5630b2d2458921a6ad75c60bbe6029bd7d3e4ddbea7bd1a2537d41eb8d2562f4a921a6acfde6a2d3d0e2ab6c897b34e17fe076766cfb46ca2bd74a7b579232dc82c0de3b4aeadb53b2eb1fdfcbca5f4d04ccf97f591fe6d0ec47bba2dd5ac1ca5f84ceb3da4bbdaa09e1617a53d729db5459380076158889c7b66b1cd198b9c57e8187e9fd9be12d888dee5e4c7d5c34e5fdc1a9ca18e3d334c60c90643e9f4091f8b3d10bf9a8fdfb79c3ef99c7fa7e279773c9a18af3d71a3cde14aa4c18b1270bd192efe6b200ab912f6e8ca6c4b3dda3dbf9b7dfaad921a6af78db3c5464a8b26dae337384fc7f1d72ebf6aeb593dae45c5b2f94ca8ef3aa464e54acd5eeba4619c363843bd7eb8adec3a14f6df6ce652c3abdf18ff73b9cda0487a2beddba72d65f3cc537adef3d70586d4a6c6d2c166d75e68735c1db1a858ee7bcb649f843b6da121a5b1f1d68b6d8a22e7f754cf2f73dda5f48849cf97f591fe6d0ec47bba2dd5a212f96c86f1a68b6ca5e72273dfb688c89193cadf2b0d83ba0676bce879ddd59033e7227fad706ef2761e54f61e514a1b8e917dd4f7a63aff1cbfcc37dae759db7bf91effd0e897620fc4afe6e3f72debef95ca65833411e9de565df66189886cdcad5cfab0d98b41ff22b276bbf2d91f462f4ac0f566b8f8af8128e44ad8a3dd96e46513cd1b76297e694b3dda3dbffdcb30b0aba174dec5f5c36da59f3b7b852126421c6750f86b975fbdedac5f67dd4e83e355dbd5db0c353b086f7fc93438431bd0456dd650ab5f4f331ae478b6b2669bf2c54ca3e3377f7faa71c11ac395436d19695ac37a9a4d953d4794df171bec47255ed0f39e2f7f659cb7da30f63c5be7d2a5286c72e884b268bde1f3df0dfb8e9ef5c3bcf19d71ee4ac315e7d9bab6d64afbdf8f672b878e2b8b372873561a4aef56a1f3cbfa48ff3607e23ddd96eaffbe35ee3daa5c35d4d6aca156502cffac33bcf295f1f64b02be44b27daa80c52a0bd618ca5dfcac74676ed1446bd34cdbbc47711ab0b7788372f3c5b6d4a65a71892c586b78ed5ba3e3b4331f8bddefbf9aa7dfd7ed1bbef085c96ab30eecaa25c46846affaa1ac363995af6cdfafcc5a6af8fe6f83d5e64d09b8de0cd7ffd5ef855c397b7465b6a5fa774f55933b5f31dd38d236aa9fdaa09e76f4a4f2d33cc37b538db35e73eeb1f7cb2ebf7a9bc17e55b26c2eaedaaa282292949424f0c1b821b6bbc7d846ffd7fb69cb106e4a0540b8316f8df5dd6ca3c120dcba050008c23a2a314e13917a519404000877a8af5b5ebcc33aa28f6ab5c9ce83cadb3f72a34100a879b846080010ba4601002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801002008010020080100200801000000003584121b1b4b29000084ae5100000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200000842000008420000084200002ad3ff03157ff7c83cd47e730000000049454e44ae426082', 'hex') WHERE numero_edicao = 10;
