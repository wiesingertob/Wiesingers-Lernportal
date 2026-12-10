-- Lernportal: Datenbank einrichten
-- In Supabase: SQL Editor -> New query -> diesen ganzen Text einfügen -> Run.
-- Das Skript kann gefahrlos mehrmals ausgeführt werden.

-- 1) Spielrunden (eine Zeile pro Spielcode)
create table if not exists public.runden (
  code       text primary key check (char_length(code) between 4 and 8),
  spiel      text not null check (char_length(spiel) between 1 and 40),
  created_at timestamptz not null default now()
);

-- 2) Teams (eine Zeile pro Team und Runde, Fortschritt als JSON)
create table if not exists public.teams (
  runde      text not null references public.runden(code) on delete cascade,
  id         text not null check (char_length(id) between 4 and 20),
  name       text not null check (char_length(name) between 1 and 40),
  daten      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (runde, id)
);

-- 3) Zugriffsregeln: Teams brauchen kein Konto. Sie dürfen lesen, anlegen und ändern, aber nichts löschen.
alter table public.runden enable row level security;
alter table public.teams  enable row level security;

drop policy if exists "runden lesen"   on public.runden;
drop policy if exists "runden anlegen" on public.runden;
drop policy if exists "teams lesen"    on public.teams;
drop policy if exists "teams anlegen"  on public.teams;
drop policy if exists "teams aendern"  on public.teams;

create policy "runden lesen"   on public.runden for select to anon, authenticated using (true);
create policy "runden anlegen" on public.runden for insert to anon, authenticated with check (true);
create policy "teams lesen"    on public.teams  for select to anon, authenticated using (true);
create policy "teams anlegen"  on public.teams  for insert to anon, authenticated with check (true);
create policy "teams aendern"  on public.teams  for update to anon, authenticated using (true) with check (true);

grant select, insert         on public.runden to anon, authenticated;
grant select, insert, update on public.teams  to anon, authenticated;

-- 4) Fortschritt zusammenführen (ändert nur die mitgeschickten Felder)
create or replace function public.team_update(p_runde text, p_id text, p_felder jsonb)
returns void
language sql
security invoker
as $$
  update public.teams
     set daten = daten || p_felder,
         updated_at = now()
   where runde = p_runde and id = p_id;
$$;
grant execute on function public.team_update(text, text, jsonb) to anon, authenticated;

-- 5) Live-Übertragung für die Tafel einschalten
do $$
begin
  if not exists (select 1 from pg_publication_tables
                 where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'teams') then
    alter publication supabase_realtime add table public.teams;
  end if;
end $$;

-- Aufräumen (bei Bedarf einzeln ausführen): löscht Runden älter als 60 Tage samt Teams
-- delete from public.runden where created_at < now() - interval '60 days';
