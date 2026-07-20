-- Ejecuta esto en Supabase: tu proyecto -> SQL Editor -> New query -> pega y "Run"

create table bets (
  id uuid primary key default gen_random_uuid(),
  fecha date not null,
  canal text not null,
  evento text,
  stake_percent numeric,
  stake_amount numeric not null,
  cuota numeric not null,
  resultado text not null default 'pendiente',
  cashout_amount numeric,
  notas text,
  created_at timestamptz default now()
);

create table movimientos (
  id uuid primary key default gen_random_uuid(),
  fecha date not null,
  tipo text not null,
  importe numeric not null,
  created_at timestamptz default now()
);

alter table bets enable row level security;
alter table movimientos enable row level security;

create policy "allow all bets" on bets for all using (true) with check (true);
create policy "allow all movimientos" on movimientos for all using (true) with check (true);
