---
date: 2026-12-26T12:44:00+07:00
title: "Rust Recursion"
group: "Rust"
sorts: 28
terms: "programing"
owner: Amelia Rizkitha Lathifah
description: "Documentation and paraphrased explanation of Rust recursion, including halting conditions, returning values, stack overflow prevention, and 5 custom code examples."
---

## General

**Recursion (Rekursi)** adalah teknik dalam bahasa pemrograman Rust di mana sebuah fungsi memanggil dirinya sendiri untuk menyelesaikan suatu masalah. Teknik ini sangat berguna untuk permasalahan yang dapat dipecah menjadi salinan masalah yang lebih kecil dan serupa—misalnya struktur folder di dalam folder, perhitungan matematis bertingkat, atau penelusuran pohon data (*tree*).

Setiap fungsi rekursif wajib memiliki **halting condition** (kondisi berhenti / *base case*), yaitu kondisi yang menghentikan pemanggilan diri sendiri. Tanpa kondisi berhenti yang tepat, fungsi akan berjalan terus-menerus hingga memori habis dan menyebabkan error **stack overflow**.

## Attribute

- `fn name(param: Type) -> ReturnType` : Mendefinisikan fungsi di Rust beserta tipe parameter dan tipe nilai kembaliannya.
- **Halting Condition** : Kondisi `if`/`else` yang menghentikan pemanggilan rekursif agar tidak terjadi *infinite recursion*.
- **Implicit Return** : Di Rust, baris terakhir di dalam blok `if` atau `else` tanpa titik koma (`;`) otomatis menjadi nilai kembalian fungsi.
- `u64` : Tipe data *unsigned integer* 64-bit yang direkomendasikan untuk hasil rekursi yang nilainya cepat membesar (seperti faktorial atau perpangkatan).
- **Stack Overflow** : Kondisi kegagalan program akibat terlalu banyak pemanggilan fungsi bersarang yang memenuhi memori *call stack*.

## Example

Berikut adalah 5 contoh kode orisinal implementasi **Rust Recursion** di luar contoh bawaan W3Schools (*countdown 5 Liftoff!*, *sum(10)*, dan *factorial(5)*).

#### code snipet 1 — Hitung Mundur Waktu Istirahat
```rust
fn istirahat(menit: i32) {
    if menit > 0 {
        println!("Sisa waktu istirahat: {} menit", menit);
        istirahat(menit - 1);
    } else {
        println!("Waktu istirahat selesai, kembali belajar!");
    }
}

fn main() {
    istirahat(3);
}
```

#### code snipet 2 — Menghitung Pangkat ($a^b$)
```rust
fn pangkat(basis: u64, eksponen: u32) -> u64 {
    if eksponen > 0 {
        basis * pangkat(basis, eksponen - 1)
    } else {
        1
    }
}

fn main() {
    println!("2 pangkat 5 = {}", pangkat(2, 5)); // 32
}
```

#### code snipet 3 — Menghitung Deret Fibonacci
```rust
fn fibonacci(n: u32) -> u32 {
    if n <= 1 {
        n
    } else {
        fibonacci(n - 1) + fibonacci(n - 2)
    }
}

fn main() {
    println!("Fibonacci ke-6 = {}", fibonacci(6)); // 8
}
```

#### code snipet 4 — Menghitung Jumlah Digit Suatu Bilangan
```rust
fn jumlah_digit(angka: u32) -> u32 {
    if angka < 10 {
        1
    } else {
        1 + jumlah_digit(angka / 10)
    }
}

fn main() {
    println!("Jumlah digit 4829 = {}", jumlah_digit(4829)); // 4
}
```

#### code snipet 5 — Menjumlahkan Elemen pada Slice Array
```rust
fn total_nilai(data: &[i32]) -> i32 {
    if data.is_empty() {
        0
    } else {
        data[0] + total_nilai(&data[1..])
    }
}

fn main() {
    let skor = [80, 90, 75, 85];
    println!("Total skor = {}", total_nilai(&skor)); // 330
}
```

## Security and Privacy

Pastikan setiap fungsi rekursif selalu memiliki *halting condition* yang pasti tercapai untuk mencegah *stack overflow*. Pada aplikasi produksi yang memproses input dari pengguna, batasi kedalaman rekursi (*recursion depth*) agar tidak dapat dieksploitasi untuk menyebabkan *Denial of Service (DoS)*.

## Technical Summary

- Rekursi dan perulangan (*loop*) sering kali bisa menyelesaikan masalah yang sama. Untuk perhitungan sederhana, *loop* biasanya lebih mudah dibaca dan hemat memori.
- Gunakan rekursi saat masalah secara alami terbagi menjadi sub-masalah serupa (seperti struktur pohon atau direktori bersarang).
- Gunakan tipe data lebih besar seperti `u64` bila nilai hasil rekursi tumbuh secara eksponensial.

## Spesifications

- **Bahasa:** Rust
- **Konsep Utama:** Self-calling function, Base case (*Halting Condition*), Call stack

## Compability

| Compiler / Target | Status Kompatibilitas |
| :--- | :--- |
| `rustc` (Windows / Linux / macOS) | Didukung penuh |
| WebAssembly (`wasm32-unknown-unknown`) | Didukung penuh |

## Reference

- W3Schools. (n.d.). *Rust Recursion*. W3Schools Online Web Tutorials. https://www.w3schools.com/rust/rust_functions_recursion.php
- The Rust Programming Language. (n.d.). *Functions*. https://doc.rust-lang.org/book/ch03-03-how-functions-work.html
