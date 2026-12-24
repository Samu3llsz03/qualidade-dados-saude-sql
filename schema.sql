-- 1. Tabela de Setores do Hospital
CREATE TABLE setores (
    id_setor INTEGER PRIMARY KEY,
    nome_setor TEXT NOT NULL
);

-- 2. Tabela de Leitos
CREATE TABLE leitos (
    id_leito INTEGER PRIMARY KEY,
    codigo_leito TEXT NOT NULL,
    id_setor INTEGER,
    FOREIGN KEY (id_setor) REFERENCES setores(id_setor)
);

-- 3. Tabela de Censo Diário (pacientes registrados no sistema)
CREATE TABLE censo_diario (
    id_registro INTEGER PRIMARY KEY,
    data_censo DATE NOT NULL,
    prontuario TEXT NOT NULL,
    nome_paciente TEXT NOT NULL,
    id_leito INTEGER,
    status_paciente TEXT NOT NULL,
    FOREIGN KEY (id_leito) REFERENCES leitos(id_leito)
);

-- 4. Tabela de Identificação Física (conferência de pulseira/etiqueta no leito)
CREATE TABLE identificacao_fisica (
    id_conferencia INTEGER PRIMARY KEY,
    data_conferencia DATE NOT NULL,
    prontuario TEXT NOT NULL,
    pulseira_ok TEXT NOT NULL, -- 'SIM' ou 'NAO'
    etiqueta_leito_ok TEXT NOT NULL -- 'SIM' ou 'NAO'
);

-- === POPULANDO COM DADOS FICTÍCIOS (COM INCONSISTÊNCIAS PROPOSITAIS) ===

INSERT INTO setores (id_setor, nome_setor) VALUES
(1, 'UTI Adulto 1'),
(2, 'UTI Adulto 2'),
(3, 'Psiquiatria'),
(4, 'Clínica Médica');

INSERT INTO leitos (id_leito, codigo_leito, id_setor) VALUES
(101, 'UTI1-01', 1),
(102, 'UTI1-02', 1),
(201, 'UTI2-01', 2),
(301, 'PSI-01', 3),
(302, 'PSI-02', 3),
(401, 'CM-01', 4);

INSERT INTO censo_diario (id_registro, data_censo, prontuario, nome_paciente, id_leito, status_paciente) VALUES
(1, '2026-12-24', 'PRONT-001', 'Carlos Silva', 101, 'Internado'),
(2, '2026-12-24', 'PRONT-002', 'Mariana Costa', 102, 'Internado'),
(3, '2026-12-24', 'PRONT-003', 'João Pereira', 201, 'Internado'),
(4, '2026-12-24', 'PRONT-004', 'Ana Oliveira', 301, 'Internado'),
(5, '2026-12-24', 'PRONT-005', 'Lucas Santos', 301, 'Internado'), -- ERRO PROPOSITAL: Mesmo leito 301 da Ana!
(6, '2026-12-24', 'PRONT-006', 'Fernanda Lima', 401, 'Alta'),
(7, '2026-12-24', 'PRONT-007', 'Roberto Souza', 302, 'Internado'); -- ERRO PROPOSITAL: Sem conferência física!

INSERT INTO identificacao_fisica (id_conferencia, data_conferencia, prontuario, pulseira_ok, etiqueta_leito_ok) VALUES
(1, '2026-12-24', 'PRONT-001', 'SIM', 'SIM'),
(2, '2026-12-24', 'PRONT-002', 'NAO', 'SIM'), -- ERRO: Pulseira pendente
(3, '2026-12-24', 'PRONT-003', 'SIM', 'NAO'), -- ERRO: Etiqueta do leito pendente
(4, '2026-12-24', 'PRONT-004', 'SIM', 'SIM'),
(5, '2026-12-24', 'PRONT-005', 'SIM', 'SIM'),
(6, '2026-12-24', 'PRONT-006', 'NAO', 'NAO'); -- Paciente de alta (normal não ter)