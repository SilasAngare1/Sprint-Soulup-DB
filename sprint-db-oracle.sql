-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-05-22 16:48:34 BRT
--   site:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE CHECKPOINT 
    ( 
     id_checkpoint      INTEGER  NOT NULL , 
     nr_latitude        NUMBER (10,7)  NOT NULL , 
     nr                 NUMBER (10,7)  NOT NULL , 
     nr_velocidade_kmh  NUMBER (5,2) , 
     Attribute_5        DATE  NOT NULL , 
     JORNADA_id_jornada INTEGER  NOT NULL 
    ) 
;

ALTER TABLE CHECKPOINT 
    ADD CONSTRAINT CHECKPOINT_PK PRIMARY KEY ( id_checkpoint ) ;

CREATE TABLE JORNADA 
    ( 
     id_jornada               INTEGER  NOT NULL , 
     dt_inicio                DATE  NOT NULL , 
     dt_fim                   DATE , 
     nr_distancia_km          NUMBER (6,2) , 
     nr_co2_evitado_kg        NUMBER (6,3) , 
     nt_score_coinfiabilidade INTEGER , 
     ds_classificacao_score   VARCHAR2 (10 CHAR) , 
     ds_status                VARCHAR2 (15 CHAR)  NOT NULL , 
     USUARIO_id_usuario       INTEGER  NOT NULL , 
     LINHA_ONIBUS_id_linha    INTEGER  NOT NULL , 
     PONTUACAO_id_pontuacao   INTEGER  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX JORNADA__IDX ON JORNADA 
    ( 
     PONTUACAO_id_pontuacao ASC 
    ) 
;

ALTER TABLE JORNADA 
    ADD CONSTRAINT JORNADA_PK PRIMARY KEY ( id_jornada ) ;

CREATE TABLE LINHA_ONIBUS 
    ( 
     id_linha         INTEGER  NOT NULL , 
     cd_linha_sptrans VARCHAR2 (20 CHAR)  NOT NULL , 
     nm_linha         VARCHAR2 (200 CHAR)  NOT NULL , 
     ds_sentido       VARCHAR2 (100 CHAR) , 
     ds_tipo          VARCHAR2 (50 CHAR) 
    ) 
;

ALTER TABLE LINHA_ONIBUS 
    ADD CONSTRAINT LINHA_ONIBUS_PK PRIMARY KEY ( id_linha ) ;

CREATE TABLE MISSAO 
    ( 
     id_missao       INTEGER  NOT NULL , 
     nm_missao       VARCHAR2 (150 CHAR)  NOT NULL , 
     ds_missao       VARCHAR2 (500 CHAR) , 
     nr_pontos_bonus INTEGER  NOT NULL , 
     dt_inicio       DATE  NOT NULL , 
     dt_fim          DATE  NOT NULL , 
     ds_tipo         VARCHAR2 (50 CHAR) 
    ) 
;

ALTER TABLE MISSAO 
    ADD CONSTRAINT MISSAO_PK PRIMARY KEY ( id_missao ) ;

CREATE TABLE PONTUACAO 
    ( 
     id_pontuacao       INTEGER  NOT NULL , 
     nr_pontos_base     NUMBER (8,2)  NOT NULL , 
     nr_bonus_aplicado  NUMBER (4,2) , 
     nr_pontos_total    NUMBER (8,2)  NOT NULL , 
     nr_pontos_total_1  VARCHAR2 (15 CHAR)  NOT NULL , 
     dt_pontuacao       DATE  NOT NULL , 
     USUARIO_id_usuario INTEGER  NOT NULL 
    ) 
;

ALTER TABLE PONTUACAO 
    ADD CONSTRAINT PONTUACAO_PK PRIMARY KEY ( id_pontuacao ) ;

CREATE TABLE RANKING 
    ( 
     id_ranking         INTEGER  NOT NULL , 
     nr_posicao         INTEGER  NOT NULL , 
     nr_pontos_periodo  NUMBER (10,2)  NOT NULL , 
     ds_periodo         VARCHAR2 (10 CHAR)  NOT NULL , 
     dt_referencia      DATE  NOT NULL , 
     USUARIO_id_usuario INTEGER  NOT NULL 
    ) 
;

ALTER TABLE RANKING 
    ADD CONSTRAINT RANKING_PK PRIMARY KEY ( id_ranking ) ;

CREATE TABLE USUARIO 
    ( 
     id_usuario      INTEGER  NOT NULL , 
     nm_usuario      VARCHAR2 (150 CHAR)  NOT NULL , 
     ds_email        VARCHAR2 (200 CHAR)  NOT NULL , 
     ds_senha        VARCHAR2 (255 CHAR)  NOT NULL , 
     nr_telefone     VARCHAR2 (20 CHAR) , 
     dt_cadastro     DATE  NOT NULL , 
     nr_total_pontos INTEGER 
    ) 
;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE USUARIO_MISSAO 
    ( 
     id_usuario_missao  INTEGER  NOT NULL , 
     ds_status          VARCHAR2 (15 CHAR)  NOT NULL , 
     ds_inicio          DATE  NOT NULL , 
     dt_conclusao       DATE , 
     nr_pontos_obtidos  INTEGER , 
     USUARIO_id_usuario INTEGER  NOT NULL , 
     MISSAO_id_missao   INTEGER  NOT NULL 
    ) 
;

ALTER TABLE USUARIO_MISSAO 
    ADD CONSTRAINT USUARIO_MISSAO_PK PRIMARY KEY ( id_usuario_missao ) ;

ALTER TABLE CHECKPOINT 
    ADD CONSTRAINT CHECKPOINT_JORNADA_FK FOREIGN KEY 
    ( 
     JORNADA_id_jornada
    ) 
    REFERENCES JORNADA 
    ( 
     id_jornada
    ) 
;

ALTER TABLE JORNADA 
    ADD CONSTRAINT JORNADA_LINHA_ONIBUS_FK FOREIGN KEY 
    ( 
     LINHA_ONIBUS_id_linha
    ) 
    REFERENCES LINHA_ONIBUS 
    ( 
     id_linha
    ) 
;

ALTER TABLE JORNADA 
    ADD CONSTRAINT JORNADA_PONTUACAO_FK FOREIGN KEY 
    ( 
     PONTUACAO_id_pontuacao
    ) 
    REFERENCES PONTUACAO 
    ( 
     id_pontuacao
    ) 
;

ALTER TABLE JORNADA 
    ADD CONSTRAINT JORNADA_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

ALTER TABLE PONTUACAO 
    ADD CONSTRAINT PONTUACAO_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

ALTER TABLE RANKING 
    ADD CONSTRAINT RANKING_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;

ALTER TABLE USUARIO_MISSAO 
    ADD CONSTRAINT USUARIO_MISSAO_MISSAO_FK FOREIGN KEY 
    ( 
     MISSAO_id_missao
    ) 
    REFERENCES MISSAO 
    ( 
     id_missao
    ) 
;

ALTER TABLE USUARIO_MISSAO 
    ADD CONSTRAINT USUARIO_MISSAO_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_id_usuario
    ) 
    REFERENCES USUARIO 
    ( 
     id_usuario
    ) 
;



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                             8
-- CREATE INDEX                             1
-- ALTER TABLE                             16
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
