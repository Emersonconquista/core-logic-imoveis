CREATE DATABASE core_logic_imoveis;
USE core_logic_imoveis;
CREATE TABLE proprietarios (
    id_proprietario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de Imóveis
CREATE TABLE imoveis (
    id_imovel INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT,
    preco DECIMAL(12, 2) NOT NULL,
    tipo ENUM('Casa', 'Apartamento', 'Terreno', 'Comercial') NOT NULL,
    cidade VARCHAR(100) DEFAULT 'São Carlos',
    status ENUM('Disponível', 'Vendido', 'Alugado') DEFAULT 'Disponível',
    id_proprietario INT,
    FOREIGN KEY (id_proprietario) REFERENCES proprietarios(id_proprietario)
        ON DELETE CASCADE
);

-- Inserindo Proprietários de exemplo
INSERT INTO proprietarios (nome, email, telefone) VALUES
('Investimentos São Carlos', 'contato@investsc.com.br', '16999991111'),
('Empreendimentos Tech', 'adm@techhouses.com.br', '16999992222');

-- Inserindo Imóveis vinculados aos proprietários
INSERT INTO imoveis (titulo, descricao, preco, tipo, id_proprietario) VALUES
('Loft Premium Centro', 'Loft moderno com excelente localização.', 450000.00, 'Apartamento', 1),
('Casa Condomínio Damha', 'Casa de alto padrão em condomínio fechado.', 2500000.00, 'Casa', 2),
('Salão Comercial Vila Prado', 'Ideal para lojas ou escritórios.', 850000.00, 'Comercial', 1);

SELECT i.titulo, i.preco, i.tipo, p.nome AS proprietario
FROM imoveis i
JOIN proprietarios p ON i.id_proprietario = p.id_proprietario;

SELECT titulo, preco, tipo, cidade
FROM imoveis
WHERE status = 'Disponível';
