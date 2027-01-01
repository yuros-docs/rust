---
date: 2026-12-27T11:57:00+07:00
title: "Rust Comments"
group: "Rust"
sorts: 4
terms: "programing"
owner: Aisha Kamila
description: "Documentation on the use of single-line and multi-line comments in the Rust programming language."
---

## General
Komentar (*comments*) dalam bahasa pemrograman Rust digunakan untuk menjelaskan kode sumber sehingga lebih mudah dibaca dan dipahami. Selain itu, komentar juga dapat digunakan untuk mencegah eksekusi baris kode tertentu saat sedang menguji alternatif kode. Secara umum, komentar di Rust dibagi menjadi dua jenis, yaitu komentar satu baris (*single-line comments*) yang diawali dengan `//` dan komentar banyak baris (*multi-line comments*) yang diapit oleh `/*` dan `*/`. Seluruh teks yang berada di dalam komentar akan diabaikan oleh kompiler saat proses kompilasi berlangsung.

## Attribute
Berikut adalah atribut dan sintaks utama terkait komentar di Rust:
- **Single-line Comment (`//`)**: Diawali dengan dua garis miring; semua teks mulai dari `//` hingga akhir baris akan diabaikan oleh kompiler.
- **Multi-line Comment (`/* ... */`)**: Diawali dengan `/*` dan diakhiri dengan `*/`; semua teks di antara kedua simbol tersebut dapat mencakup beberapa baris dan akan diabaikan oleh kompiler.
- **Nested Comments**: Rust mendukung komentar banyak baris yang bersarang (*nested*), yaitu menempatkan blok `/* ... */` di dalam blok `/* ... */` lainnya.
- **Documentation Comments (`///` atau `//!`)**: Sintaks khusus di Rust untuk menghasilkan dokumentasi HTML otomatis menggunakan perintah `cargo doc`.
- **Zero Runtime Overhead**: Karena diabaikan sepenuhnya oleh kompiler, komentar tidak memengaruhi ukuran file biner maupun kecepatan eksekusi program.

## Example

### code snipet 1
**Komentar Satu Baris untuk Menjelaskan Logika Variabel**
```rust
fn main() {
    // Mendeklarasikan variabel umur pengguna
    let age: i32 = 25;
    println!("Umur saat ini: {}", age);
}
```

### code snipet 2
**Komentar di Akhir Baris Kode (*Inline Comment*)**
```rust
fn main() {
    let price = 15000; // Harga satuan dalam Rupiah
    let quantity = 3;  // Jumlah barang yang dibeli
    let total = price * quantity;
    println!("Total bayar: Rp{}", total);
}
```

### code snipet 3
**Komentar Banyak Baris untuk Deskripsi Fungsi**
```rust
fn main() {
    /* Fungsi ini menghitung luas persegi panjang
       dengan mengalikan nilai panjang dan lebar,
       lalu menampilkan hasilnya ke layar. */
    let length = 10;
    let width = 5;
    println!("Luas persegi panjang: {}", length * width);
}
```

### code snipet 4
**Menonaktifkan Kode Sementara Saat Pengujian (*Debugging*)**
```rust
fn main() {
    let status = "Aktif";
    // println!("Status lama: Tidak Aktif");
    /*
    let debug_mode = true;
    println!("Mode debug aktif: {}", debug_mode);
    */
    println!("Status sistem: {}", status);
}
```

### code snipet 5
**Komentar Dokumentasi dan Komentar Bersarang (*Nested*)**
```rust
/// Fungsi utama untuk menjalankan demonstrasi penjumlahan
fn main() {
    /* Blok komentar luar
       /* Komentar di dalam komentar (diizinkan di Rust) */
       akhir dari blok komentar luar */
    let sum = 12 + 8;
    println!("Hasil penjumlahan: {}", sum);
}
```

## Security and Privacy
- **Hindari Menyimpan Informasi Sensitif**: Jangan pernah menuliskan kredensial seperti *API key*, kata sandi (*password*), token akses, atau data pribadi (*Personally Identifiable Information* / PII) di dalam komentar kode, karena kode sumber sering kali disimpan di repositori yang dapat diakses oleh banyak pihak.
- **Pembersihan Kode Saat Kompilasi**: Meskipun komentar dihapus dari file biner hasil kompilasi, informasi rahasia tetap dapat terekspos apabila kode sumber (*source code*) bocor ke publik.
- **Keamanan Pemeliharaan Kode**: Hindari meninggalkan komentar yang menyesatkan atau kode lama yang dikomentari terlalu lama, karena dapat membingungkan pengembang lain dan berpotensi memicu kesalahan logika saat pembaruan sistem.

## Technical Summary
Pada tahap analisis leksikal (*lexical analysis* / *tokenization*), kompiler Rust (`rustc`) mengidentifikasi token komentar (`//` atau `/* ... */`) dan membuangnya sebelum kode masuk ke tahap pembentukan *Abstract Syntax Tree* (AST) serta pembuatan kode mesin (*code generation*). Oleh karena itu, keberadaan maupun panjang komentar tidak menambah alokasi memori atau waktu eksekusi pada aplikasi akhir. Khusus untuk komentar dokumentasi (`///` dan `//!`), kompiler menyimpannya sebagai metadata agar dapat diproses oleh alat `rustdoc`.

## Spesifications
- **Bahasa Pemrograman**: Rust
- **Sintaks Komentar Satu Baris**: `// teks komentar`
- **Sintaks Komentar Banyak Baris**: `/* teks komentar */`
- **Sintaks Komentar Dokumentasi**: `///` (untuk item berikutnya) dan `//!` (untuk modul/item yang menaungi)
- **Dukungan *Nesting***: Ya (untuk blok `/* ... */`)

## Compability

| Teknologi / Alat | Tingkat Kompatibilitas | Keterangan |
| :--- | :--- | :--- |
| **Rust Compiler (`rustc`)** | Penuh (100%) | Mendukung semua jenis komentar di seluruh edisi Rust (2015, 2018, 2021, 2024). |
| **Cargo & `rustdoc`** | Penuh (100%) | Otomatis membaca komentar dokumentasi (`///` dan `//!`) untuk membuat halaman dokumentasi HTML. |
| **IDE (VS Code, RustRover)** | Penuh (100%) | Mendukung pewarnaan sintaks (*syntax highlighting*) dan pintasan komentar otomatis. |
| **C / C++ / Java / JavaScript** | Tinggi | Sintaks `//` dan `/* ... */` identik, tetapi bahasa tersebut umumnya tidak mendukung *nested block comments*. |
| **Python / Bash** | Tidak Kompatibel | Menggunakan karakter `#` untuk komentar satu baris, bukan `//` atau `/* ... */`. |

## Reference
- Klabnik, S., & Nichols, C. (n.d.). *Comments*. The Rust Programming Language. https://doc.rust-lang.org/book/ch03-04-comments.html
- W3Schools. (n.d.). *Rust Comments*. W3Schools Online Web Tutorials. https://www.w3schools.com/rust/rust_comments.php
