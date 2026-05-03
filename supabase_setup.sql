-- Execute este arquivo no Supabase em SQL Editor para liberar o sistema.
-- Versao simples para o app funcionar direto no navegador com a chave anon.
-- Observacao: para producao, o ideal e migrar para Supabase Auth + RLS por usuario.

alter table oficinas disable row level security;
alter table usuarios disable row level security;
alter table clientes disable row level security;
alter table ordens_servico disable row level security;

alter table ordens_servico
add column if not exists arquivada boolean not null default false;

alter table usuarios
add column if not exists inicio_plano timestamp;

alter table usuarios
add column if not exists vencimento_plano timestamp;

alter table usuarios
add column if not exists status_plano text not null default 'ativo';

alter table usuarios
alter column inicio_plano type timestamp using inicio_plano::timestamp;

alter table usuarios
alter column vencimento_plano type timestamp using vencimento_plano::timestamp;

insert into usuarios (email, senha, tipo, oficina_id)
values ('admin@oficina.com', '123456', 'master', null)
on conflict do nothing;
