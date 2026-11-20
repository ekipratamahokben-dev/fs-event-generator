-- Update v2: libur nasional dikelola admin. Jalankan sekali di Supabase > SQL Editor.
create table if not exists holidays(date date primary key,name text);
alter table holidays enable row level security;
create policy h_sel on holidays for select using(auth.uid() is not null);
create policy h_all on holidays for all using(is_admin()) with check(is_admin());
insert into holidays(date) values('2026-01-01'),('2026-01-16'),('2026-03-19'),('2026-03-20'),('2026-03-21'),('2026-03-22'),('2026-04-03'),('2026-04-05'),('2026-05-01'),('2026-05-14'),('2026-05-27'),('2026-05-31'),('2026-06-01'),('2026-06-16'),('2026-08-17'),('2026-12-25') on conflict do nothing;
