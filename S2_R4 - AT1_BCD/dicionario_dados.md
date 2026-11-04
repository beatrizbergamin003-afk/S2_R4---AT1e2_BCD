# Dicionário de Dados — Sistema da Biblioteca

## Tabela: alunos
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| id_aluno | INT | — | PK, AUTO_INCREMENT, NOT NULL | Chave primária do aluno |
| nome | VARCHAR | 100 | NOT NULL | Nome completo do aluno |
| matricula | VARCHAR | 20 | UNIQUE, NOT NULL | Código de matrícula único |
| email | VARCHAR | 150 | NULL | E-mail de contato |
| data_cad | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data/hora do cadastro |

## Tabela: livros
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| id_livro | INT | — | PK, AUTO_INCREMENT, NOT NULL | Chave primária do livro |
| titulo | VARCHAR | 150 | NOT NULL | Título da obra |
| autor | VARCHAR | 100 | NOT NULL | Autor do livro |
| ano_publicacao | YEAR | 4 | NOT NULL | Ano de publicação |
| data_cad | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data/hora do cadastro |

## Tabela: emprestimos
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| id_emprestimo | INT | — | PK, AUTO_INCREMENT, NOT NULL | Chave primária do empréstimo |
| id_aluno | INT | — | FK (alunos.id_aluno), NOT NULL | Identificador do aluno |
| data_emprestimo | DATE | — | NOT NULL | Data em que foi emprestado |
| data_devolucao | DATE | — | NULL | Data de devolução do livro |
| data_cad | TIMESTAMP | — | DEFAULT CURRENT_TIMESTAMP | Data/hora do registro |

## Tabela: itens_emprestimo
| Nome do Campo | Tipo de Dado | Tamanho | Restrições | Finalidade / Descrição |
| :--- | :--- | :--- | :--- | :--- |
| id_emprestimo | INT | — | PK, FK (emprestimos) | Vínculo com o empréstimo |
| id_livro | INT | — | PK, FK (livros), NOT NULL | Vínculo com o livro emprestado |