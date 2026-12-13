CREATE TABLE IF NOT EXISTS fluxo_caixa (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    data_transacao TEXT NOT NULL,
    tipo TEXT CHECK(tipo IN ('RECEITA', 'DESPESA')) NOT NULL,
    categoria TEXT NOT NULL,
    valor REAL NOT NULL,
    essencial INTEGER CHECK(essencial IN (0, 1)) NOT NULL
);

CREATE TABLE IF NOT EXISTS consorcio_grupos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    administradora TEXT NOT NULL,
    valor_credito_nominal REAL NOT NULL,
    prazo_total_meses INTEGER NOT NULL,
    taxa_administracao_total REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS consorcio_assembleias (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    grupo_id INTEGER,
    mes_referencia TEXT NOT NULL,
    lance_livre_vencedor_pct REAL,
    lance_embutido_vencedor_pct REAL,
    FOREIGN KEY (grupo_id) REFERENCES consorcio_grupos(id)
);

CREATE TABLE IF NOT EXISTS renda_fixa_posicoes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    emissor_ou_titulo TEXT NOT NULL,
    tipo_indexador TEXT CHECK(tipo_indexador IN ('IPCA', 'CDI', 'PREFIXADO')) NOT NULL,
    taxa_contratada REAL NOT NULL,
    data_vencimento TEXT NOT NULL,
    valor_investido REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS bolsa_posicoes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ticker TEXT NOT NULL,
    quantidade REAL NOT NULL,
    preco_medio REAL NOT NULL,
    setor TEXT NOT NULL
);
