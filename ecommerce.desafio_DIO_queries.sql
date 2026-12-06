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
