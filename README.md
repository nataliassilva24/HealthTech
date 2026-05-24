# HealthTrack API

**Prontuário Eletrônico Unificado e Centrado no Paciente**

Projeto acadêmico — FIAP Startup One | Fase 3 — Java Advanced com Spring Boot  
Estudante: **Natalia Santana Silva** | RM557347 | 2TDS

---

## Contexto ESG

| Dimensão | Aplicação |
|----------|-----------|
| **Social (S)** | Acesso equitativo à saúde, redução de desperdício no SUS (~R$30bi/ano em exames repetidos), democratização do histórico clínico |
| **Governance (G)** | Segurança e privacidade de dados (LGPD), controle do paciente sobre seu histórico |

---

## Tecnologias

- Java 17 + Spring Boot 3.2
- Spring Data JPA + Oracle Database (ojdbc11)
- Flyway (migrations Oracle)
- Spring Security + JWT (jjwt 0.12.3)
- Bean Validation + Hibernate Validator
- Lombok
- Docker + Docker Compose
- Swagger / OpenAPI (springdoc 2.3.0)
- Spring Actuator

---

## Pré-requisitos

- Docker e Docker Compose
- Acesso ao banco Oracle FIAP (`oracle.fiap.com.br:1521:ORCL`)

---

## Variáveis de Ambiente

Copie o arquivo de exemplo e preencha com suas credenciais:

```bash
cp .env.example .env
```

| Variável | Descrição |
|----------|-----------|
| `DB_URL` | URL JDBC do Oracle |
| `DB_USER` | Usuário do banco |
| `DB_PASSWORD` | Senha do banco |
| `JWT_SECRET` | Chave secreta para assinar o JWT |

---

## Executar com Docker

O build acontece dentro do container — não é necessário ter Java ou Maven instalados localmente.

```bash
docker-compose up --build
```

A API estará disponível em: `http://localhost:8080`

---

## Swagger UI

Após iniciar a aplicação, acesse:

```
http://localhost:8080/swagger-ui.html
```

Para autenticar no Swagger:
1. Execute `POST /auth/login` com suas credenciais
2. Copie o `token` retornado
3. Clique em **Authorize** e cole `<token>` no campo

---

## Endpoints

### Autenticação (Públicos)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| POST | `/auth/login` | Autenticar e obter JWT |
| POST | `/auth/register` | Registrar novo usuário |

### Pacientes (Protegidos)

| Método | Endpoint | Roles permitidas |
|--------|----------|-----------------|
| GET | `/pacientes?page=0&size=10&sort=nome` | Todos autenticados |
| GET | `/pacientes/{id}` | Todos autenticados |
| POST | `/pacientes` | ADMIN, MEDICO |
| PUT | `/pacientes/{id}` | ADMIN, MEDICO |
| DELETE | `/pacientes/{id}` | ADMIN |

### Prontuários (Protegidos)

| Método | Endpoint | Roles permitidas |
|--------|----------|-----------------|
| GET | `/prontuarios/{pacienteId}` | Todos autenticados |
| POST | `/prontuarios` | ADMIN, MEDICO |

### Exames (Protegidos)

| Método | Endpoint | Roles permitidas |
|--------|----------|-----------------|
| GET | `/exames/{pacienteId}/historico` | Todos autenticados |
| POST | `/exames` | ADMIN, MEDICO |

### Indicadores ESG (Protegidos)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/indicadores/desperdicio` | Exames repetidos evitados no último ano |

---

## Usuários de Teste (inseridos pelo V5)

| E-mail | Senha | Role |
|--------|-------|------|
| `admin@healthtrack.com` | `admin123` | ADMIN |
| `joao.silva@healthtrack.com` | `medico123` | MEDICO |
| `maria.oliveira@email.com` | `paciente123` | PACIENTE |

---

## Formato de Erro Padrão

```json
{
  "timestamp": "2024-01-01T10:00:00",
  "status": 404,
  "error": "Not Found",
  "message": "Paciente não encontrado com id: 99",
  "path": "/pacientes/99",
  "errors": null
}
```

---

## Migrations Flyway

| Arquivo | Descrição |
|---------|-----------|
| `V1__create_table_usuarios.sql` | Tabela USUARIOS + SEQUENCE + TRIGGER |
| `V2__create_table_pacientes.sql` | Tabela PACIENTES + SEQUENCE + TRIGGER |
| `V3__create_table_prontuarios.sql` | Tabela PRONTUARIOS + SEQUENCE + TRIGGER |
| `V4__create_table_exames.sql` | Tabela EXAMES + SEQUENCE + TRIGGER |
| `V5__insert_dados_iniciais.sql` | Dados de exemplo |

---

## Actuator

```
GET http://localhost:8080/actuator/health
GET http://localhost:8080/actuator/info
```
