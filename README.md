# 💈 BarberPro — Experiência Prática IV (Modelagem e SQL)

Este repositório contém a implementação completa do banco de dados do minimundo **BarberPro**, desenvolvido para a disciplina de *Modelagem de Banco de Dados*.  
Aqui estão incluídos todos os scripts SQL necessários para criar, popular e manipular o banco, além do diagrama lógico revisado.

---

## 📂 Estrutura dos Arquivos

| Arquivo | Descrição |
|--------|-----------|
| **schema.sql** | Script DDL. Cria todas as tabelas, chaves primárias, estrangeiras e constraints. |
| **inserts.sql** | Inserções de dados exemplo (INSERT individual por linha para compatibilidade). |
| **selects.sql** | Consultas SELECT que utilizam JOIN, ORDER BY, GROUP BY e filtros. |
| **updates_deletes.sql** | Scripts de UPDATE e DELETE com condições reais. |
| **plantuml.puml** | Código PlantUML do DER lógico (pode ser renderizado online). |
| **esquemaDB.png** | Imagem do DER lógico normalizado até 3FN. |
| **README.md** | Este arquivo. |

---

## 🧩 Visão Geral do Projeto

O banco de dados **BarberPro** foi modelado seguindo as etapas formais:

- 🔹 Minimundo e análise de dados  
- 🔹 DER Conceitual  
- 🔹 DER Lógico normalizado (1FN, 2FN e 3FN)  
- 🔹 Projeto Físico: criação das tabelas (DDL)  
- 🔹 Manipulação de dados com DML (INSERT, SELECT, UPDATE, DELETE)

O sistema simula o funcionamento de uma barbearia com:

- Clientes  
- Barbeiros  
- Serviços  
- Disponibilidades  
- Agendamentos  
- Relação N:N entre barbeiros e serviços  

---

## 🗺️ Diagrama Lógico (3FN)

Abaixo está o diagrama lógico final (imagem gerada a partir do `plantuml.puml`):

![DER BarberPro](esquemaDB.png)

---

## 🛠️ Como Executar os Scripts

### ▶️ **PostgreSQL (recomendado)**
1. Crie o banco de dados.
2. Execute o script de criação:
   ```sh
   psql -U seu_usuario -d nome_do_banco -f schema.sql
Popule com dados exemplo:

sh
Copiar código
psql -U seu_usuario -d nome_do_banco -f inserts.sql
Teste consultas:

sh
Copiar código
psql -U seu_usuario -d nome_do_banco -f selects.sql
Teste atualizações e deleções:

sh
Copiar código
psql -U seu_usuario -d nome_do_banco -f updates_deletes.sql
⚠️ Compatibilidade com Outros SGBDs
Se estiver usando:

Oracle
Troque SERIAL por NUMBER GENERATED ALWAYS AS IDENTITY

Troque DECIMAL(10,2) por NUMBER(10,2)

Troque TEXT por CLOB

Troque TIME por DATE ou TIMESTAMP

Use TO_DATE() nos inserts de data

MySQL
Troque SERIAL por INT AUTO_INCREMENT

Tipos TEXT, TIME e DECIMAL funcionam normalmente

📝 Observações Importantes
A tabela appointment_status reforça a integridade referencial do campo status.

O campo charged_price registra o valor histórico cobrado no atendimento, evitando inconsistências caso o preço do serviço seja alterado depois.

Antes de excluir um cliente, é recomendável verificar se existem agendamentos futuros relacionados.

✔️ Finalidade
Este projeto atende aos requisitos completos da Experiência Prática IV, incluindo:

Criação das tabelas

Inserção de dados

Consultas SQL

Atualizações e Exclusões

Publicação no GitHub
