---
date: 2026-12-27T23:44:00+07:00
title: "Rust Type Casting"
group: "Rust"
sorts: 36
terms: "programming"
owner: "Awan Oktakirana Sasi"
description: "A complete guide to data type conversion (type casting) in the Rust programming language, covering the 'as' keyword, the parse() method, and to_string()."
---

## General

Di dalam pemrograman Rust, setiap nilai memiliki tipe data tersendiri, seperti `i32` untuk bilangan bulat dan `f64` untuk bilangan desimal. Terkadang Anda memiliki sebuah nilai dengan tipe tertentu, tetapi membutuhkannya dalam tipe lain—misalnya poin dalam permainan berupa bilangan bulat (`i32`), sedangkan rata-rata poin bisa berupa angka desimal. Proses mengubah suatu nilai dari satu tipe data ke tipe data lainnya disebut **type casting** (atau konversi tipe).

## Attribute

Berikut adalah aturan dan cara utama melakukan *type casting* di Rust:

1. **Rust Tidak Mengonversi Secara Otomatis**
   Banyak bahasa pemrograman yang mengubah tipe angka secara otomatis saat Anda mencampurnya, tetapi Rust tidak demikian. Jika Anda menjumlahkan `i32` dan `f64` secara langsung, Rust akan menampilkan error. Hal ini disengaja agar Anda sendiri yang menentukan bagaimana nilai dikonversi sehingga tidak ada perubahan tipe tanpa sepengetahuan Anda.

2. **Kata Kunci `as` (Antar Tipe Angka)**
   Untuk mengonversi satu tipe angka ke tipe angka lain, gunakan kata kunci `as` diikuti tipe data tujuan. Saat membagi dua bilangan bulat (seperti `7 / 2`), Rust membuang angka di belakang koma sehingga hasilnya `3`. Dengan melakukan *casting* ke `f64` (`total as f64 / count as f64`), hasil desimalnya tetap terjaga menjadi `3.5`.

3. **Bilangan Desimal ke Bilangan Bulat**
   Saat Anda mengonversi bilangan desimal ke bilangan bulat menggunakan `as i32`, Rust akan memotong angka di belakang koma tanpa melakukan pembulatan (contoh: `9.99` menjadi `9`). Jika ingin membulatkannya terlebih dahulu, gunakan `.round()` sebelum melakukan *casting* (`price.round() as i32` menghasilkan `10`).

4. **Konversi Antar Tipe Bilangan Bulat**
   Tipe `u8` adalah bilangan bulat tanpa tanda berukuran kecil yang hanya dapat menyimpan nilai `0` hingga `255`. Mengonversi dari tipe kecil ke tipe yang lebih besar (seperti `u8` ke `i32`) selalu aman. Namun, berhati-hatilah saat mengonversi ke tipe yang lebih kecil: jika angkanya tidak muat, Anda akan mendapatkan nilai yang berbeda (contoh: `300 as u8` menghasilkan `44`).

5. **Teks ke Angka (`parse()`)**
   Teks dari pengguna atau file selalu berbentuk *string*, meskipun isinya angka. Gunakan metode `parse()` dan tuliskan tipe data tujuan setelah nama variabel (contoh: `let number: i32 = text.parse().unwrap();`). Karena tidak semua teks adalah angka, `parse()` mengembalikan hasil yang harus dibuka dengan `unwrap()`. Jika teks bukan angka (seperti `"hello"`), `unwrap()` akan menghentikan program dengan error.

6. **Angka ke Teks (`to_string()`)**
   Untuk kebalikannya, gunakan metode `to_string()` agar angka berubah menjadi `String`, sehingga Anda dapat menggunakan metode *string* seperti `.len()`.

## Example

Berikut adalah 5 contoh kode Rust yang mendemonstrasikan *type casting* beserta output-nya:

### code snipet 1

Mengonversi bilangan bulat ke desimal menggunakan `as f64` saat pembagian:

```rust
fn main() {
    let total: i32 = 7;
    let count: i32 = 2;

    println!("Without casting: {}", total / count);

    let average = total as f64 / count as f64;
    println!("With casting: {}", average);
}
```

**Output:**
```text
Without casting: 3
With casting: 3.5
```

### code snipet 2

Mengonversi bilangan desimal ke bilangan bulat (pemotongan vs pembulatan):

```rust
fn main() {
    let price: f64 = 9.99;
    let whole = price as i32;
    let rounded = price.round() as i32;

    println!("Truncated: {}", whole);
    println!("Rounded: {}", rounded);
}
```

**Output:**
```text
Truncated: 9
Rounded: 10
```

### code snipet 3

Konversi antar tipe bilangan bulat (`u8` ke `i32` dan `i32` ke `u8`):

```rust
fn main() {
    let small: u8 = 200;
    let big = small as i32;
    println!("{}", big);

    let large: i32 = 300;
    let tiny = large as u8;
    println!("{}", tiny);
}
```

**Output:**
```text
200
44
```

### code snipet 4

Mengonversi teks (`&str`) ke angka (`i32`) menggunakan `parse()` dan `unwrap()`:

```rust
fn main() {
    let text = "42";
    let number: i32 = text.parse().unwrap();
    println!("{}", number + 8);
}
```

**Output:**
```text
50
```

### code snipet 5

Mengonversi angka ke teks (`String`) menggunakan `to_string()` dan menghitung panjang karakternya:

```rust
fn main() {
    let year = 2025;
    let text = year.to_string();
    println!("{} has {} digits", text, text.len());
}
```

**Output:**
```text
2025 has 4 digits
```

## Security and Privacy

Konversi *string* ke angka menggunakan `parse().unwrap()` tanpa penanganan error berisiko membuat aplikasi berhenti mendadak (*panic/crash*) apabila menerima input yang tidak valid dari pengguna atau file eksternal. Selain itu, konversi bilangan bulat dari tipe besar ke tipe kecil (seperti `i32` ke `u8`) dapat menyebabkan perubahan nilai diam-diam (*overflow/wrapping*, misalnya `300` menjadi `44`) yang berpotensi memicu bug logika maupun celah keamanan jika nilai tidak divalidasi terlebih dahulu.

## Technical Summary

Rust menerapkan aturan konversi tipe yang ketat: tidak ada konversi numerik implisit antar tipe seperti `i32` dan `f64`. Developer wajib secara eksplisit menggunakan kata kunci `as` untuk konversi antar tipe numerik, `parse()` (disertai anotasi tipe tujuan) untuk mengubah `&str` menjadi angka, dan `to_string()` untuk mengubah angka menjadi `String`.

## Spesifications

| Dari (`From`) | Ke (`To`) | Cara (`How`) | Contoh |
| :--- | :--- | :--- | :--- |
| `i32` | `f64` | `as` | `total as f64` |
| `f64` | `i32` | `as` (desimal dipotong) | `9.99 as i32` menghasilkan `9` |
| `&str` | `i32` | `parse()` | `let n: i32 = "42".parse().unwrap();` |
| `i32` | `String` | `to_string()` | `42.to_string()` |

## Compability

| Aspek Konversi | Rust | Banyak Bahasa Lain (mis. JS/C) |
| :--- | :--- | :--- |
| Pencampuran `i32` + `f64` | Error (wajib eksplisit dengan `as`) | Sering dikonversi otomatis |
| Konversi `f64` ke `i32` | Memotong desimal tanpa pembulatan | Umumnya memotong desimal |
| Teks ke angka | Metode `parse()` mengembalikan *Result* | Fungsi parsing / lempar *exception* |
| Angka ke teks | Metode `to_string()` menghasilkan `String` | Fungsi konversi atau konkatenasi |

## Reference

- W3Schools. (n.d.). *Rust Type Casting*. Retrieved December 27, 2026, from https://www.w3schools.com/rust/rust_type_casting.php
