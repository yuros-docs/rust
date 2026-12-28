---
date: 2026-12-25 07:00:00+07:00
title: "Rust Test Cases"
group: "Rust"
sorts: 59
terms: "Programing"
owner: "Labib Agus Priambodo"
description: "Guide to understanding and implementing test cases, exact output matching, edge cases, and custom test functions in Rust."
---

## General
Dalam pemecahan masalah pemrograman (khususnya Rust), **test case** (kasus uji) adalah sepasang **input** dan **expected output** (output yang diharapkan). Saat kode dikirim atau dijalankan oleh sistem penilai, program dieksekusi untuk setiap test case, lalu output aktualnya dibandingkan dengan output yang diharapkan.

- **Input**: Nilai atau data yang diberikan ke program melalui standar input atau parameter fungsi.
- **Expected Output**: Hasil cetak yang seharusnya dihasilkan oleh program yang benar.
- **Exact Match**: Output aktual harus sama persis dengan expected output, termasuk huruf besar/kecil, spasi, tanda baca, dan baris baru.
- **Edge Cases**: Nilai input tidak biasa (seperti `0`, bilangan negatif, string kosong, atau angka ekstrem) yang sering memicu bug jika tidak ditangani dengan benar.
- **Custom Test Harness**: Kita dapat membuat fungsi `test()` sendiri di Rust untuk membandingkan output aktual dengan ekspektasi dan mencetak status `PASS` atau `FAIL`.

Pada Rust, operator modulus `%` mengembalikan sisa pembagian dengan tanda mengikuti dividend (pembilang). Sebagai contoh, `-7 % 2` menghasilkan `-1`, bukan `1`, sehingga pengecekan ganjil sebaiknya menggunakan `n % 2 != 0` atau mengecek genap `n % 2 == 0`.

## Attribute
Atribut dan komponen yang terlibat dalam pembuatan serta pengujian test case di Rust:

- **Input**: Data uji yang diberikan (bisa berupa `i32`, `i64`, `&str`, `String`, atau array).
- **Expected Output**: Nilai atau teks acuan yang dibandingkan dengan hasil fungsi.
- **`%` (Modulus Operator)**: Menghitung sisa hasil bagi; pada bilangan negatif di Rust, tandanya mengikuti angka yang dibagi.
- **`String::from()` / `.to_string()`**: Mengubah string literal menjadi objek `String` untuk perbandingan kesetaraan.
- **Operator `==`**: Membandingkan kesamaan nilai/teks secara persis (case-sensitive dan whitespace-sensitive).
- **`if` / `else`**: Percabangan logika untuk menentukan output atau status kelulusan pengujian.
- **`println!()` / `print!()`**: Makro untuk mencetak output ke standar keluaran.
- **`#[test]` (Bawaan Cargo)**: Atribut bawaan Rust untuk pengujian otomatis menggunakan `assert_eq!` (sebagai pelengkap fungsi `test()` manual).

## Example

###  code snipet 1

```rust
fn kategori_suhu(suhu: i32) -> &'static str {
    if suhu >= 30 {
        "Panas"
    } else {
        "Sejuk"
    }
}

fn main() {
    let input = 35;
    let expected = "Panas";
    let output = kategori_suhu(input);
    println!("Input: {}, Output: {}", input, output);
    println!("Status: {}", if output == expected { "PASS" } else { "FAIL" });
}
```

Output:

```text
Input: 35, Output: Panas
Status: PASS
```

###  code snipet 2

```rust
fn status_lulus(nilai: i32) -> &'static str {
    if nilai >= 75 {
        "LULUS"
    } else {
        "TIDAK LULUS"
    }
}

fn main() {
    let output = status_lulus(80);
    let expected = "Lulus"; // Beda huruf kapital
    println!("Output: {}", output);
    println!("Status: {}", if output == expected { "PASS" } else { "FAIL: tidak sama persis" });
}
```

Output:

```text
Output: LULUS
Status: FAIL: tidak sama persis
```

###  code snipet 3

```rust
fn cek_pesan(pesan: &str) -> &'static str {
    if pesan.is_empty() {
        "Kosong"
    } else {
        "Terisi"
    }
}

fn main() {
    println!("{}", cek_pesan(""));
}
```

Output:

```text
Kosong
```

###  code snipet 4

```rust
fn cek_tanda(angka: i32) -> &'static str {
    if angka > 0 {
        "Positif"
    } else if angka < 0 {
        "Negatif"
    } else {
        "Nol"
    }
}

fn main() {
    println!("{}", cek_tanda(0));
    println!("{}", cek_tanda(-12));
}
```

Output:

```text
Nol
Negatif
```

###  code snipet 5

```rust
fn cek_bilangan(n: i32) -> &'static str {
    if n > 0 { "Positif" } else if n < 0 { "Negatif" } else { "Nol" }
}

fn test(input: i32, expected: &str) {
    let output = cek_bilangan(input);
    if output == expected {
        println!("PASS: {} -> {}", input, output);
    } else {
        println!("FAIL: {} (expected {}, got {})", input, expected, output);
    }
}

fn main() {
    test(10, "Positif");
    test(-5, "Negatif");
    test(0, "Nol");
    test(100, "Positif");
    test(-1, "Negatif");
}
```

Output:

```text
PASS: 10 -> Positif
PASS: -5 -> Negatif
PASS: 0 -> Nol
PASS: 100 -> Positif
PASS: -1 -> Negatif
```

## Security and Privacy
- **Validasi Input Pengguna**: Jangan langsung mempercayai input sebagai angka atau ukuran alokasi tanpa validasi; input tidak valid dapat memicu *panic* (`unwrap()`) atau *integer overflow*.
- **Pencegahan DoS (Denial of Service)**: Input berukuran sangat besar atau rekursi/loop tak terbatas dapat menghabiskan memori dan CPU. Batasi ukuran input dan waktu eksekusi pada lingkungan penilai.
- **Kebocoran Informasi Error**: Saat membuat fungsi uji atau penanganan error, hindari mencetak *stack trace* internal atau jalur berkas server ke output publik; cukup tampilkan pesan error yang aman dan informatif.
- **Keamanan Perbandingan String**: Perhatikan normalisasi input (seperti `trim()` dan case folding) bila sistem tidak mengharuskan *exact match*, untuk mencegah input berbahaya lolos validasi.

## Technical Summary
- **Perilaku Modulus Negatif**: Di Rust, `-7 % 2 == -1` dan `-6 % 2 == 0`. Oleh karena itu, cek bilangan genap cukup `n % 2 == 0`, sedangkan cek ganjil yang aman adalah `n % 2 != 0`.
- **Exact Output Matching**: Perbandingan `String` atau `&str` dengan `==` bersifat sensitif terhadap kapitalisasi, spasi, dan karakter baris baru (`\n`).
- **Custom Test Runner**: Fungsi `test(input, expected)` memungkinkan otomatisasi perbandingan banyak kasus uji dalam satu eksekusi `main()`.
- **Panic vs Nilai Balik**: Operasi numerik yang gagal di Rust (seperti *integer overflow* pada mode debug) akan memicu *panic*, bukan menghasilkan `NaN` secara diam-diam seperti JavaScript.
- **Edge Case Umum**: Nilai `0`, bilangan negatif, nilai batas tipe (`i32::MIN`, `i32::MAX`), string kosong `""`, dan karakter non-ASCII perlu diuji secara terpisah.

## Spesifications
- **Bahasa**: Rust (Standard Library).
- **Edition**: Rust 2021 (kompatibel dengan versi stabil modern).
- **Tipe Numerik**: `i32` (rentang -2.147.483.648 hingga 2.147.483.647), `i64`, `usize`.
- **Tipe Teks**: `&str` (string slice) dan `String` (heap-allocated string).
- **Mekanisme Pengujian**:
  - Manual: Fungsi bantuan `test()` dengan `println!`.
  - Bawaan Cargo: Atribut `#[test]` dan makro `assert_eq!`.
- **Format Output**: Teks standar ke `stdout` melalui `println!`.

## Compability

| Aspek / Teknologi | Dukungan di Rust | Perbandingan / Catatan |
|---|---|---|
| Operator `%` pada Bilangan Negatif | Sisa bertanda mengikuti dividend (`-7 % 2 == -1`) | Berbeda dengan Python (`-7 % 2 == 1`); penting untuk edge case ganjil. |
| Exact String Match (`==`) | Didukung penuh | Sama seperti Java/C#; sensitif huruf besar/kecil dan spasi. |
| Fungsi Uji Manual (`test()`) | Didukung penuh | Portabel di semua lingkungan, termasuk W3Schools Try It Yourself. |
| `cargo test` (`#[test]`) | Didukung di proyek Cargo lokal | Tidak selalu tersedia di *online judge* berbasis skrip tunggal. |
| Integer Overflow | Panic (mode debug) / *wrapping* (release) | Lebih aman/ketat dibanding C/C++ yang cenderung *undefined behavior*. |
| Input dari `stdin` | `std::io::stdin().read_line()` | Perlu penanganan `Result` dan `trim()` untuk *newline*. |

## Reference

- W3Schools. (n.d.). *Rust test cases*. W3Schools. https://www.w3schools.com/rust/rust_problem_solving_tests.php
