-- Starter schema only. Review, adapt, and test policies before production.
create table if not exists public.suppliers (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  clearing_rate numeric(10,6) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.shipments (
  id uuid primary key default gen_random_uuid(),
  ign text not null unique,
  shipment_date date,
  supplier_id uuid references public.suppliers(id),
  supplier_name_snapshot text,
  invoice_number text,
  shipment_type text,
  value_kwd numeric(14,3) not null default 0,
  value_fc numeric(14,3) not null default 0,
  charge_items jsonb not null default '{}'::jsonb,
  total_charges_kwd numeric(14,3) not null default 0,
  cost_percent numeric(12,6) not null default 0,
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.suppliers enable row level security;
alter table public.shipments enable row level security;

-- Example policies for authenticated users in a shared internal app.
-- These allow authenticated users to view/modify records; tighten access as required.
create policy "authenticated users can access suppliers" on public.suppliers
  for all to authenticated using (true) with check (true);
create policy "authenticated users can access shipments" on public.shipments
  for all to authenticated using (true) with check (true);
