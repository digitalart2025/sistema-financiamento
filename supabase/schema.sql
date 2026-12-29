-- Sistema de Financiamento
-- Rode este script no Supabase: SQL Editor, New query, cole tudo e clique Run.

create extension if not exists pgcrypto;

create table if not exists public.vehicles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  brand text not null default '',
  model text not null default '',
  version text not null default '',
  year_make int,
  year_model int,
  plate text not null default '',
  color text not null default '',
  mileage int,
  fuel text not null default '',
  gearbox text not null default '',
  price numeric not null default 0,
  notes text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.simulations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  vehicle_id uuid references public.vehicles(id) on delete set null,
  client_name text not null default '',
  asset_value numeric not null default 0,
  down_payment numeric not null default 0,
  rate_monthly numeric not null default 0,
  months int not null default 12,
  system text not null default 'PRICE' check (system in ('PRICE','SAC')),
  first_due date,
  extra_monthly numeric not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.installment_payments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  simulation_id uuid not null references public.simulations(id) on delete cascade,
  month_number int not null,
  paid_at timestamptz not null default now(),
  unique (simulation_id, month_number)
);

alter table public.vehicles enable row level security;
alter table public.simulations enable row level security;
alter table public.installment_payments enable row level security;

drop policy if exists "vehicles owner" on public.vehicles;
create policy "vehicles owner" on public.vehicles
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

drop policy if exists "simulations owner" on public.simulations;
create policy "simulations owner" on public.simulations
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

drop policy if exists "payments owner" on public.installment_payments;
create policy "payments owner" on public.installment_payments
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
