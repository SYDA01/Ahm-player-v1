# Ahm Player

Pemutar musik desktop Windows bertema gelap (gaya Spotify) dengan **mode online murni** yang hanya memutar lagu dari link YouTube dan YouTube Music yang Anda masukkan sendiri.

## Fitur Utama
- **Beranda & Playlist Tak Terbatas**: Virtualized grid & list tetap ringan walau ribuan playlist/lagu, lengkap dengan pencarian real-time.
- **Impor Link Fleksibel**: Tempel satu link, banyak link sekaligus (satu per baris), atau link playlist YouTube/YouTube Music.
- **Audio Stream Asli Tanpa Iklan**: Mengambil stream audio langsung memakai `yt-dlp` (+ QuickJS runtime) dan memutarnya lewat `libmpv-2.dll` yang sudah dibundel.
- **Kontrol Lengkap**: Play/Pause, Next, Prev, Seek bar, Volume + Mute, Shuffle, Repeat (Off / All / One), Antrean (Queue), serta lanjut otomatis.
- **Manajemen Penuh**: Rename, hapus, dan urutkan ulang (drag & drop) playlist maupun lagu.
- **Tahan Error**: Cache URL stream sementara dengan refresh otomatis bila kedaluwarsa; lagu yang dihapus/privat ditandai *Tidak Tersedia* dan otomatis dilewati.
- **Simpan State Terakhir**: Menyimpan playlist, lagu, posisi durasi, volume, shuffle, dan repeat saat ditutup.
- **Update yt-dlp & Backup JSON**: Perbarui `yt-dlp` langsung dari Pengaturan serta Export/Import seluruh playlist ke file JSON.

## Struktur Proyek
- `main.py` — Entry point aplikasi
- `core/` — `paths.py`, `db.py` (SQLite), `ytdl.py` (yt-dlp + updater), `player.py` (python-mpv), `thumbs.py`
- `ui/` — CustomTkinter UI (`app.py`, `home_view.py`, `playlist_view.py`, `search_view.py`, `queue_panel.py`, `player_bar.py`, `virtual_list.py`, `modals.py`, `theme.py`)
- `assets/` — Ikon aplikasi, `mpv/libmpv-2.dll`, `js/qjs.exe`
- `build.bat` — Skrip build PyInstaller (`--onefile --noconsole`) ke `dist\Ahm.exe`

## Menjalankan dari Source
```bat
pip install -r requirements.txt
python main.py
```

## Build `Ahm.exe`
```bat
build.bat
```
Output akhir berada di `dist\Ahm.exe`.
