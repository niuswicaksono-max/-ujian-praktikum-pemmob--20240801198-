# ujian-praktikum-pemmob-20240801198

Aplikasi **Pendaftaran Kegiatan Kampus (Campus Events)** — Ujian Praktikum Pemrograman Mobile.

| | |
|---|---|
| Nama Lengkap | Genius Wicaksono |
| NIM | 20240801198 |
| Kategori NIM | **Genap** (digit terakhir 8) |
| Kelas | _(isi kelas)_ |
| Paket Soal | _(isi paket — lihat catatan di bawah)_ |

## Ketentuan NIM Genap yang diterapkan
- AppBar `[Judul] - [NIM]`, mis. `Kegiatan Kampus - 20240801198`
- Layout daftar kegiatan: **GridView 2 kolom**
- Tema **Biru/Indigo** (Light & Dark, tombol switch di AppBar dan di halaman Profil)
- Bahasa default **Indonesia** (switch ID/EN di halaman Profil)
- NIM dicantumkan pada **judul** data POST (`eventName`/`title` = `<nama kegiatan> - 20240801198`)

## Fitur
1. Splash/Onboarding (identitas NIM) → 2. Daftar Kegiatan (Grid) → 3. Detail + Form Pendaftaran + LBS → 4. Ringkasan Kegiatan Diikuti → 5. Profil & Pengaturan
- REST API: GET `?_limit=5`, POST pendaftaran, DELETE per ID (jsonplaceholder)
- LBS: `geolocator`, fallback koordinat kampus bila izin ditolak
- Database: **Cloud Firestore** (koleksi `events`); muat data tersimpan dulu, jika kosong ambil 5 data API lalu simpan
- i18n: `lib/l10n/app_id.arb` & `app_en.arb` (generated localization)

## Cara menjalankan
```bash
flutter pub add firebase_core cloud_firestore
flutterfire configure   # membuat lib/firebase_options.dart
flutter pub get
flutter gen-l10n      # (otomatis saat run/test/build karena generate: true)
flutter run
flutter test
flutter build apk --release
```
APK: `build/app/outputs/flutter-apk/app-release.apk` → unggah ke GitHub Releases / folder `release/`.

## Testing (5 tahapan)
1. `test/event_registration_test.dart` — unit test `EventRegistration.fromJson`
2. `test/summary_test.dart` — unit test hitung `isRegistered == true` setelah daftar/batal
3. `test/widget_test.dart` — validasi form nama kosong + judul AppBar memuat NIM
4. Output `flutter test` (All tests passed!): _tempel screenshot di sini_
5. Build APK release: _tempel link GitHub Releases di sini_

## Screenshot
_Tempel screenshot 5 halaman (Light/Dark, ID/EN) dan output `flutter test` di sini._
