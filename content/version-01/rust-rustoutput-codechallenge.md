---
date: 2026-12-27 23:01:00 +0700
title: Rust Output Code Challenge
group: Rust Tutorial
sorts: 25
terms: programing
owner: Salma Talitha Hidayat
description: The challenge of printing text across one or more lines in Rust
---

## General

### Tantangan: Mencetak pada Satu Baris atau Lebih

Tantangan ini melatih pemakaian `println!()` dan `print!()` untuk menampilkan teks di Rust.

### Instruksi

Di dalam `main()`, selesaikan langkah berikut:

1. Gunakan `println!()` untuk mencetak `Hello World!`
2. Gunakan `print!()` untuk mencetak `I am learning ` (dengan spasi di akhir)
3. Gunakan `print!()` untuk mencetak `Rust!` yang diikuti karakter baris baru `\n`

### Hasil Output

```text
Hello World!
I am learning Rust!
```

## Attribute

| Atribut | Keterangan |
|---|---|
| `println!()` | Mencetak teks lalu pindah ke baris baru |
| `print!()` | Mencetak teks tanpa pindah baris |
| `\n` | Karakter untuk membuat baris baru |

## Example

### code snipet 1

Jawaban tantangan.

```rust
fn main() {
    println!("Hello World!");
    print!("I am learning ");
    print!("Rust!\n");
}
```

### code snipet 2

Mencetak dua baris dengan `println!()`.

```rust
fn main() {
    println!("Hello World!");
    println!("I am learning Rust!");
}
```

### code snipet 3

Menggabungkan teks pada satu baris.

```rust
fn main() {
    print!("Hello ");
    print!("World!");
}
```

### code snipet 4

Membuat dua baris dengan satu perintah.

```rust
fn main() {
    print!("Hello World!\nI am learning Rust!\n");
}
```

### code snipet 5

Menampilkan isi variabel.

```rust
fn main() {
    let bahasa = "Rust";
    println!("I am learning {}!", bahasa);
}
```

## Security and Privacy

Materi ini tidak berdampak langsung pada keamanan dan privasi. Secara umum, hindari mencetak data rahasia seperti password ke layar.

## Technical Summary

`println!()` dan `print!()` adalah makro Rust untuk menampilkan teks. Bedanya, `println!()` menambahkan baris baru di akhir.

## Spesifications

Materi ini tidak memiliki spesifikasi teknis khusus.

## Compability

| Teknologi | Kompatibilitas |
|---|---|
| Windows, Linux, macOS | Kode dapat dikompilasi dan dijalankan |
| Cargo | Kode dapat dijalankan dengan `cargo run` |
| rustc | Kode dapat dikompilasi langsung |

## Reference

- W3Schools. (n.d.). *Rust output code challenge*. https://www.w3schools.com/rust/rust_challenges_output.php
