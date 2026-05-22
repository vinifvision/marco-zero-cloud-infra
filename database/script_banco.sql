-- -------------------------------------------------------------
-- Script de Criação dos Objetos do Banco de Dados
-- Projeto: Infraestrutura E-commerce Marco Zero Cosméticos
-- Disciplina: Cloud Computing - Senac PE
-- -------------------------------------------------------------

-- 1. Criação do Banco de Dados (Executado no MySQL da VM-DB)
CREATE DATABASE IF NOT EXISTS marcozero_ecommerce;
USE marcozero_ecommerce;

-- 2. Criação da Tabela de Produtos (Estrutura do Catálogo)
CREATE TABLE IF NOT EXISTS produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Inserção de Dados para Teste de Homologação (Carga Inicial)
INSERT INTO produtos (nome, preco, estoque) VALUES
('Sabonete Artesanal de Argila', 15.90, 45),
('Óleo Essencial de Lavanda Envelhecido', 42.00, 20),
('Creme Hidratante Corporal de Olinda', 28.50, 35);

-- 4. Criação e Permissões do Usuário da Aplicação (Segurança de Acesso)
-- Nota: Usuário restrito com acesso apenas à subnet da aplicação (VM-APP)
CREATE USER IF NOT EXISTS 'app_user'@'10.0.1.%' IDENTIFIED BY 'SenhaSegura123!';
GRANT SELECT, INSERT, UPDATE ON marcozero_ecommerce.* TO 'app_user'@'10.0.1.%';

-- Aplica as novas permissões imediatamente
FLUSH PRIVILEGES;