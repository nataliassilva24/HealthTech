INSERT INTO USUARIOS (id, nome, email, senha, tipo_usuario, criado_em)
VALUES (seq_usuarios.NEXTVAL, 'Administrador Sistema', 'admin@healthtrack.com',
        '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
        'ADMIN', TO_DATE('2024-01-01', 'YYYY-MM-DD'));

INSERT INTO USUARIOS (id, nome, email, senha, tipo_usuario, criado_em)
VALUES (seq_usuarios.NEXTVAL, 'Dr. João Silva', 'joao.silva@healthtrack.com',
        '$2a$10$GRunJPXRcqq0R5xJVf9L9eJ4w0Q1x7mxS.F0jCOzLLAC.D9g.YcG2',
        'MEDICO', TO_DATE('2024-01-01', 'YYYY-MM-DD'));

INSERT INTO USUARIOS (id, nome, email, senha, tipo_usuario, criado_em)
VALUES (seq_usuarios.NEXTVAL, 'Maria Oliveira', 'maria.oliveira@email.com',
        '$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW',
        'PACIENTE', TO_DATE('2024-01-01', 'YYYY-MM-DD'));

INSERT INTO PACIENTES (id, nome, cpf, data_nascimento, telefone, email, endereco, usuario_id)
VALUES (seq_pacientes.NEXTVAL, 'Maria Oliveira', '123.456.789-09',
        TO_DATE('1985-03-15', 'YYYY-MM-DD'),
        '(11) 98765-4321', 'maria.oliveira@email.com',
        'Rua das Flores, 100, São Paulo - SP',
        (SELECT id FROM USUARIOS WHERE email = 'maria.oliveira@email.com'));

INSERT INTO PRONTUARIOS (id, paciente_id, medico_id, data_atendimento, diagnostico, prescricao, observacoes)
VALUES (seq_prontuarios.NEXTVAL,
        (SELECT id FROM PACIENTES WHERE cpf = '123.456.789-09'),
        (SELECT id FROM USUARIOS WHERE email = 'joao.silva@healthtrack.com'),
        TO_DATE('2024-03-10', 'YYYY-MM-DD'),
        'Hipertensão arterial leve',
        'Losartana 50mg - 1 comprimido ao dia',
        'Paciente orientada sobre dieta com baixo sódio e atividade física regular');

INSERT INTO EXAMES (id, paciente_id, tipo_exame, descricao, data_realizacao, resultado, laboratorio)
VALUES (seq_exames.NEXTVAL,
        (SELECT id FROM PACIENTES WHERE cpf = '123.456.789-09'),
        'SANGUE', 'Hemograma Completo',
        TO_DATE('2024-03-08', 'YYYY-MM-DD'),
        'Hemoglobina 13.5 g/dL - dentro do padrão normal',
        'Laboratório Fleury');

INSERT INTO EXAMES (id, paciente_id, tipo_exame, descricao, data_realizacao, resultado, laboratorio)
VALUES (seq_exames.NEXTVAL,
        (SELECT id FROM PACIENTES WHERE cpf = '123.456.789-09'),
        'SANGUE', 'Hemograma Completo',
        TO_DATE('2024-02-15', 'YYYY-MM-DD'),
        'Hemoglobina 13.2 g/dL - dentro do padrão normal',
        'Laboratório Delboni');

COMMIT;
