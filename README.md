# BarberPro - Experiência Prática IV

Este repositório contém os scripts SQL necessários para criar, popular e manipular um banco de dados relacional para o minimundo **BarberPro**.

## Estrutura dos arquivos
- `schema.sql` - DDL: cria tabelas, chaves primárias e estrangeiras, e dados iniciais para enums.
- `inserts.sql` - INSERTs de exemplo para popular as tabelas principais (cada INSERT em linha separada).
- `selects.sql` - Quatro consultas SELECT de exemplo (JOIN, GROUP BY, ORDER BY).
- `updates_deletes.sql` - Três UPDATEs e três DELETEs de exemplo com condições.
- `plantuml.puml` - Código PlantUML do DER lógico (gere a imagem em um gerador PlantUML).
- `README.md` - Este arquivo.

## Como executar (PostgreSQL)
1. Crie um banco e conecte-se a ele (psql ou PGAdmin).
2. Rode: `psql -U seu_usuario -d nome_do_banco -f schema.sql`
3. Rode: `psql -U seu_usuario -d nome_do_banco -f inserts.sql`
4. Teste as queries em `selects.sql`
5. Teste os scripts de atualização e deleção em `updates_deletes.sql`

> Ajuste sintaxe se usar MySQL (trocar SERIAL por INT AUTO_INCREMENT, adaptar tipos).

## Observações
- `appointment_status` foi modelada como tabela de texto para forçar integridade via FK.
- `charged_price` em `appointments` guarda o valor histórico do atendimento.
- Antes de deletar clientes, verifique se não há agendamentos futuros.
