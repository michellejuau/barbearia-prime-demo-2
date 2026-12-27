-- MAX TURISMO: excursões e acesso administrativo
create table if not exists public.max_turismo_excursions (
 id uuid primary key default gen_random_uuid(), title text not null,
 destination text not null check (destination in ('Rio de Janeiro','Guarapari','Bahia')),
 state text not null, description text, departure_date date, return_date date,
 departure_time text, return_time text, price numeric(10,2) not null default 0,
 deposit numeric(10,2) not null default 0, capacity integer not null default 0 check(capacity>=0),
 available_seats integer not null default 0 check(available_seats>=0 and available_seats<=capacity),
 boarding_points text, lodging_details text, included_items text, image_url text,
 status text not null default 'published' check(status in ('published','draft','cancelled')),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.max_turismo_excursions enable row level security;
grant select on public.max_turismo_excursions to anon, authenticated;
grant insert,update,delete on public.max_turismo_excursions to authenticated;
create policy "Public read published excursions" on public.max_turismo_excursions for select to anon,authenticated using(status='published' or auth.jwt()->>'email'='michellewanessa35@gmail.com');
create policy "Admin insert excursions" on public.max_turismo_excursions for insert to authenticated with check(auth.jwt()->>'email'='michellewanessa35@gmail.com');
create policy "Admin update excursions" on public.max_turismo_excursions for update to authenticated using(auth.jwt()->>'email'='michellewanessa35@gmail.com') with check(auth.jwt()->>'email'='michellewanessa35@gmail.com');
create policy "Admin delete excursions" on public.max_turismo_excursions for delete to authenticated using(auth.jwt()->>'email'='michellewanessa35@gmail.com');