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

- **Lokal (berurutan di VM)**: total 34 menit 5 detik (8 segmen 33 menit 38 detik + gabung dan ffprobe 27 detik), hasil `h264` `1920x1080` `30 fps` durasi `63,97 detik` ukuran `1.467.764.793 byte`.
- **GitHub Actions (paralel 8 segmen)**: run total 2 menit 53 detik (8 job segment paralel 55-75 detik, job merge 1 menit 12 detik), unduh artifact `final-video` `1.468.207.161 byte` memakan 14 menit 8 detik, hasil `h264` `1920x1080` `30 fps` durasi `63,97 detik` ukuran `1.467.764.680 byte`.

**Kesimpulan**: Render paralel GitHub jauh lebih cepat, tetapi unduhan artifact 1,4 GB memakan sebagian besar waktu ujung ke ujung.
