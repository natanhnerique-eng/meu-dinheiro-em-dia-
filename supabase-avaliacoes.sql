-- Meu Dinheiro em Dia — avaliações centralizadas (Supabase, plano gratuito)
--
-- Regras do criador: app totalmente gratuito, sem dados de cartão de ninguém
-- e sem informações pessoais. Por isso esta tabela guarda SOMENTE:
-- estrelas, comentário e data. Sem nome, sem e-mail, sem IP, sem documento.
--
-- Como usar (uma vez só):
--   1. Crie a conta gratuita em https://supabase.com e um projeto novo.
--   2. No painel do projeto: SQL Editor > New query > cole este arquivo
--      inteiro e clique em Run.
--   3. Em Authentication > Users, crie o usuário do administrador
--      (e-mail + senha do criador). É esse login que poderá ler/apagar.
--   4. Em Settings > API, copie a Project URL e a anon/public key e
--      preencha SUPABASE_URL e SUPABASE_ANON_KEY no topo do index.html.
--      NUNCA coloque a service_role key no app.
--
-- Como fica a segurança (RLS):
--   - Qualquer pessoa pode ENVIAR uma avaliação (insert), com limites de
--     tamanho/valores.
--   - Qualquer pessoa pode LER as avaliações (select público): os
--     comentários aparecem na tela inicial do app, anônimos (só estrelas,
--     comentário e data).
--   - Só usuário autenticado (o administrador) pode APAGAR.

create table if not exists public.avaliacoes (
  id uuid primary key default gen_random_uuid(),
  estrelas smallint not null check (estrelas between 1 and 5),
  comentario text not null default '' check (char_length(comentario) <= 1000),
  criado_em timestamptz not null default now()
);

alter table public.avaliacoes enable row level security;

-- Enviar avaliação: público, mas só estrelas + comentário (sem dados pessoais).
drop policy if exists "avaliacoes_insert_publico" on public.avaliacoes;
create policy "avaliacoes_insert_publico"
  on public.avaliacoes for insert
  to anon, authenticated
  with check (estrelas between 1 and 5 and char_length(comentario) <= 1000);

-- Ler avaliações: público (comentários na tela inicial do app) e também
-- o administrador autenticado.
drop policy if exists "avaliacoes_select_adm" on public.avaliacoes;
create policy "avaliacoes_select_adm"
  on public.avaliacoes for select
  to authenticated
  using (true);

drop policy if exists "avaliacoes_select_publico" on public.avaliacoes;
create policy "avaliacoes_select_publico"
  on public.avaliacoes for select
  to anon
  using (true);

-- Apagar avaliação: só o administrador autenticado.
drop policy if exists "avaliacoes_delete_adm" on public.avaliacoes;
create policy "avaliacoes_delete_adm"
  on public.avaliacoes for delete
  to authenticated
  using (true);

-- Permissões de tabela (projetos novos do Supabase não expõem a tabela
-- automaticamente; sem estes GRANTs a API responde 401 permission denied).
-- A RLS acima continua valendo por cima destas permissões.
grant insert, select on public.avaliacoes to anon;
grant select, delete on public.avaliacoes to authenticated;

-- Sem policy de UPDATE: avaliação enviada não pode ser alterada por ninguém.
