-- Sistema Hemocentro: tabelas e triggers (MySQL 8.0.16 ou mais novo).
-- Rode uma vez. Se o banco já existir, o script para no primeiro comando e não altera nada.

CREATE DATABASE hemocentro_chaps CHARACTER SET utf8mb4;
USE hemocentro_chaps;

-- Uma linha por tipo sanguíneo. Só as triggers alteram a quantidade.
CREATE TABLE ESTOQUE (
    tipo_sanguineo VARCHAR(3)    PRIMARY KEY,
    qtd_sangue     DECIMAL(10,1) NOT NULL DEFAULT 0,
    CONSTRAINT ck_estoque_qtd CHECK (qtd_sangue >= 0)
);

INSERT INTO ESTOQUE (tipo_sanguineo) VALUES
    ('A+'), ('A-'), ('B+'), ('B-'), ('AB+'), ('AB-'), ('O+'), ('O-');

CREATE TABLE DOADOR (
    id_doador      INT AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    idade          INT          NOT NULL,
    telefone       VARCHAR(20),
    tipo_sanguineo VARCHAR(3)   NOT NULL,
    peso           DECIMAL(5,1) NOT NULL,
    CONSTRAINT fk_doador_tipo FOREIGN KEY (tipo_sanguineo) REFERENCES ESTOQUE (tipo_sanguineo),
    CONSTRAINT ck_doador_idade CHECK (idade > 0),
    CONSTRAINT ck_doador_peso CHECK (peso > 0)
);

-- Sem ON DELETE CASCADE de propósito: no MySQL, a exclusão em cascata não dispara triggers,
-- e o estoque ficaria errado. Um doador com doações não pode ser excluído.
CREATE TABLE DOACAO (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    id_doador   INT          NOT NULL,
    qtd_sangue  DECIMAL(6,1) NOT NULL,
    data_coleta DATE         NOT NULL,
    CONSTRAINT fk_doacao_doador FOREIGN KEY (id_doador) REFERENCES DOADOR (id_doador),
    CONSTRAINT ck_doacao_qtd CHECK (qtd_sangue > 0)
);

DELIMITER $$

-- Doação nova: soma no tipo sanguíneo do doador.
CREATE TRIGGER trg_doacao_insert AFTER INSERT ON DOACAO
FOR EACH ROW
BEGIN
    UPDATE ESTOQUE SET qtd_sangue = qtd_sangue + NEW.qtd_sangue
    WHERE tipo_sanguineo = (SELECT tipo_sanguineo FROM DOADOR WHERE id_doador = NEW.id_doador);
END$$

-- Doação corrigida: tira a quantidade antiga e soma a nova (o doador também pode mudar).
-- A soma vem antes, para o estoque nunca passar por um valor negativo.
CREATE TRIGGER trg_doacao_update AFTER UPDATE ON DOACAO
FOR EACH ROW
BEGIN
    UPDATE ESTOQUE SET qtd_sangue = qtd_sangue + NEW.qtd_sangue
    WHERE tipo_sanguineo = (SELECT tipo_sanguineo FROM DOADOR WHERE id_doador = NEW.id_doador);

    UPDATE ESTOQUE SET qtd_sangue = qtd_sangue - OLD.qtd_sangue
    WHERE tipo_sanguineo = (SELECT tipo_sanguineo FROM DOADOR WHERE id_doador = OLD.id_doador);
END$$

-- Doação excluída: devolve a quantidade.
CREATE TRIGGER trg_doacao_delete AFTER DELETE ON DOACAO
FOR EACH ROW
BEGIN
    UPDATE ESTOQUE SET qtd_sangue = qtd_sangue - OLD.qtd_sangue
    WHERE tipo_sanguineo = (SELECT tipo_sanguineo FROM DOADOR WHERE id_doador = OLD.id_doador);
END$$

-- Tipo sanguíneo do doador corrigido: as doações dele mudam de linha no estoque.
CREATE TRIGGER trg_doador_update AFTER UPDATE ON DOADOR
FOR EACH ROW
BEGIN
    DECLARE total DECIMAL(10,1);

    IF NEW.tipo_sanguineo <> OLD.tipo_sanguineo THEN
        SELECT COALESCE(SUM(qtd_sangue), 0) INTO total FROM DOACAO WHERE id_doador = NEW.id_doador;
        UPDATE ESTOQUE SET qtd_sangue = qtd_sangue + total WHERE tipo_sanguineo = NEW.tipo_sanguineo;
        UPDATE ESTOQUE SET qtd_sangue = qtd_sangue - total WHERE tipo_sanguineo = OLD.tipo_sanguineo;
    END IF;
END$$

DELIMITER ;
