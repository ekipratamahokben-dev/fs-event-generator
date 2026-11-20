-- FS EVENT GENERATOR — jalankan di Supabase > SQL Editor
create table profiles(id uuid primary key references auth.users on delete cascade,name text not null,position text default 'Local Marketing',role text default 'user',created_at timestamptz default now());
create table stores(id serial primary key,name text unique not null);
create table events(id uuid primary key default gen_random_uuid(),user_id uuid not null references profiles(id) on delete cascade,name text not null,store text,organizer text,venue text,event_date date,end_date date,compliment_qty int default 0,target_sales numeric default 0,actual_sales numeric,created_at timestamptz default now());
create table proposals(id uuid primary key default gen_random_uuid(),event_id uuid unique not null references events(id) on delete cascade,user_id uuid not null references profiles(id),data jsonb not null default '{}',updated_at timestamptz default now());
create table memos(id uuid primary key default gen_random_uuid(),event_id uuid unique not null references events(id) on delete cascade,user_id uuid not null references profiles(id),data jsonb not null default '{}',updated_at timestamptz default now());

create function is_admin() returns boolean language sql security definer stable as $$select exists(select 1 from profiles where id=auth.uid() and role='admin')$$;
create function handle_new_user() returns trigger language plpgsql security definer as $$
begin insert into profiles(id,name,position) values(new.id,coalesce(new.raw_user_meta_data->>'name',split_part(new.email,'@',1)),coalesce(new.raw_user_meta_data->>'position','Local Marketing'));return new;end$$;
create trigger on_auth_user_created after insert on auth.users for each row execute function handle_new_user();

alter table profiles enable row level security;alter table stores enable row level security;alter table events enable row level security;alter table proposals enable row level security;alter table memos enable row level security;
create policy p_sel on profiles for select using(id=auth.uid() or is_admin());
create policy p_upd on profiles for update using(id=auth.uid() or is_admin()) with check(is_admin() or role='user');
create policy s_sel on stores for select using(auth.uid() is not null);
create policy s_all on stores for all using(is_admin()) with check(is_admin());
create policy e_all on events for all using(user_id=auth.uid() or is_admin()) with check(user_id=auth.uid() or is_admin());
create policy pr_all on proposals for all using(user_id=auth.uid() or is_admin()) with check(user_id=auth.uid() or is_admin());
create policy m_all on memos for all using(user_id=auth.uid() or is_admin()) with check(user_id=auth.uid() or is_admin());

insert into stores(name) values('HokBen Mall Boemi Kedaton'),('HokBen Pangeran Antasari Lampung'),('HokBen Lampung City Mall'),('Hokben Kitchen Diponegoro Lampung'),('Hokben Kitchen Prabumulih'),('HokBen Bencoolen Mall Bengkulu'),('HokBen Ramayana Baturaja'),('HokBen Citimall Lahat'),('HokBen Soekarno Hatta Pangkal Pinang'),('HokBen Plaju Palembang'),('HokBen Palembang Icon Mall'),('HokBen Palembang Square'),('Hokben Simpang Bandara Mas');
-- Setelah mendaftar di aplikasi, jadikan akun Anda admin:
-- update profiles set role='admin' where id=(select id from auth.users where email='EMAIL_ANDA');
