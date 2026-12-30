---
date: 2026-12-28T09:00:00+07:00
title: "Rust Borrowing and References"
group: "Rust"
sorts: 3
terms: "programing"
owner: Syifa Nayla Putri
description: "Dokumentasi peminjaman nilai dan referensi pada Rust"
---

## General

Adakalanya program perlu memakai suatu nilai tanpa mengambil kepemilikannya (*ownership*). Rust menyediakan *reference* untuk itu, dan proses meminjam nilai lewat *reference* disebut *borrowing*. *Reference* dibuat dengan simbol `&`. Pemilik asli tetap memegang nilainya, sedangkan peminjam hanya mengaksesnya.

## Attribute

| Atribut | Penjelasan |
|---|---|
| `&nilai` | *Reference* biasa, untuk membaca nilai |
| `&mut nilai` | *Mutable reference*, untuk mengubah nilai. Variabel asalnya harus dideklarasikan dengan `mut` |
| `&String` pada parameter | Fungsi meminjam `String` tanpa mengambilnya |
| `&mut String` pada parameter | Fungsi meminjam dan boleh mengubah `String` |
| Aturan *borrowing* | Pada satu waktu boleh ada banyak `&`, atau hanya satu `&mut` |

## Example

### code snipet 1

Meminjam nilai dengan *reference*.

```rust
fn main() {
    let judul = String::from("Bumi Manusia");
    let pinjam = &judul;

    println!("Pemilik: {}", judul);
    println!("Peminjam: {}", pinjam);
}
```

Output:

```text
Pemilik: Bumi Manusia
Peminjam: Bumi Manusia
```

### code snipet 2

Mengubah nilai melalui *mutable reference*.

```rust
fn main() {
    let mut nama = String::from("Syifa");
    let ubah = &mut nama;
    ubah.push_str(" Nayla");

    println!("{}", ubah);
}
```

Output:

```text
Syifa Nayla
```

### code snipet 3

Fungsi yang hanya membaca nilai pinjaman.

```rust
fn tampilkan(judul: &String) {
    println!("Judul: {}", judul);
}

fn main() {
    let buku = String::from("Kamus");
    tampilkan(&buku);
    println!("{} masih bisa dipakai.", buku);
}
```

Output:

```text
Judul: Kamus
Kamus masih bisa dipakai.
```

### code snipet 4

Fungsi yang mengubah nilai pinjaman.

```rust
fn tambah_edisi(judul: &mut String) {
    judul.push_str(" Edisi 2");
}

fn main() {
    let mut buku = String::from("Kamus");
    tambah_edisi(&mut buku);
    println!("{}", buku);
}
```

Output:

```text
Kamus Edisi 2
```

### code snipet 5

Menerapkan aturan *borrowing*.

```rust
fn main() {
    let mut rak = String::from("A1");

    let r1 = &rak;
    let r2 = &rak;
    println!("{} {}", r1, r2); // r1 dan r2 terakhir dipakai di sini

    let r3 = &mut rak;
    r3.push_str("-B");
    println!("{}", r3);
}
```

Output:

```text
A1 A1
A1-B
```

Contoh yang salah (tidak dapat dikompilasi):

```rust
fn main() {
    let mut rak = String::from("A1");
    let r1 = &mut rak;
    let r2 = &mut rak; // Error: dua mutable reference aktif bersamaan
    r1.push_str("-B");
    r2.push_str("-C");
}
```

## Security and Privacy

- Pemeriksaan *borrowing* saat kompilasi membantu mencegah dua bagian program mengubah data yang sama secara bersamaan.
- *Borrowing* bukan enkripsi atau kontrol akses, sehingga data sensitif tetap perlu dilindungi.
- Berikan `&mut` hanya kepada bagian program yang memang perlu mengubah data.

## Technical Summary

- *Borrowing* memungkinkan nilai dipakai ulang tanpa memindahkan kepemilikan.
- Cara ini menghindari penyalinan (*clone*) yang bisa lambat untuk data besar.
- Rust memeriksa semua *reference* saat program dikompilasi.

## Spesifications

| Spesifikasi | Keterangan |
|---|---|
| Bahasa | Rust |
| Konsep | *Ownership*, *borrowing*, *reference* |
| Ekstensi file | `.rs` |
| Kompiler | `rustc` |
| Titik awal program | `fn main()` |

## Compability

| Teknologi | Perbandingan dengan Rust |
|---|---|
| C++ | Memiliki *reference* (`&`), tetapi tidak menerapkan aturan *borrowing* seperti Rust |
| Java | Variabel objek menyimpan *reference*, memori dikelola *garbage collector* |
| Kotlin | Di JVM, objek diakses lewat *reference* dan memori dikelola *garbage collector* |

## Reference

- W3Schools. (n.d.). *Rust borrowing and references*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_borrowing_references.php
