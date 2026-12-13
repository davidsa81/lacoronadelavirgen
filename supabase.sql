-- La Corona de la Virgen · estadísticas en Supabase
-- Ejecuta este archivo entero en Supabase → SQL Editor → New query → Run.
-- Los jugadores solo pueden ESCRIBIR (a través de dos funciones); nadie puede leer salvo los usuarios de la tabla admins.

create table if not exists public.jugadores (
  id uuid primary key,
  datos jsonb not null,
  creado timestamptz not null default now(),
  actualizado timestamptz not null default now()
);

create table if not exists public.finales (
  id uuid primary key,
  nombre text not null,
  correo text not null,
  fecha timestamptz not null default now(),
  datos jsonb
);

create table if not exists public.admins (
  user_id uuid primary key references auth.users (id) on delete cascade
);

alter table public.jugadores enable row level security;
alter table public.finales enable row level security;
alter table public.admins enable row level security;

-- sin políticas de escritura: nadie escribe directamente en las tablas
drop policy if exists "admin lee jugadores" on public.jugadores;
create policy "admin lee jugadores" on public.jugadores for select to authenticated
  using (exists (select 1 from public.admins a where a.user_id = auth.uid()));

drop policy if exists "admin lee finales" on public.finales;
create policy "admin lee finales" on public.finales for select to authenticated
  using (exists (select 1 from public.admins a where a.user_id = auth.uid()));

drop policy if exists "admin se ve" on public.admins;
create policy "admin se ve" on public.admins for select to authenticated
  using (user_id = auth.uid());

-- el juego guarda (o actualiza) las estadísticas anónimas de una partida
create or replace function public.guardar_partida (p_id uuid, p_datos jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  if octet_length(p_datos::text) > 20000 then raise exception 'datos demasiado grandes'; end if;
  insert into jugadores (id, datos) values (p_id, p_datos)
  on conflict (id) do update set datos = excluded.datos, actualizado = now();
end $$;

-- el juego firma el libro de honor: solo una vez por partida, y no se puede modificar
create or replace function public.firmar_final (p_id uuid, p_nombre text, p_correo text, p_datos jsonb)
returns boolean language plpgsql security definer set search_path = public as $$
begin
  if octet_length(coalesce(p_datos::text, '')) > 20000 then raise exception 'datos demasiado grandes'; end if;
  if char_length(trim(p_nombre)) < 2 or p_correo !~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$' then raise exception 'datos no válidos'; end if;
  insert into finales (id, nombre, correo, datos)
  values (p_id, left(trim(p_nombre), 60), left(trim(p_correo), 100), p_datos)
  on conflict (id) do nothing;
  return found;
end $$;

revoke all on function public.guardar_partida (uuid, jsonb) from public;
revoke all on function public.firmar_final (uuid, text, text, jsonb) from public;
grant execute on function public.guardar_partida (uuid, jsonb) to anon, authenticated;
grant execute on function public.firmar_final (uuid, text, text, jsonb) to anon, authenticated;

-- ÚLTIMO PASO (después de crear tu usuario en Authentication → Users → Add user):
-- cambia TU_CORREO por el correo de ese usuario y ejecuta solo esta línea.
-- insert into public.admins (user_id) select id from auth.users where email = 'TU_CORREO';
