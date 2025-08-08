PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS Aula (
    idAula      TEXT PRIMARY KEY UNIQUE,
    nomeAula    TEXT NOT NULL UNIQUE,
    descricao   TEXT NOT NULL,
    idTreinador TEXT REFERENCES Treinador (idTreinador),
    idSala      TEXT REFERENCES Sala (idSala)
);

CREATE TABLE IF NOT EXISTS AulaExercicio (
    idAula      TEXT REFERENCES Aula (idAula),
    idExercicio TEXT REFERENCES Exercicio (idExercicio)
);

CREATE TABLE IF NOT EXISTS AulaHorarioSocio (
    idSocio   TEXT REFERENCES Socio (idSocio),
    idHorario TEXT REFERENCES Horario (idHorario),
    idAula    TEXT REFERENCES Aula (idAula)
);

CREATE TABLE IF NOT EXISTS AulaPlanoDeTreino (
    idAula          TEXT REFERENCES Aula (idAula),
    idPlanoDeTreino TEXT REFERENCES PlanoDeTreino (idPlanoDeTreino)
);

CREATE TABLE IF NOT EXISTS Equipamento (
    idEquipamento   TEXT PRIMARY KEY UNIQUE,
    nomeEquipamento TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Exercicio (
    idExercicio   TEXT PRIMARY KEY UNIQUE,
    nomeExercicio TEXT NOT NULL UNIQUE,
    objetivo      TEXT NOT NULL,
    repeticoes    NUMERIC NOT NULL CHECK (repeticoes > 0),
    idEquipamento TEXT REFERENCES Equipamento (idEquipamento)
);

CREATE TABLE IF NOT EXISTS Horario (
    idHorario  TEXT PRIMARY KEY UNIQUE,
    data       TEXT NOT NULL,
    horaInicio TEXT NOT NULL,
    horaFim    TEXT NOT NULL CHECK (horaFim > horaInicio)
);

CREATE TABLE IF NOT EXISTS InfoInscricao (
    idPlanoDeMembro TEXT REFERENCES PlanoDeMembro (idPlanoDeMembro),
    idSocio         TEXT REFERENCES Socio (idSocio),
    dataInicio      TEXT NOT NULL,
    dataFim         TEXT NOT NULL CHECK (dataFim > dataInicio)
);

CREATE TABLE IF NOT EXISTS Pagamento (
    idPagamento TEXT PRIMARY KEY UNIQUE,
    data        TEXT NOT NULL,
    limite      TEXT NOT NULL,
    estado      TEXT NOT NULL,
    idSocio     TEXT REFERENCES Socio (idSocio)
);

CREATE TABLE IF NOT EXISTS Pessoa (
    idPessoa       TEXT PRIMARY KEY UNIQUE NOT NULL,
    nome           TEXT NOT NULL,
    dataNascimento TEXT NOT NULL,
    genero         TEXT NOT NULL,
    endereco       TEXT NOT NULL,
    contacto       TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS PlanoDeMembro (
    idPlanoDeMembro TEXT PRIMARY KEY UNIQUE,
    nome            TEXT NOT NULL,
    descricao       TEXT,
    custoMensal     NUMERIC CHECK (custoMensal >= 0),
    duracao         NUMERIC NOT NULL CHECK (duracao > 0)
);

CREATE TABLE IF NOT EXISTS PlanoDeTreino (
    idPlanoDeTreino TEXT PRIMARY KEY UNIQUE,
    duracao         NUMERIC NOT NULL CHECK (duracao > 0),
    objetivo        TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS PlanoDeTreinoExercicio (
    idPlanoDeTreino TEXT REFERENCES PlanoDeTreino (idPlanoDeTreino),
    idExercicio     TEXT REFERENCES Exercicio (idExercicio)
);

CREATE TABLE IF NOT EXISTS Quantidade (
    idSala        TEXT REFERENCES Sala (idSala),
    idEquipamento TEXT REFERENCES Equipamento (idEquipamento),
    quantidade    NUMERIC CHECK (quantidade >= 0)
);

CREATE TABLE IF NOT EXISTS Sala (
    idSala     TEXT PRIMARY KEY UNIQUE,
    nomeSala   TEXT NOT NULL UNIQUE,
    capacidade NUMERIC NOT NULL CHECK (capacidade > 0),
    area       NUMERIC NOT NULL CHECK (area > 0)
);

CREATE TABLE IF NOT EXISTS Socio (
    idSocio TEXT PRIMARY KEY UNIQUE
);

CREATE TABLE IF NOT EXISTS SocioTreinadorPlanoDeTreino (
    idSocio         TEXT REFERENCES Socio (idSocio),
    idTreinador     TEXT REFERENCES Treinador (idTreinador),
    idPlanoDeTreino TEXT REFERENCES PlanoDeTreino (idPlanoDeTreino)
);

CREATE TABLE IF NOT EXISTS Treinador (
    idTreinador     TEXT PRIMARY KEY UNIQUE,
    dataContrato    TEXT NOT NULL,
    fimContrato     TEXT NOT NULL CHECK (fimContrato > dataContrato),
    especializacao  TEXT NOT NULL,
    salario         NUMERIC NOT NULL
);

COMMIT TRANSACTION;
PRAGMA foreign_keys = on;

