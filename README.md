# Render Video Paralel

Proyek uji coba render video paralel menggunakan GitHub Actions matrix untuk membandingkan waktu render berurutan di mesin lokal dengan render paralel per segmen di runner GitHub Actions.

## Beban Uji

- **Sumber**: FFmpeg `lavfi` `testsrc2` resolusi `1920x1080`, `30 fps`, total timeline `64 detik`
- **Segmentasi**: `8` segmen berdurasi masing-masing `8 detik` (indeks `0`–`7`, offset `index * 8` detik)
- **Filter**: rotasi `hue` per waktu, `noise` temporal, dan `unsharp` (tanpa teks/font)
- **Encoder**: `libx264`, `preset medium`, `crf 18`, `pix_fmt yuv420p`, `threads 4`, `30 fps`, tanpa audio

## Cara Jalan Lokal

Pastikan `ffmpeg` dan `ffprobe` terpasang, lalu jalankan dari direktori proyek:

```bash
./render-local.sh
```

Hasil segmen disimpan di `out/segments/` dan video akhir di `out/final-local.mp4`.

## Cara Jalan GitHub Actions

1. Buka tab **Actions** pada repositori.
2. Pilih workflow **Render Video Parallel**.
3. Klik **Run workflow** untuk menjalankan secara manual (`workflow_dispatch`).
4. Setelah selesai, unduh artifact `final-video` yang berisi `final.mp4`.

## Hasil Ukur

- **Lokal (berurutan)**: belum diukur
- **GitHub Actions (paralel 8 segmen)**: belum diukur
