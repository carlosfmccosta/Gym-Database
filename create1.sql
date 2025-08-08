PRAGMA foreign_keys = off;
BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS Aula (
    idAula      TEXT PRIMARY KEY
                     UNIQUE,
    nomeAula    TEXT NOT NULL
                     UNIQUE,
    descricao   REAL NOT NULL,
    idTreinador      REFERENCES Treinador (ID),
    idSala      TEXT REFERENCES Sala (idSala) 
);


CREATE TABLE IF NOT EXISTS AulaExercicio (
    idAula      TEXT REFERENCES Aula (idAula),
    idExercicio TEXT REFERENCES Exercicio (idExercicio) 
);


CREATE TABLE IF NOT EXISTS AulaHorarioSocio (
    idSocio   NUMERIC REFERENCES Socio (idsocio),
    idHorario TEXT    REFERENCES Horario (idHorario),
    idAula    TEXT    REFERENCES Aula (idAula) 
);


CREATE TABLE IF NOT EXISTS AulaPlanoDeTreino (
    idAula          TEXT REFERENCES Aula (idAula),
    idPlanodeTreino TEXT REFERENCES PlanodeTreino (idPlanodeTreino) 
);


CREATE TABLE IF NOT EXISTS Equipamento (
    idEquipamento   TEXT PRIMARY KEY
                         UNIQUE,
    nomeEquipamento TEXT NOT NULL
                         UNIQUE
);


CREATE TABLE IF NOT EXISTS Exercicio (
    idExercicio   TEXT    PRIMARY KEY
                          UNIQUE,
    nomeExercicio TEXT    NOT NULL
                          UNIQUE,
    objetivo      TEXT    NOT NULL,
    repeticoes    NUMERIC NOT NULL
                          CHECK (Repeticoes > 0),
    idEquipamento         REFERENCES Equipamento (idEquipamento) 
);


CREATE TABLE IF NOT EXISTS Horario (
    idHorario  TEXT PRIMARY KEY
                    UNIQUE,
    data       TEXT NOT NULL,
    horaInicio TEXT NOT NULL,
    horaFim    TEXT NOT NULL
                    CHECK (horaFim > horaInicio) 
);


CREATE TABLE IF NOT EXISTS [InfoInscricao ] (
    idPlanoDeMembro NUMERIC REFERENCES PlanodeMembro (idplanodemembro),
    idSocio                 REFERENCES Socio (idsocio),
    dataInicio      TEXT    NOT NULL,
    dataFim         TEXT    NOT NULL
                            CHECK (dataFim > dataInicio) 
);


CREATE TABLE IF NOT EXISTS Pagamento (
    idPagamento NUMERIC PRIMARY KEY
                        UNIQUE,
    data        TEXT    NOT NULL,
    limite      TEXT    NOT NULL,
    estado      TEXT    NOT NULL,
    idSocio             REFERENCES Socio (idsocio) 
);


CREATE TABLE IF NOT EXISTS Pessoa (
    idPessoa       NUMERIC PRIMARY KEY
                           UNIQUE
                           NOT NULL,
    nome           TEXT    NOT NULL,
    dataNascimento TEXT    NOT NULL,
    genero         TEXT    NOT NULL,
    endereco       NUMERIC NOT NULL,
    contacto       NUMERIC NOT NULL
);


CREATE TABLE IF NOT EXISTS PlanodeMembro (
    idplanodemembro TEXT    PRIMARY KEY
                            UNIQUE,
    nome            TEXT    NOT NULL,
    descricao       TEXT,
    customensal     NUMERIC CHECK (customensal >= 0),
    duracao         TEXT    NOT NULL
                            CHECK (duracao > 0) 
);


CREATE TABLE IF NOT EXISTS PlanodeTreino (
    idPlanodeTreino TEXT PRIMARY KEY
                         UNIQUE,
    duracao         TEXT CHECK (duracao > 0) 
                         NOT NULL,
    objetivo        TEXT NOT NULL
);


CREATE TABLE IF NOT EXISTS PlanoDeTreinoExercicio (
    idPlanodeTreino TEXT REFERENCES PlanodeTreino (idPlanodeTreino),
    idExercicio     TEXT REFERENCES Exercicio (idExercicio) 
);


CREATE TABLE IF NOT EXISTS Quantidade (
    idSala        TEXT    REFERENCES Sala (idSala),
    idEquipamento TEXT    REFERENCES Equipamento (idEquipamento),
    quantidade    NUMERIC CHECK (Quantidade >= 0) 
);


CREATE TABLE IF NOT EXISTS Sala (
    idSala     TEXT    PRIMARY KEY
                       UNIQUE,
    nomeSala   TEXT    NOT NULL
                       UNIQUE,
    capacidade NUMERIC NOT NULL
                       CHECK (capacidade > 0),
    area       NUMERIC NOT NULL
                       CHECK (area > 0) 
);


CREATE TABLE IF NOT EXISTS Socio (
    idsocio NUMERIC PRIMARY KEY
);


CREATE TABLE IF NOT EXISTS SocioTreinadorPlanoDeTreino (
    idSocio         TEXT REFERENCES Socio (idsocio),
    idTreinador     TEXT REFERENCES Treinador (ID),
    idPlanodeTreino TEXT REFERENCES PlanodeTreino (idPlanodeTreino) 
);


CREATE TABLE IF NOT EXISTS Treinador (
    id             INTEGER PRIMARY KEY AUTOINCREMENT
                           NOT NULL,
    datacontrato   NUMERIC NOT NULL
                           CHECK (fimdecontrato > datacontrato),
    fimdecontrato  NUMERIC NOT NULL,
    especializacao TEXT    NOT NULL,
    salario        NUMERIC NOT NULL
);


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;
