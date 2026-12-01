-- =====================================================================
--  BATALHA DA ESCADA
--  02_objetos.sql  ->  TRIGGERS, PROCEDURES e VIEWS
--  Rodar DEPOIS do 01_schema.sql
-- =====================================================================


-- =====================================================================
-- FUNÇÕES AUXILIARES
-- =====================================================================

-- Próxima fase do torneio (NULL depois da FINAL)
CREATE OR REPLACE FUNCTION fn_proxima_fase(p_fase VARCHAR)
RETURNS VARCHAR AS $$
BEGIN
   RETURN CASE p_fase
            WHEN 'OITAVAS'   THEN 'QUARTAS'
            WHEN 'QUARTAS'   THEN 'SEMIFINAL'
            WHEN 'SEMIFINAL' THEN 'FINAL'
            ELSE NULL
          END;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Colocação final de quem PERDE em cada fase
--   perdeu nas oitavas -> 9º | quartas -> 5º | semi -> 3º | final -> 2º (vice)
CREATE OR REPLACE FUNCTION fn_colocacao_perdedor(p_fase VARCHAR)
RETURNS INT AS $$
BEGIN
   RETURN CASE p_fase
            WHEN 'OITAVAS'   THEN 9
            WHEN 'QUARTAS'   THEN 5
            WHEN 'SEMIFINAL' THEN 3
            WHEN 'FINAL'     THEN 2
          END;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Pontos do ranking por colocação
CREATE OR REPLACE FUNCTION fn_pontos_colocacao(p_colocacao INT)
RETURNS INT AS $$
BEGIN
   RETURN CASE p_colocacao
            WHEN 1 THEN 10   -- campeão
            WHEN 2 THEN 7    -- vice
            WHEN 3 THEN 5    -- semifinalista
            WHEN 5 THEN 3    -- quartas
            WHEN 9 THEN 1    -- oitavas (participação)
            ELSE 0
          END;
END;
$$ LANGUAGE plpgsql IMMUTABLE;


-- =====================================================================
-- TRIGGER 1 - VALIDAÇÃO DO VOTO  (BEFORE INSERT/UPDATE em voto_jurado)
-- Regra que a FK sozinha não garante: o jurado só pode votar em um dos
-- dois MCs que estão disputando aquele confronto.
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_valida_voto()
RETURNS TRIGGER AS $$
DECLARE
   v_mc1 INT;
   v_mc2 INT;
BEGIN
   SELECT c.id_mc_1, c.id_mc_2 INTO v_mc1, v_mc2
     FROM round r
     JOIN chave_confronto c ON c.id_confronto = r.id_confronto
    WHERE r.id_round = NEW.id_round;

   IF NEW.id_mc_votado NOT IN (v_mc1, v_mc2) THEN
      RAISE EXCEPTION 'Voto inválido: o MC votado não participa deste confronto.';
   END IF;
   RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_valida_voto
BEFORE INSERT OR UPDATE ON voto_jurado
FOR EACH ROW EXECUTE FUNCTION fn_valida_voto();


-- =====================================================================
-- TRIGGER 2 - VOTO DEFINE O VENCEDOR DO ROUND (AFTER em voto_jurado)
-- Cada round tem 3 jurados. Quando um MC chega a 2 votos no round
-- (maioria), ele é gravado como vencedor_round.
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_atualiza_vencedor_round()
RETURNS TRIGGER AS $$
DECLARE
   v_id_round INT;
   v_vencedor INT;
BEGIN
   -- no DELETE só existe OLD; no INSERT/UPDATE usamos NEW
   IF TG_OP = 'DELETE' THEN
      v_id_round := OLD.id_round;
   ELSE
      v_id_round := NEW.id_round;
   END IF;

   SELECT id_mc_votado INTO v_vencedor
     FROM voto_jurado
    WHERE id_round = v_id_round
    GROUP BY id_mc_votado
   HAVING COUNT(*) >= 2;

   UPDATE round
      SET vencedor_round = v_vencedor
    WHERE id_round = v_id_round
      AND vencedor_round IS DISTINCT FROM v_vencedor;   -- só atualiza se mudou

   RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_voto_define_round
AFTER INSERT OR UPDATE OR DELETE ON voto_jurado
FOR EACH ROW EXECUTE FUNCTION fn_atualiza_vencedor_round();


-- =====================================================================
-- TRIGGER 3 - NÃO DEIXA CRIAR ROUND EM CONFRONTO JÁ DECIDIDO
-- (BEFORE INSERT em round)  -> ex.: 2x0 não tem 3º round
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_valida_round()
RETURNS TRIGGER AS $$
BEGIN
   IF EXISTS (SELECT 1 FROM chave_confronto
               WHERE id_confronto = NEW.id_confronto
                 AND id_vencedor IS NOT NULL) THEN
      RAISE EXCEPTION 'Este confronto já foi decidido; não é possível criar novo round.';
   END IF;
   RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_valida_round
BEFORE INSERT ON round
FOR EACH ROW EXECUTE FUNCTION fn_valida_round();


-- =====================================================================
-- TRIGGER 4 - ROUND DEFINE O VENCEDOR DO CONFRONTO (AFTER em round)
-- Melhor de 3: quem vence 2 rounds vence o confronto -> grava
-- chave_confronto.id_vencedor
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_atualiza_vencedor_confronto()
RETURNS TRIGGER AS $$
DECLARE
   v_id_confronto INT;
   v_vencedor     INT;
BEGIN
   IF TG_OP = 'DELETE' THEN
      v_id_confronto := OLD.id_confronto;
   ELSE
      v_id_confronto := NEW.id_confronto;
   END IF;

   SELECT vencedor_round INTO v_vencedor
     FROM round
    WHERE id_confronto = v_id_confronto
      AND vencedor_round IS NOT NULL
    GROUP BY vencedor_round
   HAVING COUNT(*) >= 2;

   UPDATE chave_confronto
      SET id_vencedor = v_vencedor
    WHERE id_confronto = v_id_confronto
      AND id_vencedor IS DISTINCT FROM v_vencedor;

   RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_round_define_confronto
AFTER INSERT OR UPDATE OF vencedor_round OR DELETE ON round
FOR EACH ROW EXECUTE FUNCTION fn_atualiza_vencedor_confronto();


-- =====================================================================
-- TRIGGER 5 - AVANÇA O VENCEDOR NA CHAVE (AFTER UPDATE em chave_confronto)
-- Quando o confronto ganha um vencedor:
--   a) grava a colocação final do perdedor na inscrição (e do campeão na final)
--   b) se o confronto "irmão" (ex.: chaves 1 e 2) também já terminou,
--      cria o confronto da próxima fase com os dois vencedores
--      ordem da próxima fase = (ordem + 1) / 2   -> 1,2 -> 1 | 3,4 -> 2 ...
-- Um resultado já definido não pode ser alterado (protege o histórico).
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_avanca_chave()
RETURNS TRIGGER AS $$
DECLARE
   v_perdedor      INT;
   v_ordem_irma    INT;
   v_vencedor_irma INT;
   v_prox_fase     VARCHAR(20);
BEGIN
   IF OLD.id_vencedor IS NOT DISTINCT FROM NEW.id_vencedor THEN
      RETURN NULL;                       -- nada mudou
   END IF;

   IF OLD.id_vencedor IS NOT NULL THEN
      RAISE EXCEPTION 'O confronto % já tem vencedor definido e não pode ser alterado.', OLD.id_confronto;
   END IF;

   IF NEW.id_vencedor IS NULL THEN
      RETURN NULL;
   END IF;

   -- a) colocação final
   v_perdedor := CASE WHEN NEW.id_vencedor = NEW.id_mc_1 THEN NEW.id_mc_2 ELSE NEW.id_mc_1 END;

   UPDATE inscricao SET colocacao_final = fn_colocacao_perdedor(NEW.fase)
    WHERE id_edicao = NEW.id_edicao AND id_mc = v_perdedor;

   IF NEW.fase = 'FINAL' THEN
      UPDATE inscricao SET colocacao_final = 1
       WHERE id_edicao = NEW.id_edicao AND id_mc = NEW.id_vencedor;
      RETURN NULL;                       -- acabou o torneio
   END IF;

   -- b) avanço para a próxima fase
   v_prox_fase  := fn_proxima_fase(NEW.fase);
   v_ordem_irma := CASE WHEN NEW.ordem_chave % 2 = 1 THEN NEW.ordem_chave + 1
                        ELSE NEW.ordem_chave - 1 END;

   SELECT id_vencedor INTO v_vencedor_irma
     FROM chave_confronto
    WHERE id_edicao = NEW.id_edicao
      AND fase = NEW.fase
      AND ordem_chave = v_ordem_irma;

   IF v_vencedor_irma IS NOT NULL THEN
      INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2)
      VALUES (NEW.id_edicao,
              v_prox_fase,
              (NEW.ordem_chave + 1) / 2,
              CASE WHEN NEW.ordem_chave % 2 = 1 THEN NEW.id_vencedor ELSE v_vencedor_irma END,
              CASE WHEN NEW.ordem_chave % 2 = 1 THEN v_vencedor_irma ELSE NEW.id_vencedor END);
   END IF;

   RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_avanca_chave
AFTER UPDATE OF id_vencedor ON chave_confronto
FOR EACH ROW EXECUTE FUNCTION fn_avanca_chave();


-- =====================================================================
-- TRIGGER 6 - SÓ MC INSCRITO E COM CHECK-IN PODE ENTRAR NA CHAVE
-- (BEFORE INSERT em chave_confronto)
-- =====================================================================
CREATE OR REPLACE FUNCTION fn_valida_confronto()
RETURNS TRIGGER AS $$
BEGIN
   IF (SELECT COUNT(*) FROM inscricao
        WHERE id_edicao = NEW.id_edicao
          AND id_mc IN (NEW.id_mc_1, NEW.id_mc_2)
          AND status_check_in = TRUE) < 2 THEN
      RAISE EXCEPTION 'Os dois MCs precisam estar inscritos nesta edição e com check-in feito.';
   END IF;
   RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_valida_confronto
BEFORE INSERT ON chave_confronto
FOR EACH ROW EXECUTE FUNCTION fn_valida_confronto();


-- =====================================================================
-- PROCEDURE 1 - sp_fechar_edicao(id_edicao)
-- Ao final de uma edição, calcula e distribui os pontos no ranking anual.
--   10 pts campeão | 7 vice | 5 semifinal | 3 quartas | 1 oitavas
-- O ranking do ANO é recalculado a partir de todas as edições já
-- encerradas daquele ano, então rodar a procedure duas vezes não soma
-- pontos em dobro (é idempotente).
-- Uso:  CALL sp_fechar_edicao(1);
-- =====================================================================
CREATE OR REPLACE PROCEDURE sp_fechar_edicao(p_id_edicao INT)
LANGUAGE plpgsql
AS $$
DECLARE
   v_ano INT;
BEGIN
   SELECT EXTRACT(YEAR FROM data_realizacao)::INT INTO v_ano
     FROM edicao WHERE id_edicao = p_id_edicao;

   IF v_ano IS NULL THEN
      RAISE EXCEPTION 'Edição % não existe.', p_id_edicao;
   END IF;

   IF NOT EXISTS (SELECT 1 FROM chave_confronto
                   WHERE id_edicao = p_id_edicao
                     AND fase = 'FINAL' AND id_vencedor IS NOT NULL) THEN
      RAISE EXCEPTION 'A edição % ainda não terminou (a final não tem vencedor).', p_id_edicao;
   END IF;

   -- recalcula o ranking do ano inteiro
   DELETE FROM ranking_temporada WHERE ano = v_ano;

   INSERT INTO ranking_temporada
          (id_mc, ano, pontos_totais, titulos_ganhos, vitorias_batalhas, derrotas_batalhas)
   SELECT i.id_mc,
          v_ano,
          SUM(fn_pontos_colocacao(i.colocacao_final)),
          COUNT(*) FILTER (WHERE i.colocacao_final = 1),
          (SELECT COUNT(*) FROM chave_confronto c
             JOIN edicao e2 ON e2.id_edicao = c.id_edicao
            WHERE c.id_vencedor = i.id_mc
              AND EXTRACT(YEAR FROM e2.data_realizacao) = v_ano),
          (SELECT COUNT(*) FROM chave_confronto c
             JOIN edicao e2 ON e2.id_edicao = c.id_edicao
            WHERE c.id_vencedor IS NOT NULL
              AND c.id_vencedor <> i.id_mc
              AND i.id_mc IN (c.id_mc_1, c.id_mc_2)
              AND EXTRACT(YEAR FROM e2.data_realizacao) = v_ano)
     FROM inscricao i
     JOIN edicao e ON e.id_edicao = i.id_edicao
    WHERE EXTRACT(YEAR FROM e.data_realizacao) = v_ano
      AND i.colocacao_final IS NOT NULL
      -- só edições encerradas (final com vencedor)
      AND EXISTS (SELECT 1 FROM chave_confronto f
                   WHERE f.id_edicao = e.id_edicao
                     AND f.fase = 'FINAL' AND f.id_vencedor IS NOT NULL)
    GROUP BY i.id_mc;

   RAISE NOTICE 'Ranking de % atualizado com a edição %.', v_ano, p_id_edicao;
END;
$$;


-- =====================================================================
-- PROCEDURE 2 - sp_gerar_chaveamento(id_edicao)
-- Sorteia os confrontos da 1ª fase com os MCs que fizeram check-in.
--   16 MCs -> OITAVAS | 8 -> QUARTAS | 4 -> SEMIFINAL | 2 -> FINAL
-- Uso:  CALL sp_gerar_chaveamento(11);
-- =====================================================================
CREATE OR REPLACE PROCEDURE sp_gerar_chaveamento(p_id_edicao INT)
LANGUAGE plpgsql
AS $$
DECLARE
   v_qtd  INT;
   v_fase VARCHAR(20);
   v_mcs  INT[];
   i      INT;
BEGIN
   IF EXISTS (SELECT 1 FROM chave_confronto WHERE id_edicao = p_id_edicao) THEN
      RAISE EXCEPTION 'A edição % já possui chaveamento.', p_id_edicao;
   END IF;

   -- vetor com os MCs com check-in, em ordem aleatória (sorteio)
   SELECT ARRAY_AGG(id_mc ORDER BY random()) INTO v_mcs
     FROM inscricao
    WHERE id_edicao = p_id_edicao AND status_check_in = TRUE;

   v_qtd := COALESCE(array_length(v_mcs, 1), 0);

   v_fase := CASE v_qtd WHEN 16 THEN 'OITAVAS' WHEN 8 THEN 'QUARTAS'
                        WHEN 4 THEN 'SEMIFINAL' WHEN 2 THEN 'FINAL' END;
   IF v_fase IS NULL THEN
      RAISE EXCEPTION 'São necessários 2, 4, 8 ou 16 MCs com check-in (há %).', v_qtd;
   END IF;

   FOR i IN 1 .. v_qtd / 2 LOOP
      INSERT INTO chave_confronto (id_edicao, fase, ordem_chave, id_mc_1, id_mc_2)
      VALUES (p_id_edicao, v_fase, i, v_mcs[2*i - 1], v_mcs[2*i]);
   END LOOP;
END;
$$;


-- =====================================================================
-- VIEW 1 - vw_leaderboard : Top 10 de cada temporada (junta MC + ranking)
-- Por ser uma view, é sempre calculada na hora -> "tempo real".
-- Desempate: pontos > títulos > vitórias > menos derrotas
-- Uso:  SELECT * FROM vw_leaderboard WHERE ano = 2026;
-- =====================================================================
CREATE OR REPLACE VIEW vw_leaderboard AS
SELECT *
  FROM (SELECT RANK() OVER (PARTITION BY r.ano
                            ORDER BY r.pontos_totais DESC, r.titulos_ganhos DESC,
                                     r.vitorias_batalhas DESC, r.derrotas_batalhas ASC) AS posicao,
               r.ano,
               m.id_mc,
               m.vulgo,
               m.regiao_administrativa,
               r.pontos_totais,
               r.titulos_ganhos,
               r.vitorias_batalhas,
               r.derrotas_batalhas,
               ROUND(100.0 * r.vitorias_batalhas
                     / NULLIF(r.vitorias_batalhas + r.derrotas_batalhas, 0), 1) AS aproveitamento_pct
          FROM ranking_temporada r
          JOIN mc m ON m.id_mc = r.id_mc) t
 WHERE posicao <= 10;


-- =====================================================================
-- VIEW 2 - vw_confrontos : confrontos com nomes e placar de rounds
-- (usada na tela de chaveamento)
-- =====================================================================
CREATE OR REPLACE VIEW vw_confrontos AS
SELECT c.id_confronto,
       e.id_edicao,
       e.numero_edicao,
       c.fase,
       c.ordem_chave,
       m1.vulgo AS mc_1,
       m2.vulgo AS mc_2,
       (SELECT COUNT(*) FROM round r WHERE r.id_confronto = c.id_confronto
                                       AND r.vencedor_round = c.id_mc_1) AS rounds_mc_1,
       (SELECT COUNT(*) FROM round r WHERE r.id_confronto = c.id_confronto
                                       AND r.vencedor_round = c.id_mc_2) AS rounds_mc_2,
       mv.vulgo AS vencedor
  FROM chave_confronto c
  JOIN edicao e   ON e.id_edicao = c.id_edicao
  JOIN mc m1      ON m1.id_mc = c.id_mc_1
  JOIN mc m2      ON m2.id_mc = c.id_mc_2
  LEFT JOIN mc mv ON mv.id_mc = c.id_vencedor;
