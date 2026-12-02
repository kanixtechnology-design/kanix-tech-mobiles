create extension if not exists btree_gist;
create table if not exists public.appointments (
 id bigint generated always as identity primary key,
 name text not null, phone text not null, email text not null,
 model text not null, service text not null, appointment_date date not null,
 appointment_time text not null, address text not null, details text default '',
 status text not null default 'requested' check(status in ('requested','confirmed','completed','cancelled')),
 created_at timestamptz not null default now()
);
alter table public.appointments enable row level security;
create extension if not exists btree_gist;
alter table public.appointments add constraint appointments_unique_slot
 exclude using gist (appointment_date with =, appointment_time with =)
 where (status in ('requested','confirmed'));
