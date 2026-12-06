CREATE TABLE contato (
    id SERIAL PRIMARY KEY,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    data_nascimento DATE NOT NULL
);

CREATE UNIQUE INDEX ux_contato_email ON contato (LOWER(email));

CREATE TABLE telefone (
    id SERIAL PRIMARY KEY,
    numero VARCHAR(15) NOT NULL,
    contato_id INTEGER NOT NULL REFERENCES contato(id) ON DELETE CASCADE,
    UNIQUE (contato_id, numero)
);

CREATE TABLE endereco (
    id SERIAL PRIMARY KEY,
    cep VARCHAR(10) NOT NULL UNIQUE,
    logradouro VARCHAR(150) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    uf CHAR(2) NOT NULL
);

 CREATE TABLE contato_endereco (
    contato_id INTEGER NOT NULL REFERENCES contato(id) ON DELETE CASCADE,
    endereco_id INTEGER NOT NULL REFERENCES endereco(id),
    PRIMARY KEY (contato_id, endereco_id)
 );