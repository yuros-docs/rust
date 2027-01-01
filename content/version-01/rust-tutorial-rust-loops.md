---
date: 2026-12-29T02:37:00+07:00
title: "Rust Loops"
group: "Rust"
sorts: 19
terms: "programming"
owner: Pajrian Dzaky Ramadhan
description: "pengenalan perulangan di Rust: loop, menghentikan dengan break, dan mengembalikan nilai"
---
## General
Perulangan menjalankan blok kode berulang kali selama syaratnya terpenuhi. Manfaatnya menghemat waktu, mengurangi kesalahan, dan membuat kode mudah dibaca. Misalnya, teks yang ingin dicetak 10 kali tidak perlu ditulis 10 baris.
 
Rust punya tiga jenis perulangan: `loop`, `while`, dan `for`.
 
**`loop`** adalah yang paling sederhana. Ia berjalan selamanya kalau tidak dihentikan. Program yang terjebak seperti ini harus dimatikan dengan `Ctrl + C`. Untuk berhenti, pakai `break`. Biasanya dibantu variabel penghitung: dimulai dari 1, ditambah 1 tiap putaran, lalu berhenti saat mencapai angka tertentu.
 
**Mengembalikan nilai:** `loop` bisa menghasilkan nilai lewat `break nilai`, lalu disimpan ke variabel. Jika hasil loop disimpan ke variabel, harus ada titik koma (`;`) di akhirnya.
 
Materi selanjutnya adalah `while`.
 
## Attribute
| Kata kunci | Fungsi |
|---|---|
| `loop` | Perulangan tanpa syarat |
| `while` | Perulangan selama syarat benar |
| `for` | Perulangan atas rentang atau kumpulan data |
| `break` | Menghentikan perulangan, bisa membawa nilai |
| `mut` | Membuat variabel bisa diubah |
 
## Example
**1. Loop tanpa henti**
```rust
fn main() {
    loop {
        println!("Terus berjalan"); // hentikan dengan Ctrl + C
    }
}
```
**2. Berhenti dengan break**
```rust
fn main() {
    let mut i = 1;
    loop {
        println!("Putaran {}", i);
        if i == 5 {
            break;
        }
        i += 1;
    }
}
```
**3. Mengembalikan nilai**
```rust
fn main() {
    let mut x = 0;
    let hasil = loop {
        x += 10;
        if x >= 50 {
            break x;
        }
    };
    println!("Hasil: {}", hasil);
}
```
**4. Hitung mundur**
```rust
fn main() {
    let mut n = 3;
    loop {
        println!("{}", n);
        n -= 1;
        if n == 0 {
            break;
        }
    }
}
```
**5. Menjumlahkan 1 sampai 10**
```rust
fn main() {
    let (mut i, mut total) = (1, 0);
    loop {
        total += i;
        if i == 10 {
            break;
        }
        i += 1;
    }
    println!("Total: {}", total); // 55
}
```
 
## Security and Privacy
Perulangan tanpa kondisi berhenti dapat membuat program macet dan menghabiskan CPU. Jika jumlah putaran bergantung pada input pengguna, beri batas maksimal.
 
## Technical Summary
`loop` berulang sampai ada `break` (atau cara keluar lain) dan dapat menghasilkan nilai.
 
## Spesifications
Tidak ada spesifikasi teknis khusus di halaman sumber.
 
## Compability
 
| Teknologi | Kompatibilitas |
|---|---|
| Linux | Mendukung |
| Windows | Mendukung |
| macOS | Mendukung |
| WebAssembly | Mendukung |
 
## Reference
 
- W3Schools. (n.d.). *Rust loops*. Retrieved December 29, 2026, from https://www.w3schools.com/rust/rust_loops.php
