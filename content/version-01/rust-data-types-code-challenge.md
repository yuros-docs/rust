---
date: 2026-12-27T10:52:00+07:00
title: Rust Data Types - Code Challenge
group: Rust Tutorial
sorts: 8
terms: Programming, rust, data types, integer, float, string, boolean, character
owner: Shofi Naqiyya Zahida
description: Example code of Rust's data types
---
## General
Rust memiliki beberapa tipe data yang digunakan untuk menyimpan berbagai jenis informasi. Setiap tipe data memiliki fungsi yang berbeda, seperti menyimpan bilangan bulat, angka desimal, teks, nilai benar atau salah, dan karakter.

Dalam contoh ini, tipe data Rust diperkenalkan melalui program sederhana menggunakan variabel `let` dan perintah `println!()` untuk menampilkan hasilnya.
## Attribute
### 1. Integer
`i32` digunakan untuk menyimpan bilangan bulat, seperti angka umur atau jumlah benda.
### 2. Float
`f64` digunakan untuk menyimpan angka desimal, seperti berat badan atau nilai pengukuran.
### 3. String
`&str` digunakan untuk menyimpan teks berupa string slice, seperti nama seseorang.
### 4. Boolean
`bool` digunakan untuk menyimpan nilai logika yang hanya memiliki dua kemungkinan, yaitu `true` atau `false`.
### 5. Character
`char` digunakan untuk menyimpan satu karakter Unicode, seperti huruf, angka, atau simbol.
### 6. Variables
`let` digunakan untuk membuat variabel yang menyimpan nilai dengan tipe data tertentu.
### 7. Output
`println!()` digunakan untuk menampilkan nilai variabel atau teks ke layar.
## Example
### Code snippet 1 - Integer
```
fn main() {
    let umur: i32 = 19;
    println!("umur aku: {}", umur);
}
```
Output:
```
umur aku: 19
```
### Code snippet 2 - Float
```
fn main() {
    let berat: f64 = 44.5;
    println!("berat badan aku: {}", berat);
}
```
Output:
```
berat badan aku: 44.5
```
### Code snippet 3 - String
```
fn main() {
    let nama: &str = "naqi";
    println!("nama aku: {}", nama);
}
```
Output:
```
nama aku: naqi
```

### Code snippet 4 - Boolean
```
fn main() {
    let aktif: bool = true;
    println!("status mahasiswa: {}", aktif);
}
```
Output:
```
status mahasiswa: true
```
### Code snippet 5 - Character
```
fn main() {
    let kelas: char = 'E';
    println!("kelas aku: {}", kelas);
}
```
Output:
```
kelas aku: E
```
## Security and Privacy
Penggunaan tipe data dalam Rust perlu diperhatikan agar informasi yang disimpan dan diproses tetap sesuai kebutuhan.
## Technical Summary
Rust menyediakan berbagai tipe data untuk menyimpan informasi, seperti `i32` untuk bilangan bulat, `f64` untuk angka desimal, `&str` untuk teks, `bool` untuk nilai benar atau salah, dan `char` untuk satu karakter. Contoh program menggunakan `let` untuk membuat variabel dan `println!()` untuk menampilkan nilainya.
## Spesifications
- Programming Language: Rust.
- Integer: Menggunakan tipe `i32` untuk menyimpan bilangan bulat.
- Float: Menggunakan tipe `f64` untuk menyimpan angka desimal.
- String: Menggunakan `&str` untuk menyimpan teks berupa string slice.
- Boolean: Menggunakan `bool` dengan nilai `true` atau `false`.
- Character: Menggunakan `char` untuk menyimpan satu karakter Unicode.
- Variables: Menggunakan `let` untuk membuat variabel.
- Output: Menggunakan `println!()` untuk menampilkan informasi ke layar.
## Compability
| Component | Compatibility |
|:---|:---|
| Rust | Mendukung berbagai tipe data seperti integer, float, string slice, boolean, dan character. |
| Rust Compiler (`rustc`) | Digunakan untuk mengompilasi kode Rust agar dapat dijalankan. |
| Cargo | Membantu mengelola proyek dan menjalankan program Rust. |
| Windows | Dapat digunakan untuk mengembangkan dan menjalankan program Rust. |
| Linux | Mendukung proses pengembangan dan eksekusi program Rust. |
| macOS | Dapat digunakan sebagai lingkungan pengembangan Rust. |
| Visual Studio Code | Dapat digunakan untuk menulis kode Rust dengan bantuan ekstensi yang sesuai. |
## Reference
W3schools. (n.d.). _Rust data types (Code challenge)._ [W3schools.](https://www.w3schools.com/rust/rust_challenges_data_types.php)
