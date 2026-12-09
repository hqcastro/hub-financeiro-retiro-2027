-- Script SQL isolado para o Hub Financeiro — Retiro Espiritual 2027 (IBCT)
-- Não altera nenhuma tabela existente (familias, pagamentos, config, nucom_kanban).

create table if not exists public.retiro_financeiro_extras (
  id text primary key,
  dados jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter publication supabase_realtime add table public.retiro_financeiro_extras;

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.retiro_financeiro_extras to anon, authenticated;

alter table public.retiro_financeiro_extras enable row level security;

drop policy if exists "Acesso total retiro_financeiro_extras" on public.retiro_financeiro_extras;
create policy "Acesso total retiro_financeiro_extras"
  on public.retiro_financeiro_extras
  for all
  to anon, authenticated
  using (true)
  with check (true);

notify pgrst, 'reload schema';
