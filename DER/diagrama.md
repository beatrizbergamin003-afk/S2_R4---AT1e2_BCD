```mermaid
erDiagram
CLIENTES {
    int id_cliente PK "Auto Incremento"
    string nome "NOT NULL"
    string telefone "NOT NULL"
    string email "NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMESTAMP"
}

ANIMAIS {
    int id_animal PK "Auto Incremento"
    int id_cliente FK "NOT NULL"
    string nome "NOT NULL"
    string especie "NOT NULL"
    string raca "NULL"
    year data_nasc "NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMESTAMP"
}

CONSULTAS {
    int id_consulta PK "Auto Incremento" 
    int id_animal FK "NOT NULL"
    date data_consulta "NOT NULL"
    string descricao "NOT NULL"
    timestamp data_cad "DEFAULT CURRENT_TIMESTAMP"
}

CLIENTES ||--o{ ANIMAIS : "possui (1:N)"
ANIMAIS ||--o{ CONSULTAS : "realiza (1:N)"
