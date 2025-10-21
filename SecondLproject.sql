CREATE DATABASE oficina;
USE oficina;

-- Tabela: cliente
CREATE TABLE cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    cnh VARCHAR(12) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    endereco VARCHAR(255)
);

-- Tabela: veiculo
CREATE TABLE veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    marca VARCHAR(45),
    modelo VARCHAR(45),
    cor VARCHAR(30),
    cliente_id INT NOT NULL,
    FOREIGN KEY (cliente_id) references cliente(idCliente)
);


-- Tabela: equipe
CREATE TABLE equipe (
    idEquipe INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL
);

-- Tabela: mecanico
CREATE TABLE mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    telefone VARCHAR(15),
    endereco VARCHAR(255),
    equipe_id INT,
    FOREIGN KEY (equipe_id) REFERENCES equipe(idEquipe)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Tabela: ordem_servico
CREATE TABLE ordem_servico (
    idOrdemServico INT PRIMARY KEY AUTO_INCREMENT,
    data_emissao DATE NOT NULL,
    data_entrega DATE NOT NULL,
    valor_total FLOAT CHECK (valor_total >= 0),
    status ENUM('Na fila','Em desenvolvimento','Finalizado') NOT NULL,
    veiculo_id INT NOT NULL,
    equipe_id INT NOT NULL,
    FOREIGN KEY (veiculo_id) REFERENCES veiculo(idVeiculo)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (equipe_id) REFERENCES equipe(idEquipe)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Tabela: autorizacao
CREATE TABLE autorizacao (
    idAutorizacao INT PRIMARY KEY AUTO_INCREMENT,
    data_autorizacao DATE NOT NULL,
    cliente_id INT NOT NULL,
    ordem_servico_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES cliente(idCliente)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (ordem_servico_id) REFERENCES ordem_servico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Tabela: equipe_mecanico
CREATE TABLE equipe_mecanico (
    equipe_id INT,
    mecanico_id INT,
    data_inicio DATE NOT NULL,
    PRIMARY KEY (equipe_id, mecanico_id),
    FOREIGN KEY (equipe_id) REFERENCES equipe(idEquipe)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (mecanico_id) REFERENCES mecanico(idMecanico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Tabela: peca
CREATE TABLE peca (
    idPeca INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    marca VARCHAR(45),
    preco FLOAT CHECK (preco >= 0)
);

-- Tabela: ordem_servico_peca
CREATE TABLE ordem_servico_peca (
    ordem_servico_id INT,
    peca_id INT,
    quantidade INT CHECK (quantidade > 0),
    PRIMARY KEY (ordem_servico_id, peca_id),
    FOREIGN KEY (ordem_servico_id) REFERENCES ordem_servico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (peca_id) REFERENCES peca(idPeca)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Tabela: servico
CREATE TABLE servico (
    idServico INT PRIMARY KEY AUTO_INCREMENT,
    categoria VARCHAR(45) NOT NULL,
    descricao TEXT,
    preco FLOAT CHECK (preco >= 0)
);

-- Tabela: ordem_servico_servico
CREATE TABLE ordem_servico_servico (
    ordem_servico_id INT,
    servico_id INT,
    quantidade INT CHECK (quantidade > 0),
    PRIMARY KEY (ordem_servico_id, servico_id),
    FOREIGN KEY (ordem_servico_id) REFERENCES ordem_servico(idOrdemServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (servico_id) REFERENCES servico(idServico)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Inserções de exemplo

-- Clientes
INSERT INTO cliente (nome, cpf, cnh, telefone, email, endereco) VALUES
('João Silva', '12345678901', '98765432100', '11999990000', 'joao@email.com', 'Rua A, 123'),
('Maria Oliveira', '23456789012', '87654321099', '11988880000', 'maria@email.com', 'Rua B, 456');

-- Veículos
INSERT INTO veiculo (placa, marca, modelo, cor, cliente_id) VALUES
('ABC1234', 'Toyota', 'Corolla', 'Prata', 1),
('XYZ5678', 'Honda', 'Civic', 'Preto', 2);

-- Equipes
INSERT INTO equipe (nome) VALUES
('Equipe Alfa'),
('Equipe Beta');

-- Mecânicos
INSERT INTO mecanico (nome, telefone, endereco, equipe_id) VALUES
('Carlos Mendes', '11977770000', 'Rua C, 789', 1),
('Ana Souza', '11966660000', 'Rua D, 321', 2);

-- Equipe-Mecânico
INSERT INTO equipe_mecanico (equipe_id, mecanico_id, data_inicio) VALUES
(1, 1, '2025-01-10'),
(2, 2, '2025-02-15');

-- Ordens de Serviço
INSERT INTO ordem_servico (data_emissao, data_entrega, valor_total, status, veiculo_id, equipe_id) VALUES
('2025-10-01', '2025-10-05', 1200.00, 'Em desenvolvimento', 1, 1),
('2025-10-03', '2025-10-07', 800.00, 'Na fila', 2, 2);

-- Autorizações
INSERT INTO autorizacao (data_autorizacao, cliente_id, ordem_servico_id) VALUES
('2025-10-01', 1, 1),
('2025-10-03', 2, 2);

-- Peças
INSERT INTO peca (nome, marca, preco) VALUES
('Filtro de óleo', 'Bosch', 50.00),
('Pastilha de freio', 'TRW', 120.00);

-- Ordem-Serviço-Peça
INSERT INTO ordem_servico_peca (ordem_servico_id, peca_id, quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 2, 1);

-- Serviços
INSERT INTO servico (categoria, descricao, preco) VALUES
('Troca de óleo', 'Substituição do óleo do motor', 150.00),
('Revisão de freios', 'Verificação e troca das pastilhas de freio', 300.00);

-- Ordem-Serviço-Serviço
INSERT INTO ordem_servico_servico (ordem_servico_id, servico_id, quantidade) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 2, 1);

SELECT * FROM cliente;
SELECT v.placa, v.marca, v.modelo, c.nome AS cliente
FROM veiculo v
JOIN cliente c ON v.cliente_id = c.idCliente;
SELECT nome, cpf
FROM cliente
WHERE cpf LIKE '123%';
SELECT ordem_servico_id, SUM(quantidade) AS total_pecas
FROM ordem_servico_peca
GROUP BY ordem_servico_id;
SELECT idOrdemServico, valor_total, status
FROM ordem_servico
WHERE valor_total > 1000
ORDER BY valor_total DESC;
SELECT nome, telefone
FROM mecanico
WHERE equipe_id IS NULL;

