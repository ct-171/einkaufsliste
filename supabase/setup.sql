-- Einkaufsliste – einmalig im Supabase SQL Editor ausführen
-- Vorher die beiden E-Mail-Adressen unten eintragen (nur hier, nicht im App-Code!)

-- 1) Wer darf rein?
create table if not exists public.members (
  email text primary key
);
alter table public.members enable row level security;
-- keine Policy: die Mitgliederliste ist über die App nicht lesbar

insert into public.members (email) values
  ('DEINE-EMAIL@beispiel.de'),
  ('IHRE-EMAIL@beispiel.de')
on conflict do nothing;

create or replace function public.is_member()
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1 from public.members
    where lower(email) = lower(auth.jwt() ->> 'email')
  );
$$;
revoke all on function public.is_member() from public;
grant execute on function public.is_member() to authenticated;

-- 2) Die gemeinsamen Daten: Artikel, Rezepte, Liste, Check
create table if not exists public.docs (
  id         text primary key,
  kind       text not null check (kind in ('item', 'recipe', 'list', 'check')),
  data       jsonb not null default '{}'::jsonb,
  deleted    boolean not null default false,
  updated_at timestamptz not null default now()
);
alter table public.docs enable row level security;

drop policy if exists "Nur Familie" on public.docs;
create policy "Nur Familie" on public.docs
  for all to authenticated
  using (public.is_member())
  with check (public.is_member());

revoke all on public.docs from anon;
grant select, insert, update, delete on public.docs to authenticated;

-- Zeitstempel bei jeder Änderung automatisch setzen
create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;
drop trigger if exists docs_touch on public.docs;
create trigger docs_touch before insert or update on public.docs
  for each row execute function public.touch_updated_at();

-- 3) Live-Updates einschalten
alter publication supabase_realtime add table public.docs;
