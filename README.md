# E-commerce - Desafio DIO

Projeto de modelagem lógica de um banco de dados MySQL para representar as
principais operações de uma loja virtual. O esquema foi elaborado para o
exercício de modelagem da DIO; os scripts de dados e consultas permitem
demonstrar e testar as relações definidas.

## Arquivos

- `ecommerce.desafio_DIO.sql`: cria o banco `ecommerce` e as tabelas.
- `inserção de dados e queries.sql`: script consolidado que carrega os dados
  fictícios e executa as consultas demonstrativas.
- `ecommerce.desafio_DIO_seed.sql`: insere registros fictícios relacionados
  entre si para testes.
- `ecommerce.desafio_DIO_queries.sql`: exemplos de SELECT, filtros,
  atributos derivados, ordenação, agrupamento com HAVING e junções.

## Modelo lógico

- **Cliente** guarda os dados comuns e o tipo de pessoa. `Cliente_PF` e
  `Cliente_PJ` armazenam os dados específicos de cada tipo; cada cadastro
  especializado referencia um cliente.
- **Pedido** pertence a um cliente. A tabela de associação
  `Relação de Produto/pedido` liga pedidos e produtos e registra quantidade e
  disponibilidade. Essa relação permite vários produtos por pedido e que um
  produto apareça em vários pedidos.
- **Produto** registra categoria, descrição e valor.
- **Fornecedor** e `Disponibilizando um produto` representam os fornecedores
  e os produtos que disponibilizam.
- **Estoque** e `Produtos_has_Estoque` registram a quantidade de cada produto
  em cada local de estoque.
- **Terceiro - Vendedor** e `Produtos por Vendedor (terceiro)` representam
  vendedores terceiros e seu catálogo/quantidade anunciada.
- **Forma de Pagamento** pertence a um cliente. `Pedido_Pagamento` associa
  pedidos a formas de pagamento e guarda o valor pago.
- **Entrega** registra o status de envio e o código de rastreio de um pedido.

As tabelas de associação usam chaves estrangeiras para preservar a integridade
referencial. A quantidade de itens do pedido é armazenada como inteiro; o
subtotal e o total com frete são calculados nas consultas, não persistidos
separadamente.

## Como executar

Use MySQL 8.0 ou compatível e uma base de testes. Primeiro execute
`ecommerce.desafio_DIO.sql` para criar o esquema. Depois, escolha **uma** das
formas abaixo:

1. **Script consolidado:** execute `inserção de dados e queries.sql`. Ele
   carrega os dados de teste e, em seguida, executa as consultas.
2. **Scripts separados:** execute `ecommerce.desafio_DIO_seed.sql` e depois
   `ecommerce.desafio_DIO_queries.sql`.

No MySQL Workbench, abra e execute os arquivos na ordem escolhida. Pela linha
de comando, a partir desta pasta, a opção consolidada é:

```sh
mysql -u SEU_USUARIO -p < ecommerce.desafio_DIO.sql
mysql -u SEU_USUARIO -p < "inserção de dados e queries.sql"
```

Para executar os arquivos separados, use no lugar da segunda linha:

```sh
mysql -u SEU_USUARIO -p < ecommerce.desafio_DIO_seed.sql
mysql -u SEU_USUARIO -p < ecommerce.desafio_DIO_queries.sql
```

Escolha apenas uma forma de carga: não execute o script consolidado e o arquivo
`seed` na mesma base, pois ambos inserem os mesmos registros. A carga usa IDs
fixos e deve ser executada uma única vez; repeti-la sem limpar os dados pode
gerar violações de chaves primárias/únicas.

## Consultas demonstradas

O arquivo de consultas separa os exemplos por objetivo para facilitar a
leitura:

1. `SELECT` simples para listar produtos.
2. `WHERE` para filtrar clientes pessoa jurídica.
3. Expressão derivada para calcular o subtotal dos itens.
4. `ORDER BY` para ordenar produtos por preço.
5. `GROUP BY` e `HAVING` para selecionar produtos com vendas agregadas.
6. Junções entre pedidos, clientes, itens e produtos para calcular totais.
7. Junções entre vendedores terceiros e produtos anunciados.

## Dados de teste

Os registros são fictícios e abrangem clientes PF/PJ, produtos, fornecedores,
estoques, pedidos com diferentes status, pagamentos, vendedores terceiros e
entregas. O conjunto foi escolhido para que as consultas de agrupamento,
filtro e junções retornem exemplos variados.
