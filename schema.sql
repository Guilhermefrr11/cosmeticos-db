SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;


CREATE TABLE public.admin_acoes (
    id integer NOT NULL,
    admin_id integer,
    acao text,
    tabela_afetada character varying(100),
    registro_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.admin_acoes ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.admin_acoes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.avaliacoes (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    produto_id integer NOT NULL,
    nota integer NOT NULL,
    comentario text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    aprovado boolean DEFAULT false,
    CONSTRAINT avaliacoes_nota_check CHECK (((nota >= 1) AND (nota <= 5)))
);



ALTER TABLE public.avaliacoes ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.avaliacoes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.carrinho (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    produto_id integer NOT NULL,
    quantidade integer DEFAULT 1 NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.carrinho ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.carrinho_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.categorias (
    id integer NOT NULL,
    nome character varying(100) NOT NULL
);



ALTER TABLE public.categorias ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.categorias_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.cupons (
    id integer NOT NULL,
    codigo character varying(50) NOT NULL,
    desconto numeric(10,2) NOT NULL,
    tipo_desconto character varying(20) DEFAULT 'percentual'::character varying,
    validade timestamp without time zone,
    ativo boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    uso_maximo integer,
    quantidade_usada integer DEFAULT 0,
    valor_minimo numeric(10,2)
);



ALTER TABLE public.cupons ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cupons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.enderecos (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    cep character varying(8),
    rua character varying(255),
    numero character varying(20),
    complemento character varying(20),
    bairro character varying(50),
    cidade character varying(100),
    estado character varying(100),
    principal boolean DEFAULT false
);



ALTER TABLE public.enderecos ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.enderecos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.estoque_movimentacoes (
    id integer NOT NULL,
    produto_id integer NOT NULL,
    tipo character varying(20),
    quantidade integer,
    motivo text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.estoque_movimentacoes ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estoque_movimentacoes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.favoritos (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    produto_id integer NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.favoritos ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.favoritos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.fretes (
    id integer NOT NULL,
    pedido_id integer NOT NULL,
    cep character varying(20),
    endereco text,
    cidade character varying(100),
    estado character varying(50),
    valor_frete numeric(10,2),
    status character varying(30) DEFAULT 'preparando'::character varying,
    codigo_rastreio character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.fretes ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.fretes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.historico (
    id integer NOT NULL,
    usuario_id integer,
    acao text NOT NULL,
    ip character varying(50),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.historico ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.historico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.logs (
    id integer NOT NULL,
    usuario_id integer,
    nivel character varying(20),
    mensagem text,
    origem character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.logs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.pagamentos (
    id integer NOT NULL,
    pedido_id integer NOT NULL,
    metodo character varying(50),
    status character varying(30) DEFAULT 'pendente'::character varying,
    valor numeric(10,2) NOT NULL,
    transaction_id text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.pagamentos ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pagamentos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.pedido_itens (
    id integer NOT NULL,
    pedido_id integer NOT NULL,
    produto_id integer NOT NULL,
    quantidade integer NOT NULL,
    preco_unitario numeric(10,2) NOT NULL
);



ALTER TABLE public.pedido_itens ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pedido_itens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.pedidos (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    status character varying(30) DEFAULT 'pendente'::character varying,
    valor_total numeric(10,2) NOT NULL,
    forma_pagamento character varying(50),
    endereco_entrega text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    cupom_id integer,
    CONSTRAINT pedidos_status_check CHECK (((status)::text = ANY ((ARRAY['pendente'::character varying, 'pago'::character varying, 'processando'::character varying, 'enviado'::character varying, 'entregue'::character varying, 'cancelado'::character varying, 'reembolsado'::character varying])::text[])))
);



ALTER TABLE public.pedidos ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pedidos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.produto_imagens (
    id integer NOT NULL,
    produto_id integer NOT NULL,
    url text NOT NULL,
    principal boolean DEFAULT false
);



ALTER TABLE public.produto_imagens ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.produto_imagens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.produtos (
    id integer NOT NULL,
    nome character varying(150) NOT NULL,
    descricao text,
    preco numeric(10,2) NOT NULL,
    categoria_id integer,
    estoque integer DEFAULT 0,
    imagem text,
    ativo boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    sku character varying(50),
    slug character varying(255)
);



ALTER TABLE public.produtos ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.produtos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.refresh_tokens (
    id integer NOT NULL,
    usuario_id integer,
    token text NOT NULL,
    expires_at timestamp without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);



ALTER TABLE public.refresh_tokens ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nome character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    senha text NOT NULL,
    telefone character varying(20),
    endereco text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    tipo_usuario character varying(20) DEFAULT 'cliente'::character varying,
    cpf character varying(11),
    CONSTRAINT usuarios_cpf_check CHECK (((cpf)::text ~ '^[0-9]{11}$'::text)),
    CONSTRAINT usuarios_tipo_usuario_check CHECK (((tipo_usuario)::text = ANY ((ARRAY['admin'::character varying, 'cliente'::character varying, 'financeiro'::character varying, 'estoque'::character varying, 'suporte'::character varying])::text[])))
);



ALTER TABLE public.usuarios ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.usuarios_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


INSERT INTO public.categorias OVERRIDING SYSTEM VALUE VALUES (1, 'Perfumes');
INSERT INTO public.categorias OVERRIDING SYSTEM VALUE VALUES (2, 'Skincare');
INSERT INTO public.categorias OVERRIDING SYSTEM VALUE VALUES (3, 'Maquiagem');
INSERT INTO public.produtos OVERRIDING SYSTEM VALUE VALUES (1, 'Perfume Árabe', 'Fragância Importada', 249.90, 1, 15, NULL, true, '2026-05-22 20:58:57.547538', NULL, NULL);
INSERT INTO public.produtos OVERRIDING SYSTEM VALUE VALUES (2, 'Hidratante Facial', 'Hidratação Profunda', 79.90, 2, 30, NULL, true, '2026-05-22 20:58:57.547538', NULL, NULL);
INSERT INTO public.usuarios OVERRIDING SYSTEM VALUE VALUES (1, 'Guilherme Ferreira Marques', 'guilherme.dev.ferreira@gmail.com', 'teste123', '(01)91234-5678', 'Rua Exemplo, 00 - Bairro - Cidade', '2026-05-22 14:30:00', 'admin', '12345678912');


SELECT pg_catalog.setval('public.admin_acoes_id_seq', 1, false);



SELECT pg_catalog.setval('public.avaliacoes_id_seq', 1, false);



SELECT pg_catalog.setval('public.carrinho_id_seq', 1, false);



SELECT pg_catalog.setval('public.categorias_id_seq', 4, true);



SELECT pg_catalog.setval('public.cupons_id_seq', 1, false);



SELECT pg_catalog.setval('public.enderecos_id_seq', 1, false);



SELECT pg_catalog.setval('public.estoque_movimentacoes_id_seq', 1, false);



SELECT pg_catalog.setval('public.favoritos_id_seq', 1, false);



SELECT pg_catalog.setval('public.fretes_id_seq', 1, false);



SELECT pg_catalog.setval('public.historico_id_seq', 1, false);


SELECT pg_catalog.setval('public.logs_id_seq', 1, false);



SELECT pg_catalog.setval('public.pagamentos_id_seq', 1, false);


SELECT pg_catalog.setval('public.pedido_itens_id_seq', 1, false);



SELECT pg_catalog.setval('public.pedidos_id_seq', 1, false);


SELECT pg_catalog.setval('public.produto_imagens_id_seq', 1, false);


SELECT pg_catalog.setval('public.produtos_id_seq', 2, true);



SELECT pg_catalog.setval('public.refresh_tokens_id_seq', 1, false);



SELECT pg_catalog.setval('public.usuarios_id_seq', 1, true);


ALTER TABLE ONLY public.admin_acoes
    ADD CONSTRAINT admin_acoes_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.avaliacoes
    ADD CONSTRAINT avaliacoes_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.carrinho
    ADD CONSTRAINT carrinho_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.carrinho
    ADD CONSTRAINT carrinho_unique UNIQUE (usuario_id, produto_id);



ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT categorias_nome_key UNIQUE (nome);


ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT categorias_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.cupons
    ADD CONSTRAINT cupons_codigo_key UNIQUE (codigo);



ALTER TABLE ONLY public.cupons
    ADD CONSTRAINT cupons_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.enderecos
    ADD CONSTRAINT enderecos_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.estoque_movimentacoes
    ADD CONSTRAINT estoque_movimentacoes_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.favoritos
    ADD CONSTRAINT favoritos_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.favoritos
    ADD CONSTRAINT favoritos_unique UNIQUE (usuario_id, produto_id);



ALTER TABLE ONLY public.fretes
    ADD CONSTRAINT fretes_pedido_id_key UNIQUE (pedido_id);



ALTER TABLE ONLY public.fretes
    ADD CONSTRAINT fretes_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.historico
    ADD CONSTRAINT historico_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.logs
    ADD CONSTRAINT logs_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.pagamentos
    ADD CONSTRAINT pagamentos_pedido_id_key UNIQUE (pedido_id);


ALTER TABLE ONLY public.pagamentos
    ADD CONSTRAINT pagamentos_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.pedido_itens
    ADD CONSTRAINT pedido_itens_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.produto_imagens
    ADD CONSTRAINT produto_imagens_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_pkey PRIMARY KEY (id);


ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_sku_key UNIQUE (sku);



ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_slug_key UNIQUE (slug);


ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_cpf_key UNIQUE (cpf);


ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_email_key UNIQUE (email);


ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


CREATE INDEX idx_pedido_itens_pedido ON public.pedido_itens USING btree (pedido_id);



CREATE INDEX idx_pedidos_usuario ON public.pedidos USING btree (usuario_id);


CREATE INDEX idx_produtos_categoria ON public.produtos USING btree (categoria_id);


CREATE INDEX idx_produtos_nome ON public.produtos USING btree (nome);



CREATE INDEX idx_usuarios_cpf ON public.usuarios USING btree (cpf);



CREATE INDEX idx_usuarios_email ON public.usuarios USING btree (email);


ALTER TABLE ONLY public.admin_acoes
    ADD CONSTRAINT admin_acoes_admin_id_fkey FOREIGN KEY (admin_id) REFERENCES public.usuarios(id);



ALTER TABLE ONLY public.avaliacoes
    ADD CONSTRAINT avaliacoes_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id) ON DELETE CASCADE;



ALTER TABLE ONLY public.avaliacoes
    ADD CONSTRAINT avaliacoes_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.carrinho
    ADD CONSTRAINT carrinho_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.carrinho
    ADD CONSTRAINT carrinho_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.enderecos
    ADD CONSTRAINT enderecos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.estoque_movimentacoes
    ADD CONSTRAINT estoque_movimentacoes_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id);


ALTER TABLE ONLY public.favoritos
    ADD CONSTRAINT favoritos_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.favoritos
    ADD CONSTRAINT favoritos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.fretes
    ADD CONSTRAINT fretes_pedido_id_fkey FOREIGN KEY (pedido_id) REFERENCES public.pedidos(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.historico
    ADD CONSTRAINT historico_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE SET NULL;


ALTER TABLE ONLY public.logs
    ADD CONSTRAINT logs_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE SET NULL;


ALTER TABLE ONLY public.pagamentos
    ADD CONSTRAINT pagamentos_pedido_id_fkey FOREIGN KEY (pedido_id) REFERENCES public.pedidos(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.pedido_itens
    ADD CONSTRAINT pedido_itens_pedido_id_fkey FOREIGN KEY (pedido_id) REFERENCES public.pedidos(id) ON DELETE CASCADE;


ALTER TABLE ONLY public.pedido_itens
    ADD CONSTRAINT pedido_itens_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id);


ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_cupom_id_fkey FOREIGN KEY (cupom_id) REFERENCES public.cupons(id);


ALTER TABLE ONLY public.pedidos
    ADD CONSTRAINT pedidos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);


ALTER TABLE ONLY public.produto_imagens
    ADD CONSTRAINT produto_imagens_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produtos(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.produtos
    ADD CONSTRAINT produtos_categoria_id_fkey FOREIGN KEY (categoria_id) REFERENCES public.categorias(id);

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id);