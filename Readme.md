# Desafio Itaú – API de Transações

Este projeto é uma API REST desenvolvida em **Spring Boot** para gerenciar transações financeiras.  
Ela permite cadastrar e limpar transações em memória, validando dados de entrada.

---

## 🚀 Tecnologias utilizadas
- Java 17+
- Spring Boot
- Spring Web
- Lombok
- Jakarta Validation
- Docker
---

## 📂 Estrutura principal

- **Controller** → `TransactionController`  
  Define os endpoints da API (`POST` e `DELETE`).

- **DTO** → `TransactionRequest`  
  Representa o payload da requisição com validações.

- **Model** → `Transaction`  
  Entidade de domínio que representa uma transação.

- **Service** → `TransactionService`  
  Camada de negócio para salvar e limpar transações.

---

## ⚙️ Requisitos

- [Java 17+](https://adoptium.net/)
- [Maven 3+](https://maven.apache.org/)
- (Opcional) [Postman](https://www.postman.com/) ou [cURL](https://curl.se/) para testar os endpoints

---

## ▶️ Como executar

1. Clone o repositório:
   ```bash
   git clone https://github.com/seu-usuario/desafio-itau.git
   cd desafio-itau
Compile e rode o projeto:

bash
Copiar código
./mvnw spring-boot:run
ou

bash
Copiar código
mvn spring-boot:run
A API estará disponível em:

arduino
Copiar código
http://localhost:8080
📌 Endpoints disponíveis
➕ Criar transação
POST /transacao

Request Body (JSON):

json
Copiar código
{
  "valor": 150.75,
  "dataHora": "2025-09-13T20:30:00Z"
}
⚠️ O campo dataHora deve estar em formato ISO 8601 (ex: 2025-09-13T20:30:00Z ou 2025-09-13T20:30:00-03:00).

Respostas

201 Created → transação criada com sucesso

422 Unprocessable Entity → caso valor <= 0 ou dataHora esteja no futuro

400 Bad Request → JSON inválido ou body ausente

🗑️ Limpar transações
DELETE /transacao

Respostas

200 OK → todas as transações foram removidas

🔎 Exemplos de uso
Usando curl
Criar transação:

bash
Copiar código
curl -X POST http://localhost:8080/transacao \
-H "Content-Type: application/json" \
-d '{
  "valor": 100.50,
  "dataHora": "2025-09-13T20:30:00Z"
}'
Limpar transações:

bash
Copiar código
curl -X DELETE http://localhost:8080/transacao
🧪 Testes
Os testes validam:

Criação de transações válidas

Rejeição de transações inválidas (valor <= 0 ou data no futuro)

Limpeza de transações

📜 Licença
Este projeto foi desenvolvido para fins de estudo e desafio técnico.
Sinta-se livre para usar e modificar.