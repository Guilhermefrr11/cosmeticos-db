## Table `admin_acoes`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `admin_id` | `int4` |  Nullable |
| `acao` | `text` |  Nullable |
| `tabela_afetada` | `varchar` |  Nullable |
| `registro_id` | `int4` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `avaliacoes`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  |
| `produto_id` | `int4` |  |
| `nota` | `int4` |  |
| `comentario` | `text` |  Nullable |
| `created_at` | `timestamp` |  Nullable |
| `aprovado` | `bool` |  Nullable |

## Table `carrinho`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  |
| `produto_id` | `int4` |  |
| `quantidade` | `int4` |  |
| `created_at` | `timestamp` |  Nullable |

## Table `categorias`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `nome` | `varchar` |  Unique |

## Table `cupons`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `codigo` | `varchar` |  Unique |
| `desconto` | `numeric` |  |
| `tipo_desconto` | `varchar` |  Nullable |
| `validade` | `timestamp` |  Nullable |
| `ativo` | `bool` |  Nullable |
| `created_at` | `timestamp` |  Nullable |
| `uso_maximo` | `int4` |  Nullable |
| `quantidade_usada` | `int4` |  Nullable |
| `valor_minimo` | `numeric` |  Nullable |

## Table `enderecos`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  |
| `cep` | `varchar` |  Nullable |
| `rua` | `varchar` |  Nullable |
| `numero` | `varchar` |  Nullable |
| `complemento` | `varchar` |  Nullable |
| `bairro` | `varchar` |  Nullable |
| `cidade` | `varchar` |  Nullable |
| `estado` | `varchar` |  Nullable |
| `principal` | `bool` |  Nullable |

## Table `estoque_movimentacoes`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `produto_id` | `int4` |  |
| `tipo` | `varchar` |  Nullable |
| `quantidade` | `int4` |  Nullable |
| `motivo` | `text` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `favoritos`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  |
| `produto_id` | `int4` |  |
| `created_at` | `timestamp` |  Nullable |

## Table `fretes`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `pedido_id` | `int4` |  Unique |
| `cep` | `varchar` |  Nullable |
| `endereco` | `text` |  Nullable |
| `cidade` | `varchar` |  Nullable |
| `estado` | `varchar` |  Nullable |
| `valor_frete` | `numeric` |  Nullable |
| `status` | `varchar` |  Nullable |
| `codigo_rastreio` | `varchar` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `historico`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  Nullable |
| `acao` | `text` |  |
| `ip` | `varchar` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `logs`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  Nullable |
| `nivel` | `varchar` |  Nullable |
| `mensagem` | `text` |  Nullable |
| `origem` | `varchar` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `pagamentos`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `pedido_id` | `int4` |  Unique |
| `metodo` | `varchar` |  Nullable |
| `status` | `varchar` |  Nullable |
| `valor` | `numeric` |  |
| `transaction_id` | `text` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `pedido_itens`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `pedido_id` | `int4` |  |
| `produto_id` | `int4` |  |
| `quantidade` | `int4` |  |
| `preco_unitario` | `numeric` |  |

## Table `pedidos`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  |
| `status` | `varchar` |  Nullable |
| `valor_total` | `numeric` |  |
| `forma_pagamento` | `varchar` |  Nullable |
| `endereco_entrega` | `text` |  Nullable |
| `created_at` | `timestamp` |  Nullable |
| `cupom_id` | `int4` |  Nullable |

## Table `produto_imagens`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `produto_id` | `int4` |  |
| `url` | `text` |  |
| `principal` | `bool` |  Nullable |

## Table `produtos`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `nome` | `varchar` |  |
| `descricao` | `text` |  Nullable |
| `preco` | `numeric` |  |
| `categoria_id` | `int4` |  Nullable |
| `estoque` | `int4` |  Nullable |
| `imagem` | `text` |  Nullable |
| `ativo` | `bool` |  Nullable |
| `created_at` | `timestamp` |  Nullable |
| `sku` | `varchar` |  Nullable Unique |
| `slug` | `varchar` |  Nullable Unique |

## Table `refresh_tokens`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `usuario_id` | `int4` |  Nullable |
| `token` | `text` |  |
| `expires_at` | `timestamp` |  Nullable |
| `created_at` | `timestamp` |  Nullable |

## Table `usuarios`

### Columns

| Name | Type | Constraints |
|------|------|-------------|
| `id` | `int4` | Primary Identity |
| `nome` | `varchar` |  |
| `email` | `varchar` |  Unique |
| `senha` | `text` |  |
| `telefone` | `varchar` |  Nullable |
| `endereco` | `text` |  Nullable |
| `created_at` | `timestamp` |  Nullable |
| `tipo_usuario` | `varchar` |  Nullable |
| `cpf` | `varchar` |  Nullable Unique |

