---
date: 2026-12-26T09:00:00+07:00
title: "Rust Strings"
group: "rust"
sorts: 33
terms: "programing"
owner: Nayla Farah Nursetyowati 
description: "penjelasan dan contoh penggunaan string pada Rust"
---

## General

String dipakai untuk menyimpan teks. Rust memiliki dua tipe utama yaitu: `&str` sebagai pinjaman (*reference*) ke data teks, dan `String` yang memiliki datanya sendiri serta dapat bertambah panjang.

## Attribute

| Atribut | Fungsi |
|---|---|
| `&str` | *String slice*, tampilan baca ke teks |
| `String` | Teks yang dimiliki dan dapat diubah |
| `to_string()`, `String::from()` | Membuat `String` |
| `push_str()` | Menambahkan teks |
| `push()` | Menambahkan satu `char` |
| `format!`, `+` | Menggabungkan string |
| `len()` | Panjang dalam byte |

## Example

Semua contoh dikompilasi dan dijalankan dengan rustc 1.75.0 (edisi 2021).

###  code snipet 1

**Dua tipe string: `&str` dan `String`**

string menyimpan teks dan ditulis di antara tanda kutip ganda. `&str` (*string slice*) biasanya dipakai untuk teks tetap, sedangkan `String` untuk teks yang dapat berubah.

```rust
fn main() {
    let tetap: &str = "Hello";
    let dinamis: String = String::from("Halo Rust");

    println!("{}", tetap);
    println!("{}", dinamis);
}
```

Output:

```text
Hello
Halo Rust
```

###  code snipet 2

**Membuat `String`**

Teks literal dapat diubah menjadi `String` dengan `to_string()` atau `String::from()`. Hasilnya sama, jadi pilih sesuai selera.

```rust
fn main() {
    let text1 = "Hello World".to_string();
    let text2 = String::from("Hello World");

    println!("{}", text1);
    println!("{}", text2);
    println!("Sama? {}", text1 == text2);
}
```

Output:

```text
Hello World
Hello World
Sama? true
```

###  code snipet 3

**Mengubah `String`: `push_str()` dan `push()`**

 `String` bisa diubah jika dideklarasikan dengan `mut`. `push_str()` menambahkan teks, sedangkan `push()` menambahkan satu karakter (ditulis dengan kutip tunggal).

```rust
fn main() {
    let mut greeting = String::from("Hello");
    greeting.push_str(" World");
    println!("{}", greeting);

    greeting.push('!');
    println!("{}", greeting);
}
```

Output:

```text
Hello World
Hello World!
```

###  code snipet 4

**Menggabungkan string: `format!` dan `+`**

 `format!` menggabungkan banyak teks dengan rapi. Operator `+` juga bisa, tetapi sisi kanannya harus berupa `&str`, dan `String` di sisi kiri berpindah kepemilikan (*move*) sehingga tidak bisa dipakai lagi.

```rust
fn main() {
    let s1 = String::from("Hello");
    let s2 = String::from("World!");

    let hasil1 = format!("{} {}", s1, s2);
    println!("{}", hasil1);

    let hasil2 = s1 + " " + &s2; // s1 tidak bisa dipakai lagi
    println!("{}", hasil2);
}
```

Output:

```text
Hello World!
Hello World!
```

###  code snipet 5

**Panjang string: `len()`**

 `len()` untuk menghitung jumlah byte, bukan jumlah huruf. Huruf seperti `é` memakai 2 byte. Untuk menghitung karakter (*Unicode scalar value*) dapat dipakai `chars().count()`.

```rust
fn main() {
    let name = String::from("John");
    println!("{} -> byte: {}", name, name.len());

    let kafe = String::from("Café");
    println!("{} -> byte: {}, karakter: {}", kafe, kafe.len(), kafe.chars().count());
}
```

Output:

```text
John -> byte: 4
Café -> byte: 5, karakter: 4
```

## Security and Privacy

- Rust mencegah banyak kesalahan memori, tetapi tidak otomatis memvalidasi isi teks dari pengguna.
- Jangan menyusun query SQL atau perintah shell dengan menggabungkan input pengguna melalui `format!`. Gunakan parameter terpisah.
- Jangan mencetak kata sandi, token, atau data pribadi ke log.
- Memotong string berdasarkan indeks byte di tengah karakter menyebabkan program *panic*. Gunakan `get()` atau `chars()`.

## Technical Summary

- `String` dan `&str` sama-sama berenkode UTF-8.
- `String` adalah pembungkus `Vec<u8>` dan datanya disimpan di *heap*.
- `String` tidak dapat diindeks dengan `s[0]`.

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Rust |
| Encoding | UTF-8 |
| `&str` | Tipe bawaan bahasa (`str` yang dipinjam) |
| `String` | Disediakan *standard library* |
| Versi pengujian | rustc 1.75.0, edisi 2021 |

## Compability

| Bahasa | Tipe string utama | Dapat diubah | Arti panjang string |
|---|---|---|---|
| Rust | `String`, `&str` | `String` dengan `mut` | Byte UTF-8 |
| Java | `String` | Tidak (pakai `StringBuilder`) | Unit kode UTF-16 |
| Kotlin (JVM) | `String` | Tidak (pakai `StringBuilder`) | Unit kode UTF-16 |
| JavaScript | `string` | Tidak | Unit kode UTF-16 |
| Python 3 | `str` | Tidak | *Code point* |
| C++ | `std::string` | Ya | Byte (`char`) |

## Reference

- Klabnik, S., Nichols, C., & Krycho, C. (n.d.). Storing UTF-8 encoded text with strings. In *The Rust programming language*. https://doc.rust-lang.org/book/ch08-02-strings.html
- W3Schools. (n.d.). *Rust strings*. https://www.w3schools.com/rust/rust_strings.php
