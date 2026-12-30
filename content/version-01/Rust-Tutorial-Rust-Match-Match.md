---
date: 2026-12-28T08:00:00+07:00
title: "Rust Match"
group: "rust"
sorts: 21
terms: "programing"
owner: 
- "Andini Aida Ramadhani"
description: "A guide to using the match expression in Rust for safe and exhaustive pattern matching, complete with basic syntax and practical examples."
---

## General

Dalam bahasa pemrograman Rust, konstruksi **`match`** berfungsi untuk memilih satu blok kode yang akan dijalankan dari sekian banyak pilihan berdasarkan kecocokan nilai suatu variabel. Cara ini jauh lebih ringkas dan rapi dibandingkan menuliskan rangkaian pernyataan `if...else` yang panjang.

Struktur dasar pencocokan nilai pada Rust menggunakan sintaks seperti berikut:

```rust
let num = 2;
match num {
    1 => println!("One"),
    2 => println!("Two"),
    _ => println!("Other"),
}
```

## Attribute

Beberapa aturan dan fitur utama dalam penggunaan `match` di Rust meliputi:

1. **Pola Cabang (`=>`) dan Wildcard (`_`):** Variabel di dalam `match` dievaluasi satu kali, lalu dicocokkan berurutan dengan setiap cabang yang diawali nilai pola dan tanda `=>`. Simbol garis bawah `_` dipakai pada cabang terakhir sebagai penampung default jika tidak ada pola yang cocok.
2. **Mencocokkan Beberapa Nilai (`|`):** Operator pipa `|` digunakan untuk menggabungkan beberapa nilai sekaligus ke dalam satu cabang perintah (misalnya `6 | 7 => println!("Weekend")`).
3. **Mencocokkan Rentang Nilai (`..=`):** Operator `..=` memungkinkan pencocokan rentang angka secara inklusif dari batas awal hingga batas akhir (misalnya `13..=19`).
4. **Mengembalikan Nilai ke Variabel:** Karena `match` merupakan ekspresi, hasilnya dapat disimpan langsung ke variabel dengan syarat seluruh cabangnya mengembalikan tipe data yang seragam.

## Example

Berikut adalah lima contoh penerapan ekspresi `match` dalam bahasa Rust beserta hasil keluarannya:

### code snipet 1

```rust
fn main() {
    let hari = 4;
    match hari {
        1 => println!("Senin"),
        2 => println!("Selasa"),
        3 => println!("Rabu"),
        4 => println!("Kamis"),
        5 => println!("Jumat"),
        6 => println!("Sabtu"),
        7 => println!("Minggu"),
        _ => println!("Nomor hari tidak valid"),
    }
}
```

**Output:**
```text
Kamis
```

### code snipet 2

```rust
fn main() {
    let hari = 6;
    match hari {
        1 | 2 | 3 | 4 | 5 => println!("Hari kerja"),
        6 | 7 => println!("Akhir pekan"),
        _ => println!("Tidak valid"),
    }
}
```

**Output:**
```text
Akhir pekan
```

### code snipet 3

```rust
fn main() {
    let kode = 200;
    let status = match kode {
        200 => "OK",
        404 => "Tidak Ditemukan",
        500 => "Kesalahan Server",
        _ => "Status Lainnya",
    };
    println!("Status HTTP: {}", status);
}
```

**Output:**
```text
Status HTTP: OK
```

### code snipet 4

```rust
fn main() {
    let nilai = 85;
    match nilai {
        80..=100 => println!("Predikat A"),
        70..=79 => println!("Predikat B"),
        60..=69 => println!("Predikat C"),
        _ => println!("Perlu perbaikan"),
    }
}
```

**Output:**
```text
Predikat A
```

### code snipet 5

```rust
fn main() {
    let buah = vec!["apel", "pisang", "ceri"];
    match buah.get(1) {
        Some(nama) => println!("Buah ditemukan: {}", nama),
        None => println!("Indeks tidak tersedia"),
    }
}
```

**Output:**
```text
Buah ditemukan: pisang
```

## Security and Privacy

Ekspresi `match` memperkuat keamanan aplikasi Rust karena kompilator mewajibkan pemeriksaan **exhaustiveness** (seluruh kemungkinan nilai wajib ditangani). Aturan ini mencegah pengembang melewatkan kondisi galat (`Err`) atau data kosong (`None`) yang sering memicu aplikasi berhenti mendadak saat runtime. Selain itu, Rust tidak memiliki perilaku *fall-through* otomatis seperti `switch` di bahasa C, sehingga risiko eksekusi cabang yang tidak disengaja dapat dihindari.

## Technical Summary

Pada tahap kompilasi, kompilator Rust (`rustc`) memverifikasi kelengkapan seluruh pola `match` dan memberi peringatan apabila ada cabang yang tidak pernah tercapai. Kode `match` kemudian diturunkan menjadi representasi tingkat menengah (MIR) dan dioptimalkan oleh **LLVM** menjadi tabel lompatan (*jump table*) atau pohon pencarian biner agar eksekusi pencocokan berlangsung cepat.

## Spesifications

* **Bahasa Pemrograman:** Rust (Edition 2015, 2018, 2021, 2024)
* **Kategori Konstruksi:** Control Flow Expression & Pattern Matching
* **Evaluasi Cabang:** Berurutan dari atas ke bawah, berhenti pada kecocokan pertama
* **Tipe Kembalian:** Semua cabang wajib memiliki tipe data yang sama

## Compability

* **Linux (x86_64, ARM64):** Didukung penuh sejak Rust versi 1.0 melalui toolchain `rustc`.
* **Windows (MSVC & GNU):** Didukung penuh dengan kompilasi native LLVM.
* **macOS (Intel & Apple Silicon):** Didukung penuh di seluruh rilis Rust.
* **WebAssembly (`wasm32`):** Didukung penuh untuk dikompilasi ke modul web WASM.

## Reference

- Klabnik, S., & Nichols, C. (2023). *The match Control Flow Construct*. Rust Official Documentation. https://rust-lang.org
- Refsnes Data. (2024). *Rust Match*. W3Schools. https://w3schools.com
