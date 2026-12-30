---
date: 2026-12-28T19:00:00+07:00
title: "rust for loop"
group: "rust"
sorts: 9
terms: "programming"
owner: "Sinta Nurjannah"
description: "Documentation of for loops, exclusive and inclusive ranges, loops, while loops, and break and continue control in Rust."
---

## General
Perulangan for di `Rust` digunakan bersama kata kunci `in` untuk mengeksekusi blok kode sebanyak jumlah iterasi yang sudah diketahui, dan lebih disarankan daripada `while` ketika batas atau koleksi iterasinya jelas. `Rust` mengelola variabel penghitung secara otomatis tanpa deklarasi maupun penambahan manual, serta menyediakan rentang eksklusif `(..)` dan inklusif `(..=)`. Selain `for`, `Rust` juga memiliki `loop` (perulangan tanpa batas hingga dihentikan) dan `while` (perulangan berbasis kondisi yang dicek sebelum tiap iterasi).

## Attribute
- Bahasa: Rust
- Topik: Control Flow (`for`, `loop`, `while`, `break`, `continue`)
- Tingkat Kesulitan: Pemula
- Status Dokumentasi: Draf / Ringkasan Materi

## Example
Contoh kode sederhana berikut mencakup rentang eksklusif, rentang inklusif, kontrol break/continue, loop, dan while beserta output-nya.

### Contoh 1
```Rust
fn main() {
    for i in 1..5 {
        println!("Sesi {}", i);
    }
}
Output:
```text
Sesi 1
Sesi 2
Sesi 3
Sesi 4
```

### Contoh 2
```Rust
fn main() {
    for hal in 1..=3 {
        println!("Halaman {}", hal);
    }
}
Output:
```text
Halaman 1
Halaman 2
Halaman 3
```

### Contoh 3
```Rust
fn main() {
    for i in 1..=10 {
        if i == 3 {
            continue;
        }
        if i == 5 {
            break;
        }
        println!("{}", i);
    }
}
Output:
```text
1
2
4
```

### Contoh 4
```Rust
fn main() {
    let mut x = 1;
    loop {
        println!("{}", x);
        if x == 3 {
            break;
        }
        x += 1;
    }
}
Output:
```text
1
2
3
```

### Contoh 5
```Rust
fn main() {
    let mut count = 1;
    while count <= 5 {
        println!("{}", count);
        count += 1;
    }
}
Output:
```text
1
2
3
4
5
```

## Security and Privacy
Perulangan pada contoh di atas tidak memproses data sensitif maupun input eksternal sehingga risiko privasinya rendah. Namun, pada `loop` tanpa kondisi berhenti yang jelas, kesalahan logika dapat memicu `infinite loop` yang berdampak pada ketersediaan layanan (Denial of Service/kelelahan sumber daya). Pada kode produksi, pastikan batas iterasi, validasi indeks/rentang, dan mekanisme keluar (break atau kondisi while) selalu terukur.

## Technical Summary
- Rentang `a..b`: Menghasilkan nilai dari `a` sampai `b - 1` (batas atas tidak termasuk).
- Rentang `a..=b`: Menghasilkan nilai dari `a` sampai `b` (batas atas ikut disertakan).
- Kontrol aliran: `continue` melompati sisa isi iterasi saat ini, `break` menghentikan perulangan lebih awal dan pada `loop` dapat mengembalikan nilai.
- Keamanan memori: Iterator `for` membantu menghindari kesalahan *off-by-one* pada pengelolaan penghitung manual.

## Spesifications
- Konstruksi Perulangan: `for ... in`, `loop`, `whileOperator` 
- Rentang: `..` (eksklusif), `..=` (inklusif)
- Kata Kunci Kontrol: `break`, `continue`
- Kompilasi: Memerlukan `rustc` / `cargo` (standar bahasa Rust)

## Compability
| Teknologi | Tingkat Kompatibilitas | Catatan | 
| --- | --- | --- |
| Rust (`rustc` / `cargo`) | Penuh | Fitur inti bahasa (`for`, `loop`, `while`, `..`, `..=`, `break`, `continue`) | 
| `std::ops::Range /RangeInclusive` | Penuh | Kompatibel dengan metode iterator standar seperti `.rev()` dan `.enumerate()` |

## Reference
- The Rust Team. (n.d.). *The Rust programing language: Control flow*. Diakses pada 28 Desember 2026 dari https://doc.rust-lang.org/book/ch03-05-control-flow.html
- W3School. (n.d.). *Rust for loop*. Diakses pada 28 Desember 2026 dari https://www.w3schools.com/rust/rust_loops_for.php
