---
date: 2026-12-26T04:33:00+07:00
title: "Rust Math"
group: "rust"
sorts: 22
terms: "programming"
owner: Noya Shafana Meshia Ave
description: "Documentation of basic Rust math operations (arithmetic, min, max, abs, power, square root, rounding, and the PI constant), complete with application examples and output."
---

## General

**Rust Math** menguji pemahaman dasar operasi matematika dalam bahasa pemrograman Rust melalui lima latihan kode. Peserta diminta menggunakan operator aritmetika (`+`, `-`, `*`, `/`, `%`), metode numerik (`max`, `min`, `abs`), operasi pangkat dan akar kuadrat (`pow`, `powi`, `sqrt`), serta fungsi pembulatan (`round`, `floor`, `ceil`). Penerapannya juga mencakup penggunaan konstanta `PI` dari modul `std::f64::consts` untuk menghitung luas dan keliling lingkaran. Hasil perhitungan ditampilkan menggunakan makro `println!()`.

## Attribute

- **Judul Halaman:** Rust Math
- **Bahasa Pemrograman:** Rust
- **Topik Utama:** Operasi matematika, aritmetika, fungsi numerik, pembulatan, dan konstanta matematika.
- **Tipe Data:** `i32` dan `f64`.
- **Operator Aritmetika:** `+`, `-`, `*`, `/`, `%`.
- **Metode Numerik:** `max()`, `min()`, `abs()`, `sqrt()`, `pow()`, `powi()`, `round()`, `floor()`, `ceil()`.
- **Konstanta:** `std::f64::consts::PI`.
- **Fungsi Output:** `println!()`.
- **Kata Kunci:** Arithmetic Operations, Mathematical Functions, Floating-Point, Rounding, PI.
- **Penulis / Penguji:** Noya Shafana Meshia Ave
- **Tanggal Pembaruan:** 2026-12-24
- **Format Keluaran:** Markdown (`.md`) dengan blok kode dan blok **Output**.

## Example

### code snippet 1

Penerapan operator aritmetika dasar untuk melakukan penjumlahan, pengurangan, perkalian, pembagian, dan menghitung sisa bagi:

```rust
fn main() {
    let a = 20;
    let b = 5;

    println!("Penjumlahan: {}", a + b);
    println!("Pengurangan: {}", a - b);
    println!("Perkalian: {}", a * b);
    println!("Pembagian: {}", a / b);
    println!("Sisa bagi: {}", a % b);
}
```

**Output**

```text
Penjumlahan: 25
Pengurangan: 15
Perkalian: 100
Pembagian: 4
Sisa bagi: 0
```

### code snippet 2

Penerapan metode `max()`, `min()`, dan `abs()` untuk menentukan nilai tertinggi, terendah, dan nilai mutlak:

```rust
fn main() {
    let a: i32 = 15;
    let b: i32 = 8;
    let suhu: i32 = -12;

    println!("Tertinggi: {}", a.max(b));
    println!("Terendah: {}", a.min(b));
    println!("Nilai mutlak: {}", suhu.abs());
}
```

**Output**

```text
Tertinggi: 15
Terendah: 8
Nilai mutlak: 12
```

### code snippet 3

Penerapan fungsi `sqrt()`, `pow()`, dan `powi()` untuk menghitung akar kuadrat dan perpangkatan:

```rust
fn main() {
    let x: f64 = 81.0;
    let alas: i32 = 3;
    let sisi: f64 = 2.5;

    println!("Akar kuadrat: {}", x.sqrt());
    println!("Pangkat bulat: {}", alas.pow(3));
    println!("Pangkat desimal: {}", sisi.powi(2));
}
```

**Output**

```text
Akar kuadrat: 9
Pangkat bulat: 27
Pangkat desimal: 6.25
```

### code snippet 4

Penerapan fungsi `round()`, `floor()`, dan `ceil()` untuk melakukan pembulatan bilangan desimal:

```rust
fn main() {
    let nilai: f64 = 7.3;

    println!("round: {}", nilai.round());
    println!("floor: {}", nilai.floor());
    println!("ceil: {}", nilai.ceil());
}
```

**Output**

```text
round: 7
floor: 7
ceil: 8
```

### code snippet 5

Penerapan konstanta `PI` untuk menghitung luas dan keliling lingkaran berdasarkan jari-jari:

```rust
use std::f64::consts::PI;

fn main() {
    let jari_jari: f64 = 5.0;

    println!("Luas: {:.2}", PI * jari_jari * jari_jari);
    println!("Keliling: {:.2}", 2.0 * PI * jari_jari);
}
```

**Output**

```text
Luas: 78.54
Keliling: 31.42
```

## Security and Privacy

Operasi matematika dalam latihan ini dilakukan secara lokal dan tidak melibatkan komunikasi jaringan maupun pemrosesan data sensitif. Dalam penerapan nyata, perhatikan potensi *integer overflow* ketika melakukan operasi aritmetika pada input eksternal. Validasi nilai masukan diperlukan untuk menghindari hasil perhitungan yang tidak diharapkan.

## Technical Summary

Rust menyediakan operator aritmetika dasar untuk melakukan operasi numerik pada tipe data seperti `i32` dan `f64`. Pembagian dua nilai `i32` menghasilkan bilangan bulat dengan bagian pecahan dibuang. Metode `pow()` digunakan untuk perpangkatan integer dengan eksponen bertipe `u32`, sedangkan `powi()` digunakan pada `f64` dengan eksponen integer bertipe `i32`. Fungsi `sqrt()` menghitung akar kuadrat, sementara `round()`, `floor()`, dan `ceil()` digunakan untuk pembulatan. Konstanta `PI` diperoleh melalui `std::f64::consts::PI`, sedangkan format `"{:.2}"` digunakan untuk menampilkan dua angka di belakang koma.

## Specifications

- **Bahasa:** Rust
- **Compiler:** `rustc`
- **Build Tool:** Cargo
- **Fungsi Utama:** `fn main()`
- **Deklarasi Variabel:** `let`
- **Tipe Data:** `i32`, `f64`.
- **Operator Aritmetika:** `+`, `-`, `*`, `/`, `%`.
- **Metode Numerik:** `max()`, `min()`, `abs()`, `sqrt()`, `pow()`, `powi()`, `round()`, `floor()`, `ceil()`.
- **Konstanta:** `std::f64::consts::PI`.
- **Fungsi Output:** `println!()`.
- **Konsep:** Arithmetic Operations dan Mathematical Functions.

## Compatibility

| Teknologi / Target | Tingkat Kompatibilitas | Catatan |
|---|---|---|
| Rust / rustc | Didukung | Operasi matematika dasar tersedia melalui compiler Rust. |
| Rust / Cargo | Didukung | Mendukung proses build dan pengelolaan proyek Rust. |
| Rust Standard Library | Didukung | Menyediakan metode numerik dan konstanta matematika bawaan. |
| Rust Edition 2018/2021/2024 | Didukung | Sintaks dan operasi matematika dasar tersedia pada edisi tersebut. |

## Reference

- The Rust Team. (n.d.). *Primitive type f64*. Rust Standard Library. https://doc.rust-lang.org/std/primitive.f64.html
- The Rust Team. (n.d.). *Primitive type i32*. Rust Standard Library. https://doc.rust-lang.org/std/primitive.i32.html
- W3Schools. (n.d.). *Rust math*. https://www.w3schools.com/rust/rust_math.php
