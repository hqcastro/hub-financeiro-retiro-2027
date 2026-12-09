-- GUIA OPCIONAL DE SEGURANÇA AVANÇADA (SUPABASE AUTH + RLS)
-- Use este script APENAS se desejar exigir login individual (e-mail/senha)
-- no Supabase Auth para a Tesouraria e Coordenação, em vez de acesso anônimo.
--
-- 1) No painel do Supabase: Authentication -> Users -> Add user
-- 2) Depois, substitua a política aberta de `retiro_financeiro_extras` por:

drop policy if exists "Acesso total retiro_financeiro_extras" on public.retiro_financeiro_extras;
create policy "Acesso autenticado retiro_financeiro_extras"
  on public.retiro_financeiro_extras
  for all
  to authenticated
  using (true)
  with check (true);
