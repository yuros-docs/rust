---
date: 2026-12-29T13:07:00+07:00
title: "Rust Booleans Code Challenge"
group: "Rust"
sorts: 2
terms: "programming"
owner: Sarah Nabila Ramadhanti
description: "Comprehensive documentation on the Boolean (bool) data type, logical operators, technical specifications, and implementation examples in the Rust programming language."
---

## General

**Boolean** dalam bahasa pemrograman Rust direpresentasikan oleh tipe data primitif bawaan `bool`. Tipe data ini hanya memiliki dua kemungkinan nilai kebenaran yang eksplisit, yaitu `true` (benar) dan `false` (salah).

Dalam Rust, tipe data `bool` sangat ketat (*strictly typed*). Tidak seperti bahasa C atau C++ yang mengizinkan angka `1` atau `0` dikonversi secara implisit menjadi nilai kebenaran, Rust mewajibkan setiap ekspresi kondisional pada blok `if`, `while`, atau `match` untuk menghasilkan tipe data `bool` secara murni.

## Attribute

Berikut adalah elemen, operator, dan fitur utama yang melekat pada pengoperasian tipe data `bool` di Rust:

- **`bool` (Type Keyword)**: Kata kunci untuk mendeklarasikan variabel bertipe boolean secara eksplisit (contoh: `let is_active: bool = true;`).
- **`&&` (Logical AND)**: Mengembalikan `true` hanya jika kedua operan bernilai `true` (mendukung *short-circuit evaluation*).
- **`||` (Logical OR)**: Mengembalikan `true` jika salah satu atau kedua operan bernilai `true` (mendukung *short-circuit evaluation*).
- **`!` (Logical NOT)**: Membalikkan nilai kebenaran (`!true` menjadi `false`, dan `!false` menjadi `true`).
- **Comparison Operators (`==`, `!=`, `<`, `>`, `<=`, `>=`)**: Operator relasional yang membandingkan dua nilai dan menghasilkan keluaran bertipe `bool`.
- **`as` (Explicit Casting)**: Mengonversi nilai `bool` menjadi tipe numerik integer secara eksplisit (`true as u8` bernilai `1`, `false as u8` bernilai `0`), namun tidak berlaku sebaliknya.

## Example

Berikut adalah 5 contoh kode implementasi tipe data `bool` di Rust:

### Code snippet 1
Deklarasi eksplisit dan implisit tipe `bool`.

```rust
let is_active: bool = true;
let is_finished = false;
println!("{is_active}, {is_finished}");
```

### Code snippet 2
Operator perbandingan yang menghasilkan nilai `bool`.

```rust
let a = 10;
let b = 20;
let is_greater = a > b;
let is_equal = a == b;
println!("{is_greater}, {is_equal}");
```

### Code snippet 3
Operator logika (`&&`, `||`, `!`) dengan *short-circuit evaluation*.

```rust
let has_token = true;
let is_admin = false;
let can_access = has_token && (is_admin || !false);
println!("{can_access}");
```

### Code snippet 4
Konversi eksplisit `bool` ke integer menggunakan `as`.

```rust
let flag = true;
let code: u8 = flag as u8;
println!("{code}"); // 1
```

### Code snippet 5
Penggunaan `.then_some()` untuk memetakan kondisi `bool` ke `Option`.

```rust
let is_valid = true;
let message = is_valid.then_some("Valid");
println!("{message:?}"); // Some("Valid")
```

## Security and Privacy

- **Pencegahan Kerentanan *Type Confusion***: Karena Rust tidak mengizinkan konversi implisit antara tipe integer, pointer, maupun string ke dalam `bool`, bug logika akibat nilai *truthy* atau *falsy* yang tidak disengaja dapat dicegah sepenuhnya pada tahap kompilasi (*compile-time*).
- **Memory Safety & Validasi Bit**: Dalam memori Rust, nilai `bool` dijamin secara ketat hanya memiliki representasi bit `0x00` (`false`) atau `0x01` (`true`). Membaca nilai bit selain kedua angka tersebut melalui kode `unsafe` dianggap sebagai *Undefined Behavior* (UB), sehingga kompiler melindungi integritas logika program dari korupsi memori.
- **Short-Circuit Evaluation**: Operator `&&` dan `||` berhenti mengevaluasi kondisi berikutnya segera setelah hasil akhir diketahui. Hal ini mencegah eksekusi fungsi sensitif atau pemeriksaan hak akses yang tidak perlu jika syarat awal sudah gagal.

## Technical Summary

Secara internal, tipe `bool` pada Rust memiliki ukuran tepat **1 byte (8 bit)** dengan *alignment* 1 byte. Meskipun secara matematis informasi boolean hanya membutuhkan 1 bit, arsitektur CPU modern mengakses memori per alamat byte, sehingga ukuran 1 byte memungkinkan pengalamatan memori yang efisien dan cepat tanpa perlu operasi *bit-masking* tambahan pada setiap pembacaan variabel.

## Spesifications

- **Bahasa Pemrograman**: Rust (Edition 2015, 2018, 2021, 2024)
- **Nama Tipe Primitif**: `bool`
- **Ukuran Memori**: 1 byte (8 bit)
- **Representasi Nilai Biner**: `0x00` untuk `false`, `0x01` untuk `true`
- **Traits Utama yang Diimplementasikan**: `Copy`, `Clone`, `PartialEq`, `Eq`, `PartialOrd`, `Ord`, `Hash`, `Debug`, `Display`, `Default` (nilai bawaan `false`)
- **Metode Standar Populer**: `.then()`, `.then_some()`

## Compability

Tabel berikut menjelaskan kompatibilitas tipe data `bool` Rust saat berinteraksi dengan berbagai teknologi, standar antarmuka biner, dan format serialisasi data:

| Platform / Teknologi | Tipe Representasi Target | Dukungan Interoperabilitas | Keterangan Kompatibilitas |
| :--- | :--- | :--- | :--- |
| **C / C++ (FFI)** | `bool` (`_Bool` di C99+) | Penuh | Layout memori 1 byte pada Rust `bool` kompatibel secara biner dengan tipe `bool` standar C99/C++. |
| **WebAssembly (Wasm)** | `i32` (32-bit Integer) | Penuh (via `wasm-bindgen`) | Saat dikompilasi ke Wasm, nilai `bool` dipetakan menjadi bilangan bulat `0` atau `1`. |
| **JSON (via Serde)** | `true` / `false` | Penuh | Pustaka `serde_json` secara otomatis melakukan serialisasi dan deserialisasi ke literal boolean JSON. |
| **Database SQL (SQLx / Diesel)** | `BOOLEAN` / `TINYINT(1)` | Penuh | Dipetakan langsung ke tipe `BOOLEAN` pada PostgreSQL atau `TINYINT(1)` pada MySQL/SQLite. |

## Reference

- The Rust Project Developers. (2024). *Primitive type bool – The Rust standard library documentation*. Rust Docs. https://rust-lang.org
- Refsnes Data. (2024). *Rust booleans*. W3Schools. https://w3schools.com
