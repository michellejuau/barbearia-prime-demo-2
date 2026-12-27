-- MAX TURISMO: excursões dinâmicas + segurança RLS
create table if not exists public.excursions (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 destination text not null check (destination in ('Rio de Janeiro','Guarapari','Bahia')),
 description text not null default '',
 image_url text not null default '',
 departure_date date,
 return_date date,
 departure_time text default '',
 return_time text default '',
 boarding_points text not null default '',
 price numeric(10,2) not null default 0 check(price >= 0),
 deposit numeric(10,2) not null default 0 check(deposit >= 0),
 total_seats integer not null default 46 check(total_seats > 0),
 booked_seats integer not null default 0 check(booked_seats >= 0 and booked_seats <= total_seats),
 lodging text not null default '',
 included_items text not null default '',
 details text not null default '',
 whatsapp text not null default '3198987897',
 active boolean not null default true,
 created_at timestamptz not null default now()
);
alter table public.excursions enable row level security;
drop policy if exists "Excursions visible publicly" on public.excursions;
create policy "Excursions visible publicly" on public.excursions for select using (active = true);
drop policy if exists "Admin manage excursions" on public.excursions;
create policy "Admin manage excursions" on public.excursions for all to authenticated
using ((auth.jwt()->>'email') = 'michellewanessa35@gmail.com')
with check ((auth.jwt()->>'email') = 'michellewanessa35@gmail.com');
