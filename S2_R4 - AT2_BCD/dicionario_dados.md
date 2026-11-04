# Dicionário de Dados — Banco: clinica_veterinaria

## Tabela: clientes
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| `id_cliente` | INT | — | PK, AUTO_INCREMENT, NOT NULL | Identificador único do cliente/tutor |
| `nome` | VARCHAR | 100 | NOT NULL | Nome completo do cliente |
| `telefone` | VARCHAR | 15 | NOT NULL | Telefone de contato do cliente |
| `email` | VARCHAR | 150 | NULL | Endereço de e-mail de contato |
| `data_cad` | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data e hora em que o cadastro foi criado |

## Tabela: animais
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| `id_animal` | INT | — | PK, AUTO_INCREMENT, NOT NULL | Identificador único do animal |
| `id_cliente` | INT | — | FK (clientes.id_cliente), NOT NULL | Chave estrangeira vinculando o animal ao seu dono |
| `nome` | VARCHAR | 50 | NOT NULL | Nome do animal |
| `especie` | VARCHAR | 20 | NOT NULL | Espécie do animal (ex: Cão, Gato, Ave) |
| `raca` | VARCHAR | 30 | NULL | Raça do animal |
| `data_nasc` | YEAR | 4 | NULL | Ano de nascimento do animal |
| `data_cad` | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data e hora de registro do animal |

## Tabela: consultas
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| `id_consulta` | INT | — | PK, AUTO_INCREMENT, NOT NULL | Identificador único da consulta veterinária |
| `id_animal` | INT | — | FK (animais.id_animal), NOT NULL | Chave estrangeira vinculando a consulta ao animal |
| `data_consulta` | DATE | — | NOT NULL | Data em que a consulta foi agendada ou realizada |
| `descricao` | VARCHAR | 250 | NOT NULL | Detalhes, procedimentos ou motivo da consulta |
| `data_cad` | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data e hora do registro da consulta no sistema |