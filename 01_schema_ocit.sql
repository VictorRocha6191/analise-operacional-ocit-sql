CREATE TABLE escolas (
    id_escola INT PRIMARY KEY,
    nome_escola VARCHAR(100),
    cidade VARCHAR(50),
    tipo_rede VARCHAR(20) -- Publica ou Privada
);

CREATE TABLE inscricoes_ocit (
    id_inscricao INT PRIMARY KEY,
    id_escola INT,
    nome_aluno VARCHAR(100),
    serie VARCHAR(20),
    data_inscricao DATE,
    status_confirmacao VARCHAR(20), -- Confirmado, Pendente, Cancelado
    canal_contato VARCHAR(20),      -- WhatsApp, Email, Escola
    data_ultimo_contato DATE,
    FOREIGN KEY (id_escola) REFERENCES escolas(id_escola)
);

-- Dados de exemplo refletindo o fluxo operacional da comissão
INSERT INTO escolas VALUES
(1, 'E.E. Prof. José Maria', 'Itapeva', 'Publica'),
(2, 'Colégio Objetivo Itapeva', 'Itapeva', 'Privada'),
(3, 'ETEC Dr. Demétrio Azevedo Jr.', 'Itapeva', 'Publica'),
(4, 'E.E. Zulmira de Oliveira', 'Itararé', 'Publica');

INSERT INTO inscricoes_ocit VALUES
(1001, 1, 'Ana Souza', '2º EM', '2026-04-01', 'Confirmado', 'WhatsApp', '2026-04-05'),
(1002, 1, 'Bruno Lima', '3º EM', '2026-04-02', 'Pendente', 'Email', '2026-04-06'),
(1003, 2, 'Carla Dias', '1º EM', '2026-04-03', 'Confirmado', 'Email', '2026-04-04'),
(1004, 3, 'Diego Alves', '3º EM', '2026-04-03', 'Pendente', 'Email', NULL),
(1005, 3, 'Elena Martins', '2º EM', '2026-04-05', 'Confirmado', 'WhatsApp', '2026-04-07'),
(1006, 4, 'Felipe Rocha', '3º EM', '2026-04-06', 'Pendente', 'Escola', '2026-04-08');
