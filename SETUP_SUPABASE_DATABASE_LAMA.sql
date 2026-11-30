-- GONCE GONFOOD: MIGRASI RINGKAS UNTUK DATABASE SUPABASE YANG SUDAH ADA
-- Jalankan SATU KALI melalui Supabase > SQL Editor > New query.
-- Jangan jalankan melalui Logs / Log Explorer.
-- Skrip ini tidak menghapus toko, produk, atau pesanan lama.

begin;

-- 1. Kolom toko: jenis mitra, banner, poster, dan koordinat toko.
alter table public.stores
  add column if not exists store_type text not null default 'mitra',
  add column if not exists food_banner_url text,
  add column if not exists food_poster_urls text[] not null default '{}'::text[],
  add column if not exists latitude double precision,
  add column if not exists longitude double precision;

create index if not exists idx_stores_type_active
  on public.stores (store_type, is_active);

-- 2. Kolom pesanan dari poster Food, GPS pelanggan, dan ongkir.
alter table public.orders
  add column if not exists delivery_fee numeric(14,2) not null default 0,
  add column if not exists order_note text,
  add column if not exists customer_latitude double precision,
  add column if not exists customer_longitude double precision,
  add column if not exists delivery_distance_km numeric(10,2),
  add column if not exists order_source text not null default 'catalog';

-- 3. Bucket publik untuk gambar poster Food.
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

-- 4. Simpan pesanan poster Food. Nama, alamat, catatan, GPS, ongkir, dan jarak wajib valid.
create or replace function public.create_food_poster_order(
  p_store_id uuid,
  p_customer_name text,
  p_customer_address text,
  p_customer_latitude double precision,
  p_customer_longitude double precision,
  p_order_note text,
  p_delivery_fee numeric,
  p_delivery_distance_km numeric
)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $function$
declare
  v_order_id uuid;
  v_fee numeric(14,2) := greatest(0, coalesce(p_delivery_fee, 0));
  v_distance numeric(10,2) := greatest(0, coalesce(p_delivery_distance_km, 0));
begin
  if p_store_id is null then raise exception 'Mitra Food wajib dipilih'; end if;
  if nullif(trim(coalesce(p_customer_name, '')), '') is null then raise exception 'Nama pemesan wajib diisi'; end if;
  if nullif(trim(coalesce(p_customer_address, '')), '') is null then raise exception 'Alamat pengantaran wajib diisi'; end if;
  if nullif(trim(coalesce(p_order_note, '')), '') is null then raise exception 'Catatan pesanan wajib diisi'; end if;
  if p_customer_latitude is null or p_customer_longitude is null
     or p_customer_latitude not between -90 and 90
     or p_customer_longitude not between -180 and 180 then
    raise exception 'Lokasi GPS pengantaran wajib valid';
  end if;
  if p_delivery_fee is null or p_delivery_fee < 0
     or p_delivery_distance_km is null or p_delivery_distance_km < 0 then
    raise exception 'Tarif atau jarak pengantaran tidak valid';
  end if;
  if not exists (
    select 1 from public.stores
    where id = p_store_id and is_active = true and store_type = 'food'
  ) then
    raise exception 'Mitra Food tidak ditemukan atau tidak aktif';
  end if;

  insert into public.orders
    (store_id, customer_name, customer_address, total, delivery_fee, status,
     order_note, customer_latitude, customer_longitude, delivery_distance_km, order_source)
  values
    (p_store_id, trim(p_customer_name), trim(p_customer_address), v_fee, v_fee,
     'menunggu_konfirmasi', trim(p_order_note), p_customer_latitude,
     p_customer_longitude, v_distance, 'food_poster')
  returning id into v_order_id;

  return jsonb_build_object(
    'success', true,
    'order_id', v_order_id,
    'delivery_fee', v_fee,
    'delivery_distance_km', v_distance,
    'status', 'menunggu_konfirmasi'
  );
end;
$function$;

revoke all on function public.create_food_poster_order(
  uuid, text, text, double precision, double precision, text, numeric, numeric
) from public;
grant execute on function public.create_food_poster_order(
  uuid, text, text, double precision, double precision, text, numeric, numeric
) to anon, authenticated;

commit;
