---
date: 2026-12-28T18:07:00+07:00
title: "Rust While Loops Code Challenge"
group: "Rust While Loops"
sorts: 41
terms: "programing"
owner: Safarah Nadia Shifa
description: "Hands-on coding challenges and solutions for mastering while loops, mutable counters, break, and continue statements in Rust."
---

## General
Memahami teori perulangan `while` belum lengkap tanpa langsung mencobanya lewat studi kasus. Pada bagian tantangan kode ini, fokus utamanya adalah melatih logika penghentian loop, manipulasi variabel counter yang bersifat mutable (`mut`), serta penggunaan kontrol alur seperti `break` dan `continue` agar tidak terjebak dalam *infinite loop*.

Di Rust, variabel bersifat immutable secara bawaan. Jadi, saat menyelesaikan tantangan `while`, hal pertama yang wajib diperhatikan adalah menambahkan kata kunci `mut` pada variabel penghitung yang nilainya akan berubah di setiap iterasi.

## Attribute
- **Target Latihan**: Mencetak urutan angka, menghitung total penjumlahan, serta menyaring kondisi tertentu di dalam `while`.
- **Kata kunci wajib**: `while`, `let mut`, dan operator penugasan majemuk seperti `+=` atau `-=`.
- **Kontrol alur**: `break` untuk menghentikan loop lebih awal dan `continue` untuk melewati sisa kode di iterasi saat ini.
- **Kesalahan umum**: Lupa menaikkan atau menurunkan counter sehingga kondisi selalu bernilai `true`.

## Example

### code snipet 1
Tantangan 1: Cetak angka dari 1 sampai 5 menggunakan `while`.
```rust
fn main() {
    let mut i = 1;
    while i <= 5 {
        println!("Angka: {}", i);
        i += 1;
    }
}
```

### code snipet 2
Tantangan 2: Hitung mundur dari 3 sampai 1, lalu tampilkan pesan "Mulai!".
```rust
fn main() {
    let mut hitung = 3;
    while hitung > 0 {
        println!("{}", hitung);
        hitung -= 1;
    }
    println!("Mulai!");
}
```

### code snipet 3
Tantangan 3: Jumlahkan semua bilangan genap dari 2 sampai 10.
```rust
fn main() {
    let mut angka = 2;
    let mut total = 0;
    while angka <= 10 {
        total += angka;
        angka += 2;
    }
    println!("Total genap: {}", total);
}
```

### code snipet 4
Tantangan 4: Hentikan loop jika counter mencapai angka 4 menggunakan `break`.
```rust
fn main() {
    let mut x = 1;
    while x <= 10 {
        if x == 4 {
            println!("Berhenti di angka {}", x);
            break;
        }
        println!("Nilai x = {}", x);
        x += 1;
    }
}
```

### code snipet 5
Tantangan 5: Lewati angka 3 saat mencetak 1 sampai 5 menggunakan `continue`.
```rust
fn main() {
    let mut n = 0;
    while n < 5 {
        n += 1;
        if n == 3 {
            continue;
        }
        println!("n = {}", n);
    }
}
```

## Security and Privacy
Dalam konteks Rust, tantangan perulangan juga berkaitan dengan keamanan memori dan integritas aritmatika. Jika sebuah variabel bertipe `u8` atau `i32` dikurangi terus-menerus di dalam `while` tanpa batas yang tepat, pada mode debug Rust akan memicu *panic* karena integer overflow/underflow—ini justru mencegah celah keamanan yang sering terjadi di bahasa lain.

## Technical Summary
Setiap kondisi pada `while` di Rust wajib bertipe `bool` murni. Rust tidak mengizinkan konversi otomatis dari angka (seperti `while 1` atau `while n`). Hal ini membuat struktur kondisi di setiap tantangan kode menjadi lebih eksplisit dan minim ambiguitas.

## Spesifications
- **Bahasa**: Rust (Edition 2021 / 2024)
- **Kompiler**: `rustc` 1.75+
- **Tipe kondisi**: Wajib `bool`
- **Mutabilitas**: Variabel counter harus dideklarasikan dengan `let mut`

## Compability

| Lingkungan | Status Dukungan | Keterangan |
| --- | --- | --- |
| Rust Playground | Didukung penuh | Cocok untuk menguji snippet tantangan |
| Cargo (`cargo run`) | Didukung penuh | Standar proyek Rust lokal |
| Windows / Linux / macOS | Didukung penuh | Cross-platform native binary |

## Reference
- Klabnik, S., & Nichols, C. (n.d.). *Control flow—The Rust programming language*. Retrieved December 28, 2026, from https://doc.rust-lang.org/book/ch03-05-control-flow.html
- W3Schools. (n.d.). *Rust while loops*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_while_loops.php
