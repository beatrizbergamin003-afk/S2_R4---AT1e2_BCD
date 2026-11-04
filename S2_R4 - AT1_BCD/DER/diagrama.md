```mermaid
erDiagram
   ALUNOS {
    int id_aluno PK "Auto Incremento"
    string nome "NOT NULL"
    string matricula UK "NOT NULL"
    string email "NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMESTAMP"
   }

   LIVROS {
    int id_livro PK "Auto Incremento"
    int id_aluno FK "NOT NULL"
    date data_emprestimo "NOT NULL"
    date data_devolucao "NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMSTAMP"
   }

   EMPRESTIMOS {
    int id_emprestimo PK "Auto Incremento"
    int id_aluno FK "NOT NULL"
    date data_emprestimo "NOT NULL"
    date data_devolucao "NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMESTAMP"
   }

   ITENS_EMPRESTIMO {
    int id_emprestimo FK, PK "NOT NULL"
    int id_livro FK, PK "NOT NULL"
   }


   ALUNOS ||--o{ EMPRESTIMOS : "realiza (1:N)"
   EMPRESTIMOS ||--|{ ITENS_EMPRESTIMO : "possui (1:N)"
   LIVROS ||--o{ ITENS_EMPRESTIMO : "pertence a (1:N)"


