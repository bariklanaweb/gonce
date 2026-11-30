-- GONCE: penyimpanan poster/menu Mitra Food di Supabase Storage.
-- Aman dijalankan berulang kali. Tidak menghapus data toko yang sudah ada.
begin;

alter table public.stores
  add column if not exists food_poster_urls text[] not null default '{}'::text[];

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('gonce-food-posters', 'gonce-food-posters', true, 15728640, array['image/jpeg'])
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Gonce food posters public access" on storage.objects;
create policy "Gonce food posters public access" on storage.objects
  for all to anon, authenticated
  using (bucket_id = 'gonce-food-posters')
  with check (bucket_id = 'gonce-food-posters');

commit;
