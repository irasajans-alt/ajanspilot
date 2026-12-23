-- AjansPilot · Supabase kurulumu
-- Supabase panelinde: SQL Editor → New query → bu dosyanın tamamını yapıştır → Run.
-- Her kullanıcı yalnızca kendi çalışma alanını okuyup yazabilir (Row Level Security).

create table if not exists public.workspaces (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.workspaces enable row level security;

drop policy if exists "Kendi calisma alanini okur" on public.workspaces;
drop policy if exists "Kendi calisma alanini olusturur" on public.workspaces;
drop policy if exists "Kendi calisma alanini gunceller" on public.workspaces;

create policy "Kendi calisma alanini okur" on public.workspaces
  for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Kendi calisma alanini olusturur" on public.workspaces
  for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Kendi calisma alanini gunceller" on public.workspaces
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);


-- Tabloya yalnızca giriş yapmış kullanıcılar erişebilir (yukarıdaki kurallarla sınırlı).
revoke all on public.workspaces from anon;
grant select, insert, update on public.workspaces to authenticated;
