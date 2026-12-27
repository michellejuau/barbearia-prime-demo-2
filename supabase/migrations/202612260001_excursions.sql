-- MAX TURISMO: excursões dinâmicas e políticas seguras
create table if not exists public.max_turismo_excursions (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 destination text not null check (destination in ('Rio de Janeiro','Guarapari','Bahia')),
 state text not null default '',
 status text not null default 'published' check(status in ('published','draft','cancelled')),
 description text not null default '',
 image_url text not null default '',
 departure_date date,
 return_date date,
 departure_time text default '',
 return_time text default '',
 boarding_points text not null default '',
 price numeric(10,2) not null default 0 check(price >= 0),
 deposit numeric(10,2) not null default 0 check(deposit >= 0),
 capacity integer not null default 46 check(capacity >= 0),
 available_seats integer not null default 46 check(available_seats >= 0 and available_seats <= capacity),
 lodging_details text not null default '',
 included_items text not null default '',
 updated_at timestamptz not null default now(),
 created_at timestamptz not null default now()
);
alter table public.max_turismo_excursions enable row level security;
drop policy if exists "Public can view published trips" on public.max_turismo_excursions;
create policy "Public can view published trips" on public.max_turismo_excursions for select using (status = 'published');
drop policy if exists "Admin manages MAX trips" on public.max_turismo_excursions;
create policy "Admin manages MAX trips" on public.max_turismo_excursions for all to authenticated
using ((auth.jwt()->>'email') = 'michellewanessa35@gmail.com')
with check ((auth.jwt()->>'email') = 'michellewanessa35@gmail.com');
