CREATE TABLE EXAMES (
    id               NUMBER(19)    NOT NULL,
    paciente_id      NUMBER(19)    NOT NULL,
    tipo_exame       VARCHAR2(30)  NOT NULL,
    descricao        VARCHAR2(500) NOT NULL,
    data_realizacao  DATE          NOT NULL,
    resultado        VARCHAR2(1000),
    laboratorio      VARCHAR2(200),
    CONSTRAINT pk_exames PRIMARY KEY (id),
    CONSTRAINT fk_exames_paciente FOREIGN KEY (paciente_id) REFERENCES PACIENTES(id),
    CONSTRAINT ck_exames_tipo CHECK (tipo_exame IN ('SANGUE', 'IMAGEM', 'URINA', 'CARDIOLOGICO', 'OUTROS'))
);

CREATE SEQUENCE seq_exames
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
