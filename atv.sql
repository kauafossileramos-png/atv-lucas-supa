-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.usuarios (
  id integer NOT NULL DEFAULT nextval('usuarios_id_seq'::regclass),
  email character varying NOT NULL UNIQUE,
  criado_em timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT usuarios_pkey PRIMARY KEY (id)
);
CREATE TABLE public.perfis (
  usuario_id integer NOT NULL,
  nome_completo character varying,
  biografia text,
  data_nascimento date,
  CONSTRAINT perfis_pkey PRIMARY KEY (usuario_id),
  CONSTRAINT perfis_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id)
);
CREATE TABLE public.postagens (
  id integer NOT NULL DEFAULT nextval('postagens_id_seq'::regclass),
  usuario_id integer,
  titulo character varying NOT NULL,
  conteudo text,
  criado_em timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT postagens_pkey PRIMARY KEY (id),
  CONSTRAINT postagens_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id)
);
CREATE TABLE public.tags (
  id integer NOT NULL DEFAULT nextval('tags_id_seq'::regclass),
  nome character varying NOT NULL UNIQUE,
  CONSTRAINT tags_pkey PRIMARY KEY (id)
);
CREATE TABLE public.postagens_tags (
  postagem_id integer NOT NULL,
  tag_id integer NOT NULL,
  CONSTRAINT postagens_tags_pkey PRIMARY KEY (postagem_id, tag_id),
  CONSTRAINT postagens_tags_postagem_id_fkey FOREIGN KEY (postagem_id) REFERENCES public.postagens(id),
  CONSTRAINT postagens_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(id)
);
