GONCE — PAKET HALAMAN TERPISAH GONFOOD & MITRA FOOD v4 (3 FILE)
===============================================================

PERBAIKAN DI VERSI v4
1. Halaman Khusus Gonfood (#foodHubView):
   - Saat ikon Gonfood diklik, beranda utama disembunyikan penuh dan pengguna berpindah ke halaman khusus Semua Mitra Food.
   - Dilengkapi tombol kembali ke Beranda GONCE, banner Mitra Food 2:1, kolom pencarian Mitra Food, serta grid kartu toko Mitra Food yang rapi.
2. Halaman Khusus Toko Mitra Food (#foodStoreView):
   - Saat salah satu toko Mitra Food diklik, pengguna berpindah ke halaman detail khusus toko tersebut.
   - Menampilkan tombol kembali ke Semua Mitra Food, banner toko, profil toko (logo, nama, alamat), galeri Daftar Menu & Poster secara penuh, serta panel Catatan Pesanan & Hitung Ongkir GPS.
3. Ikon Layanan Pengguna & Admin tetap seragam dan proporsional (1–8).

ISI PAKET ZIP
- index.html
- SETUP_SUPABASE_LENGKAP_FIX.sql
- README.txt


Perbaikan Tampilan v4.1:
- Merapikan tata letak baris navigasi atas (.standalone-topbar) dan tombol kembali pada halaman Gonfood & Detail Toko.
- Merapikan kotak pencarian (.food-hub-search-box) menjadi kartu berbingkai halus dengan ikon kaca pembesar sejajar.
- Menambahkan kartu status kosong (.food-hub-empty-card) yang informatif dengan tombol Reset Pencarian / Buka Panel Admin.

Perbaikan Tampilan v4.2:
- Memastikan halaman Mitra Food tetap menampilkan daftar toko & logo (termasuk fallback toko terdaftar jika belum ada store_type='food', serta menampilkan logo toko atau banner fallback dengan rapi).
- Menambahkan badge status toko dan tampilan fallback logo yang konsisten pada kartu Mitra Food.

Perbaikan Tampilan Android Profesional (v5):
- Mengunci proporsi banner Gonfood agar tidak melebar/membesar berlebihan di layar HP Android (aspect-ratio 2:1 dengan batas tinggi proporsional dan object-fit: cover).
- Mencegah zoom-out atau geser horizontal di Chrome Android dengan pembatasan lebar penuh dan overflow-x: clip.
- Menyeragamkan grid kartu Mitra Food (2 kolom di HP, 4 kolom di layar lebar) dengan logo toko 1:1, tipografi rapi, dan tombol aksi yang konsisten.

Kunci Otomatis Rasio Banner 2:1 di Android (v6):
- Menetapkan rasio banner Gonfood secara otomatis 2:1 (tinggi = 1/2 lebar kontainer) baik melalui CSS maupun sinkronisasi ukuran layar di Android Chrome.
- Memastikan gambar banner mengisi bingkai penuh dengan object-fit: cover tanpa melar atau terpotong tinggi berlebihan.

Perbaikan v7 (Akses Mitra Food & Tombol Hapus Toko di Admin):
- Menambahkan tombol "Hapus Toko" langsung pada kolom Aksi di tabel Kelola Toko pada Panel Admin, lengkap dengan konfirmasi dan pembaruan daftar otomatis.
- Memastikan toko yang dibuat tampil di halaman Mitra Food (memprioritaskan store_type='food', dan menampilkan toko aktif lainnya jika belum ada store_type='food') serta dapat dibuka langsung ke halaman menu/poster toko.

Perbaikan v8 (Sinkronisasi & Tampilan Daftar Toko Mitra Food):
- Memastikan grid #foodStoreGrid selalu tampil jelas di bawah kotak pencarian halaman Mitra Food beserta logo, nama, alamat, dan tombol akses menu toko.
- Menambahkan sinkronisasi otomatis loadData() saat halaman Mitra Food dibuka jika daftar toko masih kosong, serta tombol "Muat Ulang Data" di kartu kosong.

Perbaikan v9 (Sinkronisasi Langsung Simpan Toko & Halaman Mitra Food):
- Memastikan toko yang baru disimpan atau diedit di Panel Admin langsung diperbarui pada state lokal (r.data) sekaligus disinkronkan dengan Supabase.
- Memperbarui fungsi showFood() agar setiap kali halaman Gonfood dibuka, daftar Mitra Food langsung dirender dan disegarkan dari database Supabase secara otomatis.
\n\nPERBAIKAN v10 - MITRA FOOD\n- Sinkronisasi toko kini membaca semua baris lalu menyaring status aktif di aplikasi agar data lama tidak terlewat.\n- Izin SELECT/INSERT/UPDATE/DELETE untuk tabel stores ditegaskan pada SQL.\n- Jika pembacaan Supabase gagal, halaman Mitra Food kini menampilkan pesan kesalahan dan tombol muat ulang.\n

PERBAIKAN v12 - MITRA FOOD
- Form Tambah Toko tidak lagi menampilkan pilihan "Mitra Toko (Katalog Utama".
- Toko baru otomatis disimpan sebagai Mitra Food.
- Toko lama yang sedang diedit mempertahankan jenis sebelumnya.
- Halaman Mitra Food mengambil tabel stores secara langsung, tidak menunggu pemuatan seluruh katalog.
- Jika Supabase tidak merespons, halaman menampilkan pesan kesalahan setelah 15 detik.
- Data lama dengan label jenis Food yang umum dinormalisasi oleh SQL; toko katalog biasa tidak diubah.

Perbaikan v13 (Perapian Mitra Food, Kelola Toko Admin, & Ikon Layanan/Gonfood):
- Memperbaiki alur showFood() dan renderFoodHubPage() agar tidak tertahan pada status memuat dan selalu menampilkan toko beserta logonya.
- Merapikan tampilan Kelola Toko di Panel Admin agar baris toko tampil penuh di layar HP tanpa terpotong ke samping.
- Menjaga tampilan ikon layanan (termasuk ikon Gonfood) tetap utuh (object-fit: contain) serta tersimpan cadangan lokalnya di browser.
