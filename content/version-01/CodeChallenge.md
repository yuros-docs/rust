---
date: 2026-12-29T09:00:00+07:00
title: "Code Challenge"
group: "Rust"
sorts: 11
terms: "programing"
owner: Mutiara Rengganis
description: "Penjelasan function pada Rust beserta contoh kode dan outputnya"
---

## General

**Function** (fungsi) adalah sekumpulan kode yang baru dijalankan ketika dipanggil. Dengan fungsi, program menjadi lebih rapi, kode yang sama tidak perlu ditulis berulang, serta lebih mudah dibaca dan diubah.

Contoh sederhananya di perpustakaan: perhitungan denda cukup ditulis sekali sebagai fungsi, lalu dipakai setiap kali ada buku yang terlambat dikembalikan.

## Attribute

| Atribut | Kegunaan | Contoh |
|---|---|---|
| `fn` | Kata kunci untuk membuat fungsi | `fn sapa()` |
| Nama fungsi | Digunakan untuk memanggil fungsi, lazimnya ditulis dengan *snake_case* | `hitung_denda` |
| `()` | Tempat menuliskan parameter | `(nama: &str)` |
| `{}` | Isi (badan) fungsi | `{ ... }` |
| Parameter | Data yang diterima fungsi, tipenya wajib ditulis | `hari: i32` |
| `->` | Menunjukkan tipe nilai yang dikembalikan | `-> i32` |
| `return` | Mengembalikan nilai secara eksplisit | `return a + b;` |
| Ekspresi terakhir | Nilai yang dikembalikan tanpa `return`, ditulis tanpa titik koma | `a + b` |

## Example

Semua contoh berikut telah dikompilasi dan dijalankan dengan `rustc` 1.75.0.

###  code snipet 1: Membuat dan Memanggil Fungsi

Fungsi dibuat dengan `fn` dan dipanggil dengan menulis namanya diikuti `()`. Satu fungsi dapat dipanggil berkali-kali.

```rust
fn sapa_pengunjung() {
    println!("Selamat datang di perpustakaan!");
}

fn main() {
    sapa_pengunjung();
    sapa_pengunjung();
}
```

Output:

```text
Selamat datang di perpustakaan!
Selamat datang di perpustakaan!
```

###  code snipet 2: Fungsi dengan Parameter

Parameter memungkinkan kita mengirim data ke dalam fungsi, sehingga hasilnya menyesuaikan data tersebut.

```rust
fn sapa(nama: &str) {
    println!("Halo, {}!", nama);
}

fn main() {
    sapa("Sinta");
    sapa("Budi");
}
```

Output:

```text
Halo, Sinta!
Halo, Budi!
```

###  code snipet 3: Mengembalikan Nilai dengan `return`

Tipe hasil ditulis setelah `->`, dan kata `return` mengirim hasilnya kembali ke pemanggil.

```rust
fn total_buku(fiksi: i32, nonfiksi: i32) -> i32 {
    return fiksi + nonfiksi;
}

fn main() {
    let total = total_buku(3, 4);
    println!("Total buku: {}", total);
}
```

Output:

```text
Total buku: 7
```

###  code snipet 4: Mengembalikan Nilai tanpa `return`

Di Rust, ekspresi pada baris terakhir otomatis menjadi nilai kembalian jika tidak diakhiri titik koma.

```rust
fn hitung_denda(hari_terlambat: i32) -> i32 {
    hari_terlambat * 1000
}

fn main() {
    let denda = hitung_denda(3);
    println!("Denda: Rp{}", denda);
}
```

Output:

```text
Denda: Rp3000
```

###  code snipet 5: Code Challenge (Sapa dan Hitung)

Tantangannya adalah membuat satu fungsi berparameter dan satu fungsi yang mengembalikan nilai, lalu memanggil keduanya.

```rust
fn sapa(nama: &str) {
    println!("Halo, {}!", nama);
}

fn sisa_kuota(batas: i32, dipinjam: i32) -> i32 {
    batas - dipinjam
}

fn main() {
    sapa("Sinta");
    let sisa = sisa_kuota(5, 2);
    println!("Sisa kuota pinjam: {} buku", sisa);
}
```

Output:

```text
Halo, Sinta!
Sisa kuota pinjam: 3 buku
```

## Security and Privacy

- **Validasi input:** periksa nilai yang masuk ke fungsi. Contohnya, jumlah hari terlambat seharusnya tidak negatif.
- **Overflow angka:** hasil perhitungan bisa melebihi batas `i32`. Untuk data dari luar, gunakan `checked_add()` atau `checked_mul()`.
- **Data pribadi:** hindari mencetak data sensitif, seperti identitas anggota, ke layar atau log.
- **Keamanan memori:** pemeriksaan *ownership* dan *borrowing* pada Rust mencegah banyak kesalahan memori sejak kompilasi. Blok `unsafe` perlu ditinjau lebih teliti.

## Technical Summary

- Program Rust mulai dijalankan dari fungsi `main`.
- Fungsi boleh didefinisikan sebelum atau sesudah fungsi yang memanggilnya.
- Tipe setiap parameter dan tipe nilai kembalian harus dituliskan.
- Menambahkan titik koma pada ekspresi terakhir membuatnya tidak lagi mengembalikan nilai, sehingga fungsi bertipe `-> i32` akan gagal dikompilasi.

## Spesifications

| Spesifikasi | Keterangan |
|---|---|
| Bahasa | Rust |
| Jenis | Bahasa terkompilasi dengan tipe statis |
| Kata kunci | `fn`, `return` |
| Ekstensi berkas | `.rs` |
| Alat | `rustc` (kompiler), `cargo` (manajer proyek) |
| Diuji dengan | `rustc` 1.75.0 |

## Compability

| Teknologi | Dukungan | Keterangan |
|---|---|---|
| Linux | Ya | Didukung oleh kompiler resmi |
| Windows | Ya | Didukung oleh kompiler resmi |
| macOS | Ya | Didukung oleh kompiler resmi |
| WebAssembly | Ya | Memerlukan target Wasm |
| Bahasa C | Ya | Melalui `extern "C"` (FFI) |
| Sistem tertanam | Ya | Umumnya memakai `no_std` |

## Reference

- Klabnik, S., & Nichols, C. (n.d.). *Functions*. In *The Rust programming language*. https://doc.rust-lang.org/book/ch03-03-how-functions-work.html
- W3Schools. (n.d.). *Rust functions*. https://www.w3schools.com/rust/rust_functions.php
- W3Schools. (n.d.). *Rust functions code challenge*. https://www.w3schools.com/rust/rust_challenges_functions.php
