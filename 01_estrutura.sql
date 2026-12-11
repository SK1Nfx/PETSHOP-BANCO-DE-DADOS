CREATE TABLE cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE funcionario (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    cargo VARCHAR(50) NOT NULL,
    salario NUMERIC(10,2) NOT NULL CHECK (salario > 0),
    data_admissao DATE NOT NULL
);

CREATE TABLE servico (
    id_servico SERIAL PRIMARY KEY,
    nome VARCHAR(80) NOT NULL UNIQUE,
    descricao TEXT,
    valor_base NUMERIC(10,2) NOT NULL CHECK (valor_base > 0),
    duracao_minutos INTEGER NOT NULL CHECK (duracao_minutos > 0)
);

CREATE TABLE pet (
    id_pet SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES cliente(id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE,
    nome VARCHAR(60) NOT NULL,
    especie VARCHAR(40) NOT NULL,
    raca VARCHAR(60),
    porte VARCHAR(10) NOT NULL CHECK (porte IN ('Pequeno', 'Medio', 'Grande')),
    sexo CHAR(1) NOT NULL CHECK (sexo IN ('M', 'F')),
    data_nascimento DATE
);

CREATE TABLE atendimento (
    id_atendimento SERIAL PRIMARY KEY,
    id_pet INTEGER NOT NULL REFERENCES pet(id_pet) ON DELETE RESTRICT ON UPDATE CASCADE,
    id_funcionario INTEGER NOT NULL REFERENCES funcionario(id_funcionario) ON DELETE RESTRICT ON UPDATE CASCADE,
    data_hora TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Agendado' CHECK (status IN ('Agendado', 'Em andamento', 'Concluido', 'Cancelado')),
    valor_total NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_total >= 0)
);

CREATE TABLE atendimento_servico (
    id_atendimento INTEGER NOT NULL REFERENCES atendimento(id_atendimento) ON DELETE RESTRICT ON UPDATE CASCADE,
    id_servico INTEGER NOT NULL REFERENCES servico(id_servico) ON DELETE RESTRICT ON UPDATE CASCADE,
    valor_cobrado NUMERIC(10,2) NOT NULL CHECK (valor_cobrado > 0),
    quantidade INTEGER NOT NULL DEFAULT 1 CHECK (quantidade > 0),
    PRIMARY KEY (id_atendimento, id_servico)
);