# Ruang Iman — Flutter Starter

Starter implementasi UI Ruang Iman untuk Android.

## Isi paket
- Design system Merah Karitas, Ivory, Emas Lembut
- Tema light dan dark
- Splash screen
- Onboarding tiga halaman (status selesai disimpan dengan SharedPreferences)
- Beranda awal dengan hero bacaan, shortcut, renungan, dan doa
- Bottom navigation lima menu dengan placeholder untuk modul lanjutan

## Menjalankan

Pastikan Flutter SDK sudah terpasang, lalu jalankan dari folder proyek:

```bash
flutter pub get
flutter run
```

## Build APK
Workflow GitHub Actions tersedia di `.github/workflows/build-apk.yml`. Setelah push ke `main`, buka tab Actions dan unduh artifact `ruang-iman-android-apk` ketika workflow berhasil.

## Catatan konten
Konten bacaan yang tampil di beranda saat ini adalah contoh UI untuk prototipe, bukan feed liturgi resmi. Sebelum publikasi, teks Kitab Suci, kalender liturgi, dan konten doa perlu dihubungkan ke sumber yang sah dan diverifikasi.

APK hasil workflow adalah build untuk pengujian. Untuk distribusi Google Play, siapkan signing key release dan simpan kredensialnya sebagai GitHub Actions secrets; jangan commit keystore atau password ke repository.
