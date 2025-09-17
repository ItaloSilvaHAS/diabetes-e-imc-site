-- Criar banco de dados CASO não existir
CREATE DATABASE IF NOT EXISTS diabetes;

-- Usar o banco de dados
USE diabetes;

-- Criar tabela paciente
CREATE TABLE IF NOT EXISTS paciente (
    ID_PC INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    Nome_PC VARCHAR(50),
    Idade INT,
    Peso FLOAT,
    Sexo VARCHAR(2),
    Naft INT
);

-- Criar tabela controle_dt
CREATE TABLE IF NOT EXISTS controle_dt (
    ID_DT INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    Glicose FLOAT,
    Gord_fig FLOAT,
    Dt DATE,
    Hora DATETIME,
    ID_PC INT,
    FOREIGN KEY (ID_PC) REFERENCES paciente(ID_PC)
);

-- Criar tabela medicamentos
CREATE TABLE IF NOT EXISTS medicamentos (
    ID_MED INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    Medicamento VARCHAR(45),
    Dose_med VARCHAR(45),
    Paciente INT,
    FOREIGN KEY (Paciente) REFERENCES paciente(ID_PC)
);

-- Criar tabela glicemia
CREATE TABLE IF NOT EXISTS glicemia (
    ID_Glicemia INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    Glicose DECIMAL(5,2) NOT NULL,
    Dt DATE NOT NULL,
    Hora TIME NOT NULL,
    ID_PC INT,
    FOREIGN KEY (ID_PC) REFERENCES paciente(ID_PC)
);

-- Inserir pacientes
INSERT INTO paciente (Nome_PC, Idade, Peso, Sexo, Naft)
VALUES 
('João Silva', 35, 70.5, 'M', 1),
('Maria Santos', 28, 55.2, 'F', 0),
('Pedro Oliveira', 42, 80.1, 'M', 1);

-- Inserir controle_dt
INSERT INTO controle_dt (Glicose, Gord_fig, Dt, Hora, ID_PC)
VALUES 
(120.0, 30.5, '2022-01-01', NOW(), 1),
(100.0, 25.1, '2022-01-02', NOW(), 2),
(140.0, 35.2, '2022-01-03', NOW(), 3);

-- Inserir medicamentos
INSERT INTO medicamentos (Medicamento, Dose_med, Paciente)
VALUES 
('Metformina', '500mg', 1),
('Insulina', '10 UI', 2),
('Glimepirida', '2mg', 3);

-- Inserir glicemia
INSERT INTO glicemia (Glicose, Dt, Hora, ID_PC)
VALUES 
(120.0, '2022-01-01', '08:00:00', 1),
(100.0, '2022-01-02', '09:00:00', 2),
(140.0, '2022-01-03', '10:00:00', 3);

-- Consultas simples
SELECT * FROM paciente;
SELECT * FROM controle_dt;
SELECT * FROM medicamentos;
SELECT * FROM glicemia;

-- INNER JOIN entre paciente e glicemia
SELECT
    paciente.Nome_PC,
    glicemia.Glicose,
    glicemia.Dt,
    glicemia.Hora
FROM
    glicemia
INNER JOIN paciente ON glicemia.ID_PC = paciente.ID_PC;

-- INNER JOIN entre paciente e controle_dt
SELECT
    paciente.Nome_PC,
    controle_dt.Glicose,
    controle_dt.Dt,
    controle_dt.Hora
FROM
    controle_dt
INNER JOIN paciente ON controle_dt.ID_PC = paciente.ID_PC;

-- LEFT JOIN: Mostrar todos os pacientes e suas glicemias (se houver)
SELECT
    paciente.Nome_PC,
    glicemia.Glicose,
    glicemia.Dt,
    glicemia.Hora
FROM
    paciente
LEFT JOIN glicemia ON paciente.ID_PC = glicemia.ID_PC;

-- RIGHT JOIN: Mostrar todas as medições de controle_dt e seus pacientes (se houver)
SELECT
    controle_dt.Glicose,
    controle_dt.Dt,
    controle_dt.Hora,
    paciente.Nome_PC
FROM
    controle_dt
RIGHT JOIN paciente ON controle_dt.ID_PC = paciente.ID_PC;
