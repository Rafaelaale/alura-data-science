CREATE TABLE IF NOT EXISTS pilares_estrategicos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_autor_teoria TEXT NOT NULL,
    descricao_regra TEXT NOT NULL,
    ativo INTEGER DEFAULT 1,
    criado_em TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS alocacao_alvo_portifolio (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    estrategia_id INTEGER,
    classe_ativo TEXT NOT NULL,
    percentual_alvo REAL NOT NULL,
    FOREIGN KEY (estrategia_id) REFERENCES pilares_estrategicos(id)
);
