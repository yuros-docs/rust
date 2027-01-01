---
date: 2026-12-28T09:00:00+07:00
title: "Rust Errors"
group: "Rust Errors"
sorts: 56
terms: "programing"
owner: Leon Razan Armani
description: "Guide to Rust error types (compile-time errors and runtime panics), reading compiler error messages, common compile errors, and the panic! macro with 5 verified code examples and outputs."
---

## General

Setiap programmer pasti pernah melakukan kesalahan saat menulis kode. Di Rust, terdapat dua kategori utama error yang perlu dipahami:

- **Error Kompilasi (*Compile errors*):** *Compiler* Rust menemukan masalah sebelum program dijalankan, sehingga program tidak dapat dijalankan sama sekali.
- **Error Saat Berjalan (*Runtime errors*):** Program mulai berjalan, tetapi berhenti mendadak di tengah eksekusi karena terjadi kesalahan. Di Rust, kejadian ini disebut **panic**.

Rust melakukan sangat banyak pemeriksaan pada tahap kompilasi, sehingga sebagian besar kesalahan langsung tertangkap sebagai *compile error* yang lebih mudah ditemukan dan diperbaiki dibandingkan *runtime error*.

### Error Kompilasi (Compile Errors)

Contoh kode yang lupa menuliskan titik koma (`;`) di akhir baris ke-2:

```rust
fn main() {
  let name = "John"
  println!("Hello {}", name);
}
```

*Compiler* menghentikan kompilasi dengan pesan:

```text
error: expected `;`, found `println`
 --> prog.rs:2:20
  |
2 |   let name = "John"
  |                    ^ help: add `;` here
3 |   println!("Hello {}", name);
  |   ------- unexpected token
```

### Cara Membaca Pesan Error (How to Read an Error Message)

Pesan error Rust mengikuti pola yang konsisten. Contoh kesalahan ejaan variabel (`scor` alih-alih `score`):

```rust
fn main() {
  let score = 10;
  println!("{}", scor);
}
```

Pesan *compiler*:

```text
error[E0425]: cannot find value `scor` in this scope
 --> prog.rs:3:18
  |
3 |   println!("{}", scor);
  |                  ^^^^ not found in this scope
  |
help: a local variable with a similar name exists
  |
3 |   println!("{}", score);
  |                      +
```

Cara membacanya:
- **Baris pertama** menjelaskan jenis masalah beserta kode error (`E0425`) yang bisa dicari dokumentasinya secara daring.
- **Baris kedua** menunjukkan lokasi error: `prog.rs:3:18` berarti file `prog.rs`, baris `3`, kolom `18`.
- **Bagian sisanya** menandai titik masalah dengan `^^^^` dan biasanya memberikan petunjuk perbaikan di bagian `help:`.

> **Tips:** Jika muncul banyak error sekaligus, perbaiki mulai dari error yang paling pertama karena sering kali error berikutnya otomatis ikut teratasi.

Contoh error ketidakcocokan tipe (`mismatched types`):

```rust
fn main() {
  let age: i32 = "30";
  println!("{}", age);
}
```

```text
error[E0308]: mismatched types
 --> prog.rs:2:18
  |
2 |   let age: i32 = "30";
  |            ---   ^^^^ expected `i32`, found `&str`
  |            |
  |            expected due to this
```

Variabel `age` bertipe `i32` (angka), sedangkan `"30"` adalah teks (`&str`). Perbaikannya adalah menghapus tanda kutip: `let age: i32 = 30;`.

### Error Saat Berjalan / Panic (Runtime Errors)

Kesalahan tertentu tidak dapat terdeteksi saat kompilasi, misalnya mengakses indeks *vector* yang tidak ada:

```rust
fn main() {
  let numbers = vec![1, 2, 3];
  println!("{}", numbers[5]);
}
```

```text
thread 'main' panicked at prog.rs:3:25:
index out of bounds: the len is 3 but the index is 5
```

*Vector* tersebut hanya berisi 3 elemen (indeks `0`, `1`, dan `2`). Untuk menghindari *panic*, gunakan metode `get()` yang mengembalikan `Option` alih-alih menghentikan program.

### Macro `panic!` (The `panic!` Macro)

Program juga dapat dihentikan secara sengaja menggunakan macro `panic!` ketika terjadi kondisi fatal yang tidak memungkinkan program dilanjutkan:

```rust
fn main() {
  let lives = 0;

  if lives == 0 {
    panic!("Game over! No lives left.");
  }

  println!("Keep playing!");
}
```

```text
thread 'main' panicked at prog.rs:5:5:
Game over! No lives left.
```

Teks di dalam `panic!()` ditampilkan sebagai pesan error, dan baris `"Keep playing!"` tidak pernah dieksekusi. Karena `panic!` menghentikan seluruh program, untuk error yang dapat dipulihkan sebaiknya gunakan tipe `Result`.

### Latihan (Exercise)

Dari pesan `error[E0425]: cannot find value 'lives' in this scope` / `--> prog.rs:7:18`, baris tempat error ditemukan di antara opsi (`Line 7`, `Line 18`, `Line 425`) adalah **`Line 7`** (`7` adalah nomor baris, `18` adalah kolom, dan `E0425` adalah kode error).

## Attribute

Tabel error kompilasi umum beserta makna dan cara perbaikannya:

| Pesan Error | Artinya | Cara Memperbaiki |
| :--- | :--- | :--- |
| `expected ';'` | Tanda titik koma (`;`) lupa ditulis | Tambahkan `;` di akhir pernyataan |
| `cannot find value` | Variabel tidak ada di *scope* ini (salah eja atau beda *scope*) | Periksa ejaan nama variabel dan lokasi deklarasinya |
| `mismatched types` | Nilai tidak sesuai dengan tipe data yang diharapkan | Gunakan nilai dengan tipe data yang benar |
| `cannot assign twice to immutable variable` | Mengubah nilai variabel yang tidak bersifat *mutable* | Tambahkan `mut` saat mendeklarasikan variabel |
| `borrow of moved value` | Menggunakan nilai setelah kepemilikannya (*ownership*) berpindah | Gunakan referensi (`&`) atau salin dengan `.clone()` |

**Mekanisme Utama Runtime Error:**
- **Indeks langsung `vec[i]`:** Memicu *panic* jika `i >= len`.
- **Metode `vec.get(i)`:** Mengembalikan `Option` (`Some(&val)` atau `None`) tanpa *panic*.
- **Macro `panic!("pesan")`:** Menghentikan *thread* / program secara sengaja disertai pesan khusus.

## Example

### code snipet 1

**Compile Error — Mengubah Variabel *Immutable* (`E0384`)**

```rust
fn main() {
    let skor = 50;
    println!("Skor awal: {}", skor);
    skor = 80;
    println!("Skor akhir: {}", skor);
}
```

Output (saat dikompilasi dengan `rustc ex1.rs`):
```text
error[E0384]: cannot assign twice to immutable variable `skor`
 --> ex1.rs:4:5
  |
2 |     let skor = 50;
  |         ---- first assignment to `skor`
3 |     println!("Skor awal: {}", skor);
4 |     skor = 80;
  |     ^^^^^^^^^ cannot assign twice to immutable variable
  |
help: consider making this binding mutable
  |
2 |     let mut skor = 50;
  |         +++

error: aborting due to 1 previous error
```

### code snipet 2

**Compile Error — Menggunakan Nilai yang *Ownership*-nya Sudah Pindah (`E0382`)**

```rust
fn main() {
    let judul = String::from("Belajar Rust");
    let salinan = judul;
    println!("Judul awal: {}", judul);
    println!("Salinan: {}", salinan);
}
```

Output (saat dikompilasi dengan `rustc ex2.rs`):
```text
error[E0382]: borrow of moved value: `judul`
 --> ex2.rs:4:32
  |
2 |     let judul = String::from("Belajar Rust");
  |         ----- move occurs because `judul` has type `String`, which does not implement the `Copy` trait
3 |     let salinan = judul;
  |                   ----- value moved here
4 |     println!("Judul awal: {}", judul);
  |                                ^^^^^ value borrowed here after move
  |
help: consider cloning the value if the performance cost is acceptable
  |
3 |     let salinan = judul.clone();
  |                        ++++++++

error: aborting due to 1 previous error
```

### code snipet 3

**Runtime Error (*Panic*) — Mengakses Indeks *Vector* di Luar Batas**

```rust
fn main() {
    let nilai = vec![85, 90, 78];
    println!("Nilai pertama: {}", nilai[0]);
    println!("Nilai kelima: {}", nilai[4]);
}
```

Output:
```text
Nilai pertama: 85

thread 'main' panicked at ex3.rs:4:39:
index out of bounds: the len is 3 but the index is 4
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### code snipet 4

**Mencegah *Panic* dengan Metode `.get()` dan `Option`**

```rust
fn main() {
    let buah = vec!["Apel", "Mangga", "Jeruk"];

    match buah.get(1) {
        Some(item) => println!("Indeks 1 ditemukan: {}", item),
        None => println!("Indeks 1 tidak tersedia"),
    }

    match buah.get(5) {
        Some(item) => println!("Indeks 5 ditemukan: {}", item),
        None => println!("Indeks 5 tidak tersedia (program tetap berjalan aman)"),
    }
}
```

Output:
```text
Indeks 1 ditemukan: Mangga
Indeks 5 tidak tersedia (program tetap berjalan aman)
```

### code snipet 5

**Menghentikan Program Secara Sengaja dengan Macro `panic!`**

```rust
fn main() {
    let saldo = 50000;
    let penarikan = 75000;

    if penarikan > saldo {
        panic!("Transaksi dibatalkan! Saldo tidak mencukupi.");
    }

    println!("Penarikan berhasil. Sisa saldo: {}", saldo - penarikan);
}
```

Output:
```text
thread 'main' panicked at ex5.rs:6:9:
Transaksi dibatalkan! Saldo tidak mencukupi.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

## Security and Privacy

- **Keamanan memori sejak kompilasi:** Pemeriksaan *ownership*, *borrowing*, dan *bounds checking* pada *vector* mencegah kerentanan klasik seperti *use-after-free* dan *buffer overflow* yang sering dieksploitasi di bahasa tingkat rendah lain.
- **Pencegahan Denial of Service (DoS) akibat `panic!`:** Pada aplikasi server atau layanan publik, hindari memicu `panic!` atau akses indeks langsung (`vec[i]`) dari input pengguna yang tidak tepercaya; gunakan `.get()`, `Option`, dan `Result` agar input tak terduga tidak menjatuhkan layanan.
- **Kebocoran informasi pada pesan error:** Jangan mencetak data sensitif (seperti token, kata sandi, atau detail internal sistem) ke dalam pesan `panic!()` maupun menampilkan `RUST_BACKTRACE=1` mentah kepada pengguna akhir di lingkungan produksi.

## Technical Summary

Rust memisahkan kesalahan secara tegas menjadi *compile-time errors* (ditangkap *compiler* `rustc` dengan kode diagnostik `E####` dan saran `help:`) dan *runtime panics* (kesalahan tak terpulihkan saat program berjalan yang melepaskan *stack* atau langsung menghentikan proses). Penggunaan `Option` (misalnya melalui `.get()`) dan `Result` menjadi pendekatan standar di Rust untuk menangani kesalahan yang dapat dipulihkan secara aman tanpa *crash*.

## Spesifications

- **Bahasa & Compiler:** Rust Language Reference dan diagnostik *compiler* `rustc` (`rustc --explain E####`).
- **Standar Pustaka:** Modul `std::panic`, `core::option::Option`, dan `core::result::Result` pada Rust Standard Library.
- **Mode Panic:** Dapat dikonfigurasi di `Cargo.toml` menjadi `panic = "unwind"` (bawaan, membersihkan *stack*) atau `panic = "abort"` (langsung menghentikan proses).

## Compability

| Lingkungan / Target | Dukungan | Keterangan |
| :--- | :--- | :--- |
| Linux, macOS, Windows (x86_64 & ARM64) | Penuh | Diagnostik `rustc` dan `panic!` didukung penuh |
| Rust Edition 2015 / 2018 / 2021 / 2024 | Penuh | Mekanisme *compile errors*, `Option`, dan `panic!` konsisten |
| WebAssembly (`wasm32`) | Penuh | `panic!` dapat diteruskan ke konsol browser (mis. `console_error_panic_hook`) |
| Embedded (`no_std`) | Parsial | Membutuhkan definisi `#[panic_handler]` kustom |

## Reference

- W3Schools. (n.d.). *Rust Errors*. W3Schools Online Web Tutorials. https://www.w3schools.com/rust/rust_errors.php
