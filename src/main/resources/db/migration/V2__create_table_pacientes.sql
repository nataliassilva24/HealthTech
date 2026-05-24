CREATE TABLE PACIENTES (
    id               NUMBER(19)    NOT NULL,
    nome             VARCHAR2(150) NOT NULL,
    cpf              VARCHAR2(14)  NOT NULL,
    data_nascimento  DATE          NOT NULL,
    telefone         VARCHAR2(20),
    email            VARCHAR2(200),
    endereco         VARCHAR2(300),
    usuario_id       NUMBER(19),
    CONSTRAINT pk_pacientes PRIMARY KEY (id),
    CONSTRAINT uq_pacientes_cpf UNIQUE (cpf),
    CONSTRAINT fk_pacientes_usuario FOREIGN KEY (usuario_id) REFERENCES USUARIOS(id)
);

CREATE SEQUENCE seq_pacientes
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
