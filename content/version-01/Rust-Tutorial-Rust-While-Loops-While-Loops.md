---
date: 2026-12-29T06:05:00+07:00
title: "Rust While Loops"
group: "Rust While Loops"
sorts: 42
terms: "programming"
owner: Safarah Nadia Shifa
description: "An introduction to the syntax, execution flow, and practical usage of conditional while loops in the Rust programming language."
---

## General
Perulangan `while` di Rust digunakan ketika kita ingin mengeksekusi sebuah blok kode berulang kali selama suatu kondisi bernilai benar (`true`). Sebelum setiap putaran dimulai, Rust akan mengevaluasi kondisi tersebut terlebih dahulu. Jika sejak awal kondisinya sudah `false`, maka isi blok `while` tidak akan dijalankan sama sekali.

Pola ini sangat cocok dipakai saat jumlah perulangan belum diketahui pasti di awal—misalnya membaca antrean data sampai habis atau menunggu input pengguna sesuai kriteria tertentu.

## Attribute
- **Sintaks dasar**: `while kondisi { /* kode */ }`, tanpa perlu tanda kurung `()` di sekitar kondisi.
- **Evaluasi awal**: Kondisi diperiksa di bagian atas sebelum masuk ke body loop.
- **Kebutuhan `mut`**: Variabel yang memengaruhi kondisi biasanya harus mutable (`let mut`) agar bisa diperbarui.
- **Keluar lebih awal**: Mendukung kata kunci `break` untuk menghentikan loop seketika dan `continue` untuk melompat ke evaluasi kondisi berikutnya.

## Example

### code snipet 1
Contoh dasar perulangan `while` dengan counter sederhana.
```rust
fn main() {
    let mut count = 1;
    while count <= 5 {
        println!("Count is: {}", count);
        count += 1;
    }
}
```

### code snipet 2
Kondisi yang langsung bernilai `false` sehingga blok tidak dieksekusi.
```rust
fn main() {
    let num = 10;
    while num < 5 {
        println!("Baris ini tidak akan tercetak.");
    }
    println!("Selesai.");
}
```

### code snipet 3
Menghentikan `while` lebih awal menggunakan `break`.
```rust
fn main() {
    let mut num = 1;
    while num <= 10 {
        if num == 6 {
            break;
        }
        println!("Number: {}", num);
        num += 1;
    }
}
```

### code snipet 4
Melewati iterasi tertentu menggunakan `continue`.
```rust
fn main() {
    let mut num = 0;
    while num < 6 {
        num += 1;
        if num % 2 != 0 {
            continue;
        }
        println!("Genap: {}", num);
    }
}
```

### code snipet 5
Menggunakan `while` untuk menelusuri array berdasarkan indeks.
```rust
fn main() {
    let buah = ["apel", "jeruk", "mangga"];
    let mut idx = 0;
    while idx < buah.len() {
        println!("Buah ke-{}: {}", idx + 1, buah[idx]);
        idx += 1;
    }
}
```

## Security and Privacy
Pastikan kondisi berhenti pada `while` selalu tercapai. Pada aplikasi server atau sistem tertanam, *infinite loop* yang tidak disengaja dapat menyebabkan penggunaan CPU melonjak hingga 100% dan mengganggu ketersediaan layanan (Denial of Service internal).

## Technical Summary
Di Rust, ekspresi `while` tidak mengembalikan nilai selain unit type `()`. Jika membutuhkan loop yang mengembalikan nilai hasil melalui `break nilai`, gunakan keyword `loop` sebagai gantinya. Selain itu, Rust menerapkan pemeriksaan batas indeks (bounds checking) saat `while` dipakai untuk mengakses elemen array.

## Spesifications
- **Bahasa**: Rust (Edition 2021 / 2024)
- **Tipe pengembalian**: `()` (unit type)
- **Kondisi**: Ekspresi bertipe `bool`
- **Pola alternatif**: `loop` (tanpa syarat) dan `for` (iterator)

## Compability

| Teknologi / Platform | Status Dukungan | Keterangan |
| --- | --- | --- |
| Windows | Didukung penuh | Tersedia melalui `rustup` MSVC/GNU |
| Linux | Didukung penuh | Standar distribusi toolchain Rust |
| macOS | Didukung penuh | Mendukung arsitektur x86_64 dan ARM64 |
| WebAssembly (WASM) | Didukung penuh | Berjalan efisien di browser |

## Reference
- Klabnik, S., & Nichols, C. (n.d.). *Conditional loops with while—The Rust programming language*. Retrieved December 28, 2026, from https://doc.rust-lang.org/book/ch03-05-control-flow.html#conditional-loops-with-while
- W3Schools. (n.d.). *Rust while loops*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_while_loops.php
