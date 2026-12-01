# Plank Reloaded — Liquid Glass

Dua tema bergaya **liquid glass** (kaca bening ala Apple) untuk [Plank Reloaded](https://github.com/zquestz/plank-reloaded), plus renderer kaca baru di dalam Plank.
*Two Apple-style "liquid glass" themes for Plank Reloaded, plus a new glass renderer inside Plank.*

![preview](screenshots/liquid-glass-preview.png)

*Baris 1: contoh acuan (Framer). Baris 2–3: Liquid-Glass dan Liquid-Glass-Dark di atas wallpaper ungu. Baris 4–5: di atas wallpaper terang/gelap lain. Dirender oleh Plank asli di X server virtual.*

- [Bahasa Indonesia](#bahasa-indonesia)
- [English](#english)

---

## Bahasa Indonesia

### Fitur

- **Liquid-Glass** (terang) dan **Liquid-Glass-Dark** (gelap).
- Kaca benar-benar transparan: wallpaper atau jendela di belakang dock tembus apa adanya.
- Tanpa highlight kotak di belakang app yang sedang fokus (indikator titik app berjalan tetap ada).
- Bentuk sudut sama seperti tema Matte (roundness 15), tidak berbentuk kapsul.
- Ringan: gambar kaca dibuat **sekali**, disimpan, lalu dipakai ulang. Tidak ada blur, tidak membaca wallpaper, tidak ada proses tambahan saat dock berjalan.
- Tema bawaan Plank tidak berubah (efek kaca hanya aktif lewat `GlassEffect=true`).

### Pasang (Linux Mint 22 / Ubuntu 24.04, X11)

```bash
sudo apt install ./plank-reloaded_0.11.178-1+liquidglass5_amd64.deb
killall plank; plank &
plank --preferences        # pilih Theme: Liquid-Glass atau Liquid-Glass-Dark
```

Atau lewat terminal:

```bash
dconf write /net/launchpad/plank/docks/dock1/theme "'Liquid-Glass'"
```

Butuh compositing (Cinnamon sudah menyalakannya). Tanpa compositing, sudut bulat dan transparansi tidak tampil (itu perilaku bawaan Plank).

### Build sendiri

```bash
sudo apt install meson ninja-build valac libgtk-3-dev libgee-0.8-dev libbamf3-dev \
     libwnck-3-dev libgnome-menu-3-dev libcanberra-dev libdbusmenu-gtk3-dev \
     libx11-dev libxi-dev libxfixes-dev libgdk-pixbuf-2.0-dev gettext \
     desktop-file-utils appstream libglib2.0-dev-bin libcairo2-dev dpkg-dev

./packaging/build-liquid-glass-deb.sh liquidglass5     # hasil: plank-reloaded_<versi>_amd64.deb di root repo
```

Atau tanpa membuat `.deb`:

```bash
meson setup build --prefix=/usr
meson compile -C build
sudo meson install -C build
```

### Mengatur tampilan

Edit `/usr/share/plank/themes/Liquid-Glass/dock.theme` (atau salin ke `~/.local/share/plank/themes/<NamaBaru>/dock.theme` supaya tidak tertimpa update), lalu pilih ulang tema.

| Kunci | Fungsi | Nilai bawaan (terang) |
|---|---|---|
| `GlassEffect` | Aktifkan renderer kaca | `true` |
| `FillStartColor` / `FillEndColor` | Selaput putih tipis (atas / bawah). **Alpha** = seberapa keruh | `255;;255;;255;;38` / `…;;41` |
| `OuterStrokeColor` | Garis luar sangat tipis, supaya kaca tetap terlihat di wallpaper terang | `20;;20;;40;;40` |
| `InnerStrokeColor` | Warna rim (tepi kaca). Alpha ikut menguatkan atau melemahkan rim | `255;;255;;255;;255` |
| `GlassShine` | Kilau halus di sisi atas, 0 sampai 1 (0 = mati) | `0` |
| `TopRoundness` / `BottomRoundness` | Kelengkungan sudut | `15` |
| `ActiveItemColor` | Highlight app fokus. Alpha `0` = tidak ada | `0;;0;;0;;0` |
| `IndicatorSize` | Ukuran titik app berjalan. `0` menghilangkannya | `5` |

Format warna: `R;;G;;B;;A`, masing-masing 0 sampai 255.

### Cara kerja

Efek diukur dari contoh acuan piksel demi piksel. Kaca asli hampir tidak menambah apa pun selain **selaput putih rata ~15%** (hitam murni menjadi abu 38) dan **rim 2 piksel** yang menangkap cahaya, paling kuat di atas dan bawah. Itu yang digambar `draw_glass_background()` di `lib/Drawing/Theme.vala` dengan Cairo: gradien tipis, garis tepi, dua rim. Karena hasilnya di-cache oleh `DockRenderer`, biayanya nol saat dock berjalan.

### Batasan

- **Tidak ada blur atau distorsi lensa** pada isi di belakang dock. Itu butuh akses ke apa yang ada di belakang jendela dock, sesuatu yang tidak bisa dilakukan aplikasi X11 biasa, dan Cinnamon/Muffin tidak punya blur di compositor. Ide yang bisa dicoba: membaca wallpaper dari `org.cinnamon.desktop.background`, memotong dan mem-blur area di belakang dock, lalu menggambarnya di dalam kaca. Aku mencobanya, hasilnya mirip, tetapi **jendela di belakang dock ikut tertutup wallpaper**, jadi tidak disertakan.
- Diuji pada X11 (Cinnamon). Belum diuji di Wayland.
- Dibangun untuk Ubuntu 24.04 / Mint 22. Mint 21 kemungkinan tidak cocok karena versi library.

### Push ke GitHub

```bash
git commit --amend --reset-author          # opsional: pakai nama/email-mu sendiri
git remote rename origin upstream          # remote asli (zquestz/plank-reloaded)
git remote add origin https://github.com/<username>/plank-reloaded.git
git push -u origin liquid-glass
```

Mengikuti update dari upstream: `git fetch upstream && git rebase upstream/master`.

### Perubahan

| File | Perubahan |
|---|---|
| `lib/Drawing/Theme.vala` | properti `GlassEffect`, `GlassShine`; fungsi `draw_glass_background()` |
| `data/themes/Liquid-Glass/dock.theme` | tema terang |
| `data/themes/Liquid-Glass-Dark/dock.theme` | tema gelap |
| `data/meson.build` | mendaftarkan dua tema baru |
| `packaging/build-liquid-glass-deb.sh` | script pembuat `.deb` |
| `README-LIQUID-GLASS.md`, `screenshots/liquid-glass-preview.png` | dokumentasi |

### Lisensi

GPL-3.0-or-later, mengikuti Plank. Lihat `COPYING`. Seluruh kredit kode Plank tetap milik penulis aslinya (lihat `AUTHORS`).

---

## English

### Features

- **Liquid-Glass** (light) and **Liquid-Glass-Dark** themes.
- Truly see-through glass: the wallpaper or any window behind the dock shows through unchanged.
- No highlight box behind the focused app (the running-app dot indicator stays).
- Corner shape identical to the Matte theme (roundness 15), not a pill.
- Cheap: the glass is drawn **once**, cached, and reused. No blur, no wallpaper reads, nothing extra running while the dock is up.
- Built-in themes are untouched; the effect only activates with `GlassEffect=true`.

### Install (Linux Mint 22 / Ubuntu 24.04, X11)

```bash
sudo apt install ./plank-reloaded_0.11.178-1+liquidglass5_amd64.deb
killall plank; plank &
plank --preferences        # Theme: Liquid-Glass or Liquid-Glass-Dark
```

A compositor is required (Cinnamon has one). Without compositing, rounded corners and transparency are not shown (stock Plank behaviour).

### Build

```bash
./packaging/build-liquid-glass-deb.sh liquidglass5     # see the dependency list in the script header
```

or the plain way: `meson setup build --prefix=/usr && meson compile -C build && sudo meson install -C build`.

### Tuning

See the table in the Indonesian section; the keys are the same. Edit `/usr/share/plank/themes/Liquid-Glass/dock.theme`, or copy the folder to `~/.local/share/plank/themes/<YourName>/` so updates do not overwrite it.

### How it works

The look was measured pixel by pixel from the reference design. Real glass adds almost nothing besides an **even ~15% white veil** (pure black becomes grey 38) and a **2px rim** that catches light, strongest on top and bottom. `draw_glass_background()` in `lib/Drawing/Theme.vala` draws exactly that with Cairo, and `DockRenderer` caches the result.

### Limitations

- **No backdrop blur or lens distortion** of what is behind the dock. A normal X11 client cannot read what is behind its own window, and Muffin has no compositor blur. A wallpaper-based approximation (read `org.cinnamon.desktop.background`, crop and blur the area behind the dock) looks close, but it **covers any window behind the dock with the wallpaper**, so it is not included.
- Tested on X11 (Cinnamon) only, not on Wayland.
- Built for Ubuntu 24.04 / Mint 22; Mint 21 is likely incompatible because of library versions.

### License

GPL-3.0-or-later, same as Plank. See `COPYING` and `AUTHORS`.
