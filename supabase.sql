-- Anesthesie Studie: tabel voor voortgang (één rij per gebruiker)
-- Plak dit in Supabase → SQL Editor → New query → Run

create table if not exists public.amw_progress (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.amw_progress enable row level security;

-- Iedere gebruiker ziet en wijzigt alleen zijn/haar eigen voortgang
create policy "eigen voortgang lezen"     on public.amw_progress for select using (auth.uid() = user_id);
create policy "eigen voortgang aanmaken"  on public.amw_progress for insert with check (auth.uid() = user_id);
create policy "eigen voortgang bijwerken" on public.amw_progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
