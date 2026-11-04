CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

CREATE TABLE alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150) NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE livros (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    ano_publicacao YEAR NOT NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE emprestimos (
    id_emprestimo INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    CONSTRAINT fk_emprestimos_alunos FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno)

);

CREATE TABLE itens_emprestimos (
    id_emprestimo INT NOT NULL,
    id_livro INT NOT NULL,
    PRIMARY KEY (id_emprestimo, id_livro),
    CONSTRAINT fk_itens_emprestimos FOREIGN KEY (id_emprestimo) REFERENCES emprestimos(id_emprestimo),
    CONSTRAINT fk_itens_livros FOREIGN KEY (id_livro) REFERENCES livros(id_livro)
);

-- Inserção individual de registros --

INSERT TO alunos (nome, matricula, email) VALUES ('Ana Neves', '2026001', 'ana.neves@gmail.com');
INSERT TO alunos (nome, matricula, email) VALUES ('Cristiano Bergamin', '2026002', 'cristiano.bergamin@gmail.com');
INSERT INTO alunos (nome, matricula, email) VALUES ('João Victor', '2026003', 'joao.victor@gmail.com');

--Inserindo livros (10 registros) --
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Dom Casmurro', 'Machado de Assis', 1899);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Alquimista', 'Paulo Coelho', 1988);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('1984', 'George Orwell', 1949);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Senhor dos Anéis', 'J.R.R Tolkien', 1954);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Harry Potter e a Pedra Filosofal', 'J.K Rowling', 1997);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Algoritmos: Teoria e Prática', 'Thomas H. Cormen', 2009);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Código Limpo', 'Robert C. Martin', 2008);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Ensaio Sobre a Cegueira', 'José Saramago', 1995);

INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Grande Sertão: Veredas', 'João Guimarães Rosa', 1956);


-- Inserindo Empréstimos --
-- Mês 1: agosto (5 registros)
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-08-01', '2026-08-10');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-08-05', '2026-08-15');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-08-10', '2026-08-20');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-08-15', '2026-08-25');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-08-20', '2026-08-30');

--Mês 2: setembro (5 registros)
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-09-01', '2026-09-11');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-09-05', '2026-09-15');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-09-10', '2026-09-20');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-09-15', '2026-09-25');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-09-20', '2026-09-30');

-- Mês 3: outubro (5 registros) --
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-10-01', '2026-10-10');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-10-05', '2026-10-15');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-10-10', '2026-10-20');

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-10-15', NULL);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-10-20', NULL);

-- Inserindo os Itens dos empréstimos (15 registros)

INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (1, 1);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (2, 2);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (3, 3);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (4, 4);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (5, 5);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (6, 6);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (7, 7);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (8, 8);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (9, 9);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (10, 10);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (11, 1);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (12, 3);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (13, 6);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (14, 7);
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (15, 8);

-- Consultas SQL Solicitadas --
--Consulta A: Listar todos os livros com o nome do autor
  SELECT 
     titulo,
     autor
  FROM livros;

  --Consulta B: listar todos os emprestimos ordenando por data de ralização
  SELECT
    e.id_emprestimo,
    a.nome AS nome_aluno,
    e.data_emprestimo,
    e.data_devolucao
FROM emprestimos e 
INNER JOIN alunos a ON e.id_aluno = a.id_aluno
ORDER BY e.data_emprestimo ASC;





