# Plank Reloaded: Liquid Glass

Tema dock **liquid glass** (kaca bening ala Apple) untuk [Plank Reloaded](https://github.com/zquestz/plank-reloaded), dibuat untuk Linux Mint Cinnamon (X11).
*An Apple-style **liquid glass** theme for [Plank Reloaded](https://github.com/zquestz/plank-reloaded), made for Linux Mint Cinnamon (X11).*

![Liquid Glass di desktop Linux Mint Cinnamon](screenshots/liquid-glass-desktop.png)

![Close-up dock Liquid Glass](screenshots/liquid-glass-dock.png)

- [Bahasa Indonesia](#bahasa-indonesia)
- [English](#english)

---

## Bahasa Indonesia

### Ini apa?

Repo ini adalah **fork dari [Plank Reloaded](https://github.com/zquestz/plank-reloaded) resmi** (versi 0.11.178) dengan satu tambahan: efek kaca bening untuk dock. Semua fitur Plank Reloaded tetap sama. Dokumentasi aslinya ada di [README-PLANK-RELOADED.md](README-PLANK-RELOADED.md).

Yang ditambahkan:

- Dua tema baru, **Liquid-Glass** (terang) dan **Liquid-Glass-Dark** (gelap).
- Renderer kaca baru di dalam Plank, aktif hanya jika tema memakai `GlassEffect=true`. Tema bawaan tidak berubah sama sekali.

### Tampilannya

- Kaca benar-benar transparan: wallpaper atau jendela di belakang dock tembus apa adanya.
- Hanya ada selaput putih tipis dan rim lembut di tepi, tanpa cahaya berlebihan.
- Tidak ada kotak highlight di belakang app yang sedang fokus (titik app berjalan tetap ada).
- Sudut sama seperti tema Matte.
- Ringan: gambar kaca dibuat sekali lalu disimpan, tanpa blur dan tanpa proses tambahan saat dock berjalan.

Cocok dipadukan dengan **floating dock** bawaan Plank Reloaded (atur *GapSize* di preferensi), seperti pada screenshot di atas.

### Pasang

Unduh file `.deb` dari halaman **Releases**, lalu:

```bash
sudo apt install ./plank-reloaded_0.11.178-1+liquidglass5_amd64.deb
killall plank; plank &
plank --preferences        # Appearance → Theme → Liquid-Glass atau Liquid-Glass-Dark
```

Atau pilih tema lewat terminal:

```bash
dconf write /net/launchpad/plank/docks/dock1/theme "'Liquid-Glass'"
```

Dibangun untuk Linux Mint 22 / Ubuntu 24.04. Butuh compositing, yang sudah menyala di Cinnamon. Kalau sebelumnya memasang Plank Reloaded lain, paket ini akan menggantinya.

### Build dari source

```bash
sudo apt install meson ninja-build valac libgtk-3-dev libgee-0.8-dev libbamf3-dev \
     libwnck-3-dev libgnome-menu-3-dev libcanberra-dev libdbusmenu-gtk3-dev \
     libx11-dev libxi-dev libxfixes-dev libgdk-pixbuf-2.0-dev gettext \
     desktop-file-utils appstream libglib2.0-dev-bin libcairo2-dev dpkg-dev

./packaging/build-liquid-glass-deb.sh liquidglass5    # menghasilkan file .deb di folder repo
```

Tanpa membuat `.deb`:

```bash
meson setup build --prefix=/usr
meson compile -C build
sudo meson install -C build
```

### Bagaimana tema ini ditambahkan

Sumbernya adalah repo resmi Plank Reloaded, lalu hanya ditambah tiga hal:

1. **Renderer kaca** di `lib/Drawing/Theme.vala`: dua properti baru (`GlassEffect`, `GlassShine`) dan fungsi `draw_glass_background()`. Fungsi ini menggambar dengan Cairo satu selaput putih tipis, satu garis luar yang sangat tipis, dan rim dua lapis yang paling kuat di sisi atas dan bawah. Hasilnya di-cache oleh `DockRenderer`, jadi tidak ada biaya saat dock berjalan.
2. **Dua file tema** di `data/themes/Liquid-Glass/` dan `data/themes/Liquid-Glass-Dark/`. Geometrinya (kelengkungan, padding) disalin dari Matte, jadi bentuk dock sama seperti tema lain.
3. **Pendaftaran tema** di `data/meson.build`, supaya ikut terpasang.

Nilai-nilai kacanya diukur dari desain acuan: selaput putih rata sekitar 15% dan rim 2 piksel yang lembut. Selain itu ada `packaging/build-liquid-glass-deb.sh` untuk membuat paket `.deb`.

| File | Perubahan |
|---|---|
| `lib/Drawing/Theme.vala` | properti `GlassEffect`, `GlassShine`, fungsi `draw_glass_background()` |
| `data/themes/Liquid-Glass/dock.theme` | tema terang |
| `data/themes/Liquid-Glass-Dark/dock.theme` | tema gelap |
| `data/meson.build` | mendaftarkan dua tema baru |
| `packaging/build-liquid-glass-deb.sh` | script pembuat `.deb` |

### Mengatur tampilan

Edit `/usr/share/plank/themes/Liquid-Glass/dock.theme`, atau salin folder tema ke `~/.local/share/plank/themes/<NamaBaru>/` supaya tidak tertimpa saat update. Setelah itu pilih ulang tema di preferensi.

| Kunci | Fungsi | Bawaan (terang) |
|---|---|---|
| `FillStartColor` / `FillEndColor` | Selaput putih (atas / bawah). Angka terakhir (alpha) menentukan seberapa keruh | `255;;255;;255;;38` / `…;;41` |
| `OuterStrokeColor` | Garis luar sangat tipis agar kaca tetap terlihat di wallpaper terang | `20;;20;;40;;40` |
| `InnerStrokeColor` | Warna rim di tepi kaca | `255;;255;;255;;255` |
| `GlassShine` | Kilau halus di sisi atas, 0 sampai 1 (0 = mati) | `0` |
| `TopRoundness` / `BottomRoundness` | Kelengkungan sudut | `15` |
| `ActiveItemColor` | Highlight app fokus. Alpha `0` = tidak ada | `0;;0;;0;;0` |
| `IndicatorSize` | Ukuran titik app berjalan. `0` menghilangkannya | `5` |

Format warna: `R;;G;;B;;A`, masing-masing 0 sampai 255.

### Batasan

- **Tidak ada blur atau distorsi lensa** pada isi di belakang dock. Aplikasi X11 biasa tidak bisa membaca apa yang ada di belakang jendelanya sendiri, dan Cinnamon tidak menyediakan blur di compositor.
- Diuji di X11 (Cinnamon). Belum diuji di Wayland, yang memang belum didukung Plank Reloaded.
- Mint 21 kemungkinan tidak cocok karena versi library yang lebih tua.

### Kredit dan lisensi

Seluruh kode dasar adalah milik penulis [Plank](https://launchpad.net/plank) dan [Plank Reloaded](https://github.com/zquestz/plank-reloaded) (lihat `AUTHORS`). Fork ini mengikuti lisensi yang sama, **GPL-3.0-or-later** (lihat `COPYING`).

---

## English

### What is this?

A **fork of the official [Plank Reloaded](https://github.com/zquestz/plank-reloaded)** (version 0.11.178) with one addition: a clear glass effect for the dock. Everything else in Plank Reloaded is unchanged; its original documentation is in [README-PLANK-RELOADED.md](README-PLANK-RELOADED.md).

Added:

- Two new themes: **Liquid-Glass** (light) and **Liquid-Glass-Dark**.
- A new glass renderer inside Plank, active only when a theme sets `GlassEffect=true`. The built-in themes are untouched.

### Look

- Truly see-through: the wallpaper or any window behind the dock shows through unchanged.
- Just a thin white veil and a soft rim on the edge, no excess light.
- No highlight box behind the focused app (the running-app dot stays).
- Corner shape identical to the Matte theme.
- Cheap: the glass is drawn once and cached; no blur, nothing extra running while the dock is up.

It pairs well with Plank Reloaded's built-in **floating dock** (set *GapSize* in the preferences), as in the screenshot above.

### Install

Download the `.deb` from the **Releases** page, then:

```bash
sudo apt install ./plank-reloaded_0.11.178-1+liquidglass5_amd64.deb
killall plank; plank &
plank --preferences        # Appearance → Theme → Liquid-Glass or Liquid-Glass-Dark
```

Built for Linux Mint 22 / Ubuntu 24.04. A compositor is required (Cinnamon has one). The package replaces any other Plank Reloaded install.

### Build from source

See the dependency list and commands in the Indonesian section above; the short version is `./packaging/build-liquid-glass-deb.sh liquidglass5`, or `meson setup build --prefix=/usr && meson compile -C build && sudo meson install -C build`.

### How the theme was added

Starting from the official Plank Reloaded source, three things were added:

1. **A glass renderer** in `lib/Drawing/Theme.vala`: two new properties (`GlassEffect`, `GlassShine`) and `draw_glass_background()`, which draws with Cairo an even thin white veil, a very faint outer hairline and a two-layer rim (strongest on top and bottom). `DockRenderer` caches the result, so it costs nothing at runtime.
2. **Two theme files**, `data/themes/Liquid-Glass/` and `data/themes/Liquid-Glass-Dark/`, with geometry copied from Matte so the dock shape matches the other themes.
3. **Theme registration** in `data/meson.build` so they get installed.

The glass values were measured from the reference design: an even ~15% white veil and a soft 2px rim. A `packaging/build-liquid-glass-deb.sh` script builds the `.deb`.

### Tuning

Same keys as the table in the Indonesian section. Edit `/usr/share/plank/themes/Liquid-Glass/dock.theme`, or copy the folder to `~/.local/share/plank/themes/<YourName>/` so updates do not overwrite it.

### Limitations

- **No backdrop blur or lens distortion** of what is behind the dock. A normal X11 client cannot read what is behind its own window, and Cinnamon has no compositor blur.
- Tested on X11 (Cinnamon) only. Wayland is not supported by Plank Reloaded.
- Mint 21 is likely incompatible because of older libraries.

### Credits and license

All base code belongs to the authors of [Plank](https://launchpad.net/plank) and [Plank Reloaded](https://github.com/zquestz/plank-reloaded) (see `AUTHORS`). This fork keeps the same license, **GPL-3.0-or-later** (see `COPYING`).
