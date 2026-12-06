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
