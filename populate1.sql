PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;


INSERT INTO Pessoa (idPessoa, nome, dataNascimento, genero, endereco, contacto)
VALUES ('1', 'João', '1990-05-15', 'Masculino', 'Rua ABC, 123', '123456789'),
       ('2', 'Maria', '1988-09-20', 'Feminino', 'Avenida XYZ, 456', '987654321'),
       ('3', 'Manuel', '2000-03-17', 'Masculino', 'Rua DEF, 789', '969696969'),
       ('4', 'Ana', '1977-05-04', 'Feminino', 'Avenida GHI, 987', '123123123');


INSERT INTO Socio (idSocio) VALUES ('3'), ('4');


INSERT INTO Treinador (idTreinador, dataContrato, fimContrato, especializacao, salario)
VALUES ('1', '2023-01-01', '2024-01-01', 'Musculação', 2000),
       ('2', '2022-06-01', '2023-06-01', 'Aeróbica', 1800);


INSERT INTO Sala (idSala, nomeSala, capacidade, area)
VALUES ('1', 'Sala 1', 50, 100),
       ('2', 'Sala 2', 30, 80);


INSERT INTO Equipamento (idEquipamento, nomeEquipamento)
VALUES ('1', 'Esteira'),
       ('2', 'Bicicleta Ergométrica'),
       ('3', 'Halteres');


INSERT INTO Exercicio (idExercicio, nomeExercicio, objetivo, repeticoes, idEquipamento)
VALUES ('1', 'Corrida Leve', 'Aeróbico', 10, '1'),
       ('2', 'Agachamento', 'Força Muscular', 12, '3');


INSERT INTO Horario (idHorario, data, horaInicio, horaFim)
VALUES ('1', '2023-11-16', '09:00', '10:30'),
       ('2', '2023-11-17', '18:00', '19:30');


INSERT INTO PlanoDeMembro (idPlanoDeMembro, nome, descricao, custoMensal, duracao)
VALUES ('1', 'Plano 1', 'Plano básico', 50, 12),
       ('2', 'Plano 2', 'Plano premium', 100, 24);


INSERT INTO PlanoDeTreino (idPlanoDeTreino, duracao, objetivo)
VALUES ('1', 30, 'Perda de Peso'),
       ('2', 45, 'Hipertrofia');


INSERT INTO Quantidade (idSala, idEquipamento, quantidade)
VALUES ('1', '1', 5),
       ('1', '2', 3),
       ('2', '3', 10);


INSERT INTO InfoInscricao (idPlanoDeMembro, idSocio, dataInicio, dataFim)
VALUES ('1', '3', '2023-01-01', '2023-12-31'),
       ('2', '4', '2023-03-15', '2025-03-15');


INSERT INTO Pagamento (idPagamento, data, limite, estado, idSocio)
VALUES ('1', '2023-01-05', '2023-01-15', 'Pendente', '3'),
       ('2', '2023-03-20', '2023-03-30', 'Concluído', '4');


INSERT INTO Aula (idAula, nomeAula, descricao, idTreinador, idSala)
VALUES ('1', 'Aula de Zumba', 'Aula de dança e ritmo', '2', '1'),
       ('2', 'Treino Funcional', 'Treino variado e intenso', '1', '2');


INSERT INTO SocioTreinadorPlanoDeTreino (idSocio, idTreinador, idPlanoDeTreino)
VALUES ('3', '1', '1'),
       ('4', '2', '2');


INSERT INTO AulaExercicio (idAula, idExercicio)
VALUES ('1', '1'),
       ('2', '2');


INSERT INTO AulaHorarioSocio (idSocio, idHorario, idAula)
VALUES ('3', '1', '1'),
       ('4', '2', '2');


INSERT INTO AulaPlanoDeTreino (idAula, idPlanoDeTreino)
VALUES ('1', '1'),
       ('2', '2');


INSERT INTO PlanoDeTreinoExercicio (idPlanoDeTreino, idExercicio)
VALUES ('1', '1'),
       ('2', '2');


COMMIT TRANSACTION;
PRAGMA foreign_keys = on;