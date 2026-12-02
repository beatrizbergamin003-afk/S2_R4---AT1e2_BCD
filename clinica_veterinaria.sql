CREATE DATABASE IF NOT EXISTS clinica_veterinaria;
USE clinica_veterinaria;

-- Tabela CLIENTES --
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(150) NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela Animais --
CREATE TABLE animais (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    especie VARCHAR(20) NOT NULL,
    raca VARCHAR(30) NULL,
    data_nasc DATE NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_animais_clientes FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- Tabela Consultas --
CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_animal INT NOT NULL, 
    data_consulta DATE NOT NULL,
    descricao VARCHAR(250) NOT NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_consultas_animais FOREIGN KEY (id_animal) REFERENCES animais(id_animal)
);

-- Inserção individual de registros --
-- Inserindo Clientes (5 Registros) --
INSERT INTO clientes (nome, telefone, email) VALUES ('Mariana Silva', '(19) 98111-2233', 'mariana.silva@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Ricardo Santos', '(19) 98222-3344', 'ricardo.santos@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Camila Rocha', '(19) 98333-4455', 'camila.rocha@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Lucas Mendes', '(19) 98444-5566', 'lucas.mendes@email.com');
INSERT INTO clientes (nome, telefone, email) VALUES ('Fernanda Lima', '(19) 98555-6677', 'fernanda.lima@email.com');

-- Inserindo Animais (8 registros) --
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (1, 'Thor', 'Cão', 'Golden Retriever', '2020-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (1, 'Luna', 'Gato', 'Siamês', '2022-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (2, 'Bob', 'Cão', 'Poodle', '2019-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (3, 'Mel', 'Gato', 'Persa', '2021-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (3, 'Spike', 'Cão', 'Bulldog', '2018-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (4, 'Pingo', 'Ave', 'Calopsita', '2023-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (5, 'Max', 'Cão', 'Pastor Alemão', '2017-01-01');
INSERT INTO animais (id_cliente, nome, especie, raca, data_nasc) VALUES (5, 'Mia', 'Gato', 'SRD', '2022-01-01');

-- Inserindo Consultas --
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (1, '2026-08-05', 'Vacinação anual e check-up geral.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (2, '2026-08-12', 'Limpeza auricular e exame dermatológico.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (3, '2026-08-20', 'Consulta de rotina e aplicação de vermífugo.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (4, '2026-09-02', 'Avaliação nutricional e pesagem.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (5, '2026-09-15', 'Tartarectomia e avaliação bucal.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (6, '2026-09-28', 'Corte de unhas e inspeção de penas.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (7, '2026-10-03', 'Tratamento de otite no ouvido direito.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (8, '2026-10-10', 'Ultrassonografia abdominal de rotina.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (1, '2026-10-18', 'Retorno para acompanhamento pós-vacinal.');
INSERT INTO consultas (id_animal, data_consulta, descricao) VALUES (3, '2026-10-25', 'Consulta de emergência por indisposição alimentar.');

-- Consulta 1: Liste todos os animais com o nome do seu dono --
SELECT
    a.id_animal,
    a.nome AS nome_animal,
    a.especie,
    a.raca,
    c.nome AS nome_dono,
    c.telefone AS telefone_dono
FROM animais a 
INNER JOIN clientes c ON a.id_cliente = c.id_cliente;

-- Consulta 2: listar todas as consultas ordenando por data de realização --
SELECT 
    con.id_consulta,
    con.data_consulta,
    a.nome AS nome_animal,
    cli.nome AS nome_dono,
    con.descricao
FROM consultas con
INNER JOIN animais a ON con.id_animal = a.id_animal
INNER JOIN clientes cli ON a.id_cliente = cli.id_cliente
ORDER BY con.data_consulta ASC;