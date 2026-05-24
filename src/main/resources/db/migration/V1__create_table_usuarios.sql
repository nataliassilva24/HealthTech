CREATE TABLE USUARIOS (
    id          NUMBER(19)    NOT NULL,
    nome        VARCHAR2(150) NOT NULL,
    email       VARCHAR2(200) NOT NULL,
    senha       VARCHAR2(255) NOT NULL,
    tipo_usuario VARCHAR2(20) NOT NULL,
    criado_em   DATE          DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_usuarios PRIMARY KEY (id),
    CONSTRAINT uq_usuarios_email UNIQUE (email),
    CONSTRAINT ck_usuarios_tipo CHECK (tipo_usuario IN ('PACIENTE', 'MEDICO', 'ADMIN'))
);

CREATE SEQUENCE seq_usuarios
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
