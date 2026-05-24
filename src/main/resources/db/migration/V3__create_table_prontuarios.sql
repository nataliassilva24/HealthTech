CREATE TABLE PRONTUARIOS (
    id               NUMBER(19)    NOT NULL,
    paciente_id      NUMBER(19)    NOT NULL,
    medico_id        NUMBER(19)    NOT NULL,
    data_atendimento DATE          NOT NULL,
    diagnostico      VARCHAR2(500) NOT NULL,
    prescricao       VARCHAR2(1000),
    observacoes      VARCHAR2(1000),
    CONSTRAINT pk_prontuarios PRIMARY KEY (id),
    CONSTRAINT fk_prontuarios_paciente FOREIGN KEY (paciente_id) REFERENCES PACIENTES(id),
    CONSTRAINT fk_prontuarios_medico   FOREIGN KEY (medico_id)   REFERENCES USUARIOS(id)
);

CREATE SEQUENCE seq_prontuarios
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
