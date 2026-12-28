-- EasyBuying & Selling Supabase setup. Run in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text, created_at timestamptz not null default now()
);
create table if not exists public.listings (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null check(char_length(title) between 3 and 90),
 description text not null check(char_length(description) between 5 and 1200),
 price numeric(12,2) not null check(price>0),
 category text not null, town text not null, phone text not null, image text,
 status text not null default 'active' check(status in ('active','pending','rejected','removed')),
 created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.listings enable row level security;
create policy "profile owner read" on public.profiles for select using(auth.uid()=id);
create policy "profile owner insert" on public.profiles for insert with check(auth.uid()=id);
create policy "profile owner update" on public.profiles for update using(auth.uid()=id) with check(auth.uid()=id);
create policy "active listings public read" on public.listings for select using(status='active' or auth.uid()=user_id);
create policy "signed in create own listing" on public.listings for insert to authenticated with check(auth.uid()=user_id);
create policy "owner update listing" on public.listings for update to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "owner delete listing" on public.listings for delete to authenticated using(auth.uid()=user_id);
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values('listing-images','listing-images',true,5242880,array['image/jpeg','image/png','image/webp']) on conflict(id) do nothing;
create policy "public read listing images" on storage.objects for select using(bucket_id='listing-images');
create policy "owner upload listing images" on storage.objects for insert to authenticated with check(bucket_id='listing-images' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "owner update listing images" on storage.objects for update to authenticated using(bucket_id='listing-images' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "owner delete listing images" on storage.objects for delete to authenticated using(bucket_id='listing-images' and (storage.foldername(name))[1]=auth.uid()::text);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path='' as $$
begin
 insert into public.profiles(id,full_name) values(new.id,new.raw_user_meta_data->>'full_name');
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
