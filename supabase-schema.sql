-- SyncWealth Pro — Supabase Schema
-- Jalankan SQL ini di Supabase SQL Editor saat siap online

create table if not exists public.wallets (
  id uuid primary key default gen_random_uuid(),
  akun text not null,              -- 'Akun 1' atau 'Akun 2'
  name text not null,              -- 'BCA', 'GoPay', 'DANA', dll
  category text default 'ewallet', -- 'bank' | 'ewallet' | 'cash'
  balance numeric not null default 0,
  updated_at timestamptz default now(),
  unique (akun, name)
);

create table if not exists public.transactions (
  id bigint primary key,
  ts bigint not null,
  akun text not null,
  wallet text not null,
  tipe text not null,              -- 'masuk' | 'keluar' | 'transfer'
  nominal numeric not null,
  ket text not null,
  sumber text not null,
  created_at timestamptz default now()
);

create table if not exists public.app_settings (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz default now()
);

alter table public.wallets enable row level security;
alter table public.transactions enable row level security;
alter table public.app_settings enable row level security;

-- Policy terbuka untuk demo/personal (ubah dengan auth.uid() jika pakai Supabase Auth)
create policy "Allow all wallets" on public.wallets for all using (true) with check (true);
create policy "Allow all transactions" on public.transactions for all using (true) with check (true);
create policy "Allow all settings" on public.app_settings for all using (true) with check (true);
