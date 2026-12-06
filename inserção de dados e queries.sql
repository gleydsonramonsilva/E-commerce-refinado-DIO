-- Script consolidado de persistência de dados e consultas do e-commerce.
-- Execute ecommerce.desafio_DIO.sql antes deste arquivo.
-- Este arquivo reúne a carga de teste e as consultas em um único fluxo.

-- Dados fictícios para testes do esquema ecommerce.
-- Execute ecommerce.desafio_DIO.sql antes deste arquivo.
-- Os identificadores fixos permitem reproduzir os resultados das consultas.

USE `ecommerce`;

START TRANSACTION;

INSERT INTO `Cliente` (`idCliente`, `Endereço`, `TipoCliente`) VALUES
(101, 'Rua das Flores, 120 - São Paulo/SP', 'PF'),
(102, 'Av. Central, 500 - Campinas/SP', 'PJ'),
(103, 'Rua do Sol, 45 - Curitiba/PR', 'PF'),
(104, 'Av. Brasil, 900 - Rio de Janeiro/RJ', 'PJ');

INSERT INTO `Cliente_PF`
(`Cliente_idCliente`, `PNome`, `Nome do meio`, `Sobrenome`, `CPF`, `Data de Nascimento`) VALUES
(101, 'Ana', 'Clara', 'Souza', '11122233301', '1990-04-15'),
(103, 'Bruno', NULL, 'Lima', '22233344402', '1985-09-22');

INSERT INTO `Cliente_PJ`
(`Razão Social`, `Nome fantasia`, `CNPJ`, `Cliente_idCliente`) VALUES
('Comercial Alfa Ltda', 'Alfa Store', '12345678000101', 102),
('Tecnologia Beta S.A.', 'Beta Tech', '98765432000198', 104);

INSERT INTO `Produto` (`idProdutos`, `Categoria`, `Descrição`, `Valor`) VALUES
(201, 'Eletrônicos', 'Teclado sem fio', 149.90),
(202, 'Eletrônicos', 'Mouse óptico', 79.90),
(203, 'Acessórios', 'Suporte para notebook', 119.00),
(204, 'Eletrônicos', 'Monitor 24 polegadas', 899.00),
(205, 'Acessórios', 'Cabo USB-C', 39.90);

INSERT INTO `Fornecedor` (`idFornecedor`, `Razão Social`, `CNPJ`) VALUES
(301, 'Distribuidora Alfa Ltda', '11222333000144'),
(302, 'Importadora Beta Ltda', '55666777000188');

INSERT INTO `Disponibilizando um produto`
(`Fornecedor_idFornecedor`, `Produtos_idProdutos`) VALUES
(301, 201), (301, 202), (301, 205),
(302, 203), (302, 204);

INSERT INTO `Estoque` (`idEstoque`, `Local`) VALUES
(401, 'São Paulo - Centro de distribuição'),
(402, 'Curitiba - Depósito regional');

INSERT INTO `Produtos_has_Estoque`
(`Produtos_idProdutos`, `Estoque_idEstoque`, `Quantidade`) VALUES
(201, 401, 25), (202, 401, 40), (203, 402, 18),
(204, 401, 8), (205, 402, 100);

INSERT INTO `Terceiro - Vendedor`
(`idTerceiro - Vendedor`, `Razão Social`, `Local`, `Nome Fantasia`) VALUES
(501, 'Marketplace Gama Ltda', 'São Paulo/SP', 'Gama Marketplace'),
(502, 'Loja Delta Comércio Ltda', 'Curitiba/PR', 'Delta Online');

INSERT INTO `Produtos por Vendedor (terceiro)`
(`Terceiro - Vendedor_idTerceiro - Vendedor`, `Produtos_idProdutos`, `Quantidade`) VALUES
(501, 203, 12), (501, 205, 50), (502, 202, 7);

INSERT INTO `Pedido`
(`idPedido`, `Status do pedido`, `Descrição`, `Cliente_idCliente`, `Frete`) VALUES
(1001, 'Entregue', 'Pedido de acessórios', 101, 15.00),
(1002, 'Enviado', 'Pedido de eletrônicos', 102, 35.00),
(1003, 'Processando', 'Pedido para escritório', 103, 22.50),
(1004, 'Em andamento', 'Reposição de cabos', 104, 18.00);

INSERT INTO `Relação de Produto/pedido`
(`Produtos_idProdutos`, `Pedido_idPedido`, `Quantidade`, `Status`) VALUES
(201, 1001, 1, 'Disponível'),
(202, 1001, 2, 'Disponível'),
(203, 1002, 3, 'Disponível'),
(204, 1002, 1, 'Disponível'),
(201, 1003, 2, 'Disponível'),
(205, 1003, 4, 'Disponível'),
(205, 1004, 3, 'Disponível');

INSERT INTO `Forma de Pagamento`
(`idForma de Pagamento`, `Tipo de Pagamento`, `Detalhes`, `Validade`, `Cliente_idCliente`) VALUES
(601, 'Cartão de Crédito', 'Cartão de teste final 4242', '2028-12-31', 101),
(602, 'Pix', 'Chave fictícia de teste', NULL, 102),
(603, 'Boleto', 'Boleto de teste', NULL, 103),
(604, 'Cartão de Débito', 'Cartão de teste final 1111', '2029-06-30', 104);

INSERT INTO `Pedido_Pagamento`
(`Pedido_idPedido`, `Forma de Pagamento_idForma de Pagamento`, `Valor pago`) VALUES
(1001, 601, 324.70),
(1002, 602, 1291.00),
(1003, 603, 481.90),
(1004, 604, 137.70);

INSERT INTO `Entrega`
(`idEntrega`, `Status da entrega`, `Código de rastreio`, `Transportadora`, `Data de atualização`, `Pedido_idPedido`) VALUES
(701, 'Entregue', 'BRTESTE0001', 'Transportadora Exemplo', '2025-03-10', 1001),
(702, 'Postado', 'BRTESTE0002', 'Transportadora Exemplo', '2025-03-12', 1002),
(703, 'Preparando envio', 'BRTESTE0003', 'Logistica Demonstracao', '2025-03-13', 1003),
(704, 'Em transito', 'BRTESTE0004', 'Logística Demonstração', '2025-03-14', 1004);

COMMIT;


-- Consultas de demonstração para ecommerce.desafio_DIO.sql.
-- Execute o esquema e ecommerce.desafio_DIO_seed.sql primeiro.

USE `ecommerce`;

-- 1. Recuperação simples: lista os produtos cadastrados.
SELECT `idProdutos`, `Categoria`, `Descrição`, `Valor`
FROM `Produto`;

-- 2. Filtro WHERE: retorna somente clientes pessoa jurídica.
SELECT `idCliente`, `Endereço`, `TipoCliente`
FROM `Cliente`
WHERE `TipoCliente` = 'PJ';

-- 3. Atributo derivado: calcula o subtotal de cada item do pedido.
SELECT
    rp.`Pedido_idPedido` AS `Pedido`,
    p.`Descrição` AS `Produto`,
    rp.`Quantidade`,
    p.`Valor` AS `Valor unitario`,
    rp.`Quantidade` * p.`Valor` AS `Subtotal do item`
FROM `Relação de Produto/pedido` AS rp
INNER JOIN `Produto` AS p
    ON p.`idProdutos` = rp.`Produtos_idProdutos`
ORDER BY rp.`Pedido_idPedido`, p.`Descrição`;

-- 4. Ordenação: produtos do mais caro para o mais barato.
SELECT `idProdutos`, `Descrição`, `Valor`
FROM `Produto`
ORDER BY `Valor` DESC, `Descrição` ASC;

-- 5. HAVING: produtos com pelo menos duas unidades vendidas.
SELECT
    p.`idProdutos`,
    p.`Descrição` AS `Produto`,
    SUM(rp.`Quantidade`) AS `Unidades vendidas`
FROM `Produto` AS p
INNER JOIN `Relação de Produto/pedido` AS rp
    ON rp.`Produtos_idProdutos` = p.`idProdutos`
GROUP BY p.`idProdutos`, p.`Descrição`
HAVING SUM(rp.`Quantidade`) >= 2
ORDER BY `Unidades vendidas` DESC, p.`Descrição` ASC;

-- 6. Junções: total de cada pedido, cliente, itens e frete.
SELECT
    pe.`idPedido`,
    pe.`Status do pedido`,
    c.`idCliente`,
    c.`TipoCliente`,
    SUM(rp.`Quantidade` * p.`Valor`) AS `Subtotal dos produtos`,
    pe.`Frete`,
    SUM(rp.`Quantidade` * p.`Valor`) + pe.`Frete` AS `Total do pedido`
FROM `Pedido` AS pe
INNER JOIN `Cliente` AS c
    ON c.`idCliente` = pe.`Cliente_idCliente`
INNER JOIN `Relação de Produto/pedido` AS rp
    ON rp.`Pedido_idPedido` = pe.`idPedido`
INNER JOIN `Produto` AS p
    ON p.`idProdutos` = rp.`Produtos_idProdutos`
GROUP BY
    pe.`idPedido`,
    pe.`Status do pedido`,
    c.`idCliente`,
    c.`TipoCliente`,
    pe.`Frete`
ORDER BY pe.`idPedido`;

-- 7. Junções adicionais: produtos oferecidos por vendedores terceiros.
SELECT
    v.`Nome Fantasia` AS `Vendedor`,
    p.`Descrição` AS `Produto`,
    pv.`Quantidade` AS `Estoque anunciado`,
    p.`Valor` AS `Preço de referência`
FROM `Produtos por Vendedor (terceiro)` AS pv
INNER JOIN `Terceiro - Vendedor` AS v
    ON v.`idTerceiro - Vendedor` = pv.`Terceiro - Vendedor_idTerceiro - Vendedor`
INNER JOIN `Produto` AS p
    ON p.`idProdutos` = pv.`Produtos_idProdutos`
WHERE pv.`Quantidade` > 0
ORDER BY v.`Nome Fantasia`, p.`Descrição`;
