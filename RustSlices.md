---
date: 2026-12-29T09:00:00+07:00
title: "Rust Slices"
group: "Rust"
sorts: 30
terms: "programing"
owner: Muhammad Hafidz Rahman Hakim
description: "Dokumentasi mengenai konsep Rust Slices, cara mengambil sebagian data dari string dan array tanpa menyalin data aslinya, serta penerapannya dalam fungsi."
---

## General

**Slice** dalam bahasa pemrograman Rust merupakan cara untuk mengakses sebagian bagian dari data yang sudah ada, seperti teks atau kumpulan nilai dalam array, tanpa membuat salinan data baru. Slice hanya meminjam (*borrow*) data asli melalui referensi.

Slice ditulis menggunakan tanda `&`, nama variabel, dan rentang indeks di dalam tanda kurung siku. Bentuk umumnya adalah `&data[mulai..akhir]`. Indeks awal termasuk ke dalam slice, sedangkan indeks akhir tidak ikut diambil. Penghitungan indeks dimulai dari angka `0`.

Slice dapat digunakan pada string maupun array. Rentang indeks juga dapat dibuat lebih singkat dengan menghilangkan angka awal atau akhir. Jika keduanya dihilangkan, slice akan mencakup seluruh data.

## Attribute

Berikut beberapa elemen penting yang digunakan ketika bekerja dengan slice di Rust:

| Elemen | Keterangan |
|---|---|
| `&` | Digunakan untuk membuat referensi atau meminjam data. |
| `String` | Tipe data untuk teks yang dapat dimiliki dan dikelola oleh program. |
| `&str` | Tipe data berupa slice string yang hanya meminjam bagian teks. |
| `&[T]` | Tipe slice untuk kumpulan elemen bertipe `T`, misalnya `&[i32]`. |
| `[mulai..akhir]` | Menentukan rentang indeks yang akan diakses. Indeks akhir tidak disertakan. |
| `[..akhir]` | Mengambil data mulai dari indeks pertama sampai sebelum indeks akhir. |
| `[mulai..]` | Mengambil data dari indeks awal hingga elemen terakhir. |
| `[..]` | Mengambil seluruh bagian data sebagai slice. |
| `.len()` | Menghasilkan jumlah elemen yang terdapat dalam slice. |
| `{:?}` | Format keluaran yang dapat digunakan untuk menampilkan isi slice. |

## Example

Contoh berikut menggunakan situasi yang berbeda dari contoh pada sumber dan dibuat sesederhana mungkin. Setiap potongan kode dapat dijalankan secara terpisah dengan Rust.

### code snipet 1

**Mengambil bagian nama produk dari sebuah teks.**

```rust
fn main() {
    let produk = String::from("Laptop Baru");
    let nama = &produk[0..6];

    println!("{}", nama);
}
```

Keterangan: `&produk[0..6]` mengambil karakter pada rentang indeks 0 sampai sebelum indeks 6. Hasilnya adalah `Laptop`.

### code snipet 2

**Mengambil teks dari awal tanpa menuliskan indeks awal.**

```rust
fn main() {
    let kota = String::from("Bandung Raya");
    let bagian = &kota[..7];

    println!("{}", bagian);
}
```

Keterangan: `[..7]` berarti mengambil teks dari awal hingga sebelum indeks 7. Hasilnya adalah `Bandung`.

### code snipet 3

**Menggunakan `&str` sebagai parameter fungsi.**

```rust
fn tampilkan_hobi(hobi: &str) {
    println!("Hobi: {}", hobi);
}

fn main() {
    let kegiatan = String::from("Bersepeda");
    tampilkan_hobi(&kegiatan[..]);
}
```

Keterangan: Fungsi `tampilkan_hobi` menerima parameter bertipe `&str`. Slice dari variabel `kegiatan` dapat dikirimkan ke fungsi tanpa memindahkan kepemilikan teks.

### code snipet 4

**Mengambil sebagian nilai dari array.**

```rust
fn main() {
    let suhu = [28, 30, 29, 31, 27];
    let data_pagi = &suhu[0..3];

    println!("Data suhu: {:?}", data_pagi);
    println!("Jumlah data: {}", data_pagi.len());
}
```

Keterangan: Slice `&suhu[0..3]` mengambil tiga elemen pertama. Metode `.len()` digunakan untuk mengetahui jumlah elemen pada slice.

### code snipet 5

**Mengolah slice array melalui fungsi.**

```rust
fn hitung_total(nilai: &[i32]) -> i32 {
    let mut total = 0;

    for angka in nilai {
        total += angka;
    }

    total
}

fn main() {
    let belanja = [5000, 7000, 3000, 4000];

    println!("Total belanja: {}", hitung_total(&belanja[1..3]));
}
```

Keterangan: Fungsi `hitung_total` menerima slice bertipe `&[i32]`. Program hanya menjumlahkan elemen pada indeks 1 dan 2, sehingga hasilnya adalah `10000`.

## Security and Privacy

Slice membantu program mengakses data tanpa harus menyalin seluruh isinya. Karena slice bekerja dengan mekanisme peminjaman (*borrowing*), Rust menerapkan aturan kepemilikan dan peminjaman untuk membantu mencegah akses memori yang tidak aman.

Beberapa hal yang perlu diperhatikan:

- **Batas indeks:** Rentang slice harus berada dalam batas data. Indeks yang melewati panjang string atau array dapat menyebabkan program mengalami panic saat dijalankan.
- **Peminjaman data:** Slice merupakan referensi ke data asli, bukan salinan yang berdiri sendiri. Aturan borrowing Rust mengatur bagaimana data dapat dipinjam dan diubah.
- **Data teks:** Indeks pada string Rust menggunakan satuan byte, bukan jumlah karakter. Hal ini penting terutama ketika teks mengandung karakter Unicode yang dapat memakai lebih dari satu byte.
- **Privasi data:** Slice bukan fitur enkripsi atau perlindungan informasi rahasia. Data sensitif tetap perlu ditangani dengan pembatasan akses dan praktik keamanan yang sesuai.

## Technical Summary

Slice merupakan tipe referensi yang menunjukkan sebagian atau seluruh isi struktur data tanpa mengambil alih kepemilikannya. Pada string, slice umumnya menggunakan tipe `&str`, sedangkan pada array atau kumpulan elemen digunakan bentuk `&[T]`.

Pola dasar penggunaannya:

```rust
let bagian = &data[mulai..akhir];
```

Indeks `mulai` disertakan, sementara indeks `akhir` tidak disertakan. Penulisan `&data[..akhir]` mengambil bagian dari awal, `&data[mulai..]` mengambil bagian sampai akhir, dan `&data[..]` mengambil seluruh isi.

Slice juga dapat digunakan sebagai parameter fungsi. Contohnya, parameter `&[i32]` memungkinkan fungsi menerima satu array secara keseluruhan atau hanya sebagian dari array tersebut. Untuk string, parameter `&str` dapat menerima string literal maupun slice dari sebuah `String`.

Perlu diingat bahwa rentang slice string harus sesuai dengan batas byte yang valid. Jika batas rentang tidak sesuai, program dapat mengalami panic. Karena itu, pemilihan indeks harus dilakukan dengan cermat.

## Spesifications

| Spesifikasi | Keterangan |
|---|---|
| Bahasa pemrograman | Rust |
| Konsep utama | Slice dan borrowing |
| Tujuan | Mengakses sebagian data tanpa menyalinnya |
| Data yang didukung | String dan array atau kumpulan elemen |
| Referensi string | `&str` |
| Referensi kumpulan elemen | `&[T]`, misalnya `&[i32]` |
| Penentuan rentang | `mulai..akhir` |
| Aturan indeks | Indeks awal termasuk, indeks akhir tidak termasuk |
| Penghitungan indeks string | Berdasarkan byte |
| Pemeriksaan panjang slice | Metode `.len()` |

## Compability

| Teknologi atau fitur | Kompatibilitas / hubungan |
|---|---|
| Rust `String` | Dapat dipinjam sebagian atau seluruhnya sebagai `&str`. |
| Rust `&str` | Digunakan untuk merepresentasikan slice string dan dapat menjadi parameter fungsi. |
| Rust Array | Dapat diakses sebagian menggunakan slice seperti `&[i32]`. |
| Rust Functions | Fungsi dapat menerima slice sebagai parameter agar dapat memproses seluruh atau sebagian data. |
| Rust Borrowing | Slice mengikuti aturan borrowing dan ownership Rust. |
| Rust UTF-8 Strings | Indeks string dihitung dalam byte, sehingga batas slice harus berada pada posisi byte yang valid. |

## Reference

- https://www.w3schools.com/rust/rust_slices.php
