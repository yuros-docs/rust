---
date: 2026-12-28T12:00:00+07:00
title: "Rust Modules"
group: "Rust"
sorts: 63
terms: "programing"
owner: "Davina Shafa Malika
description: "Mengelompokkan kode Rust dengan modul"
---

## General

Saat program makin besar, jumlah fungsi dan struct ikut bertambah. **Modul** dipakai untuk mengelompokkan kode yang berkaitan di bawah satu nama, mirip menaruh berkas ke dalam folder. Contoh modul bawaan adalah `std::collections`, tempat `HashMap` berada.

### Membuat Modul
Modul dibuat dengan kata kunci `mod`. Fungsi di dalamnya dipanggil dengan `nama_modul::nama_fungsi()`.

```rust
mod sapa {
    pub fn halo() {
        println!("Halo!");
    }
}

fn main() {
    sapa::halo();
}
```

### Privat secara Default
Isi modul bersifat privat. Agar bisa dipakai dari luar modul, tambahkan `pub`. Tanpa `pub`, pemanggilan dari luar menimbulkan error. Fungsi privat cocok untuk kode pembantu.

### Kata Kunci `use`
`use` membawa suatu nama ke dalam cakupan sehingga bisa dipanggil tanpa menulis jalur lengkap.

### Modul Bersarang
Modul dapat berisi modul lain. Setiap tingkat dipisahkan dengan `::`. Fungsi bernama sama boleh ada di modul berbeda.

### Struct di dalam Modul
Beri `pub` pada struct dan pada setiap field yang ingin diakses dari luar. Method yang dipanggil dari luar juga harus `pub`.

### Modul di File Terpisah
Pada proyek Cargo, modul biasanya disimpan di file sendiri, misalnya `src/math.rs`. Baris `mod math;` di `src/main.rs` memuat modul dari file tersebut.

## Attribute

| Informasi | Keterangan |
|---|---|
| Topik | Modul |
| Bahasa | Rust |
| Tingkat | Pemula |
| Prasyarat | Fungsi dan struct |
| Jalur materi | RUST ADVANCED → Rust Modules |

## Example

###  code snipet 1: Modul Kalkulator
```rust
mod kalkulator {
    pub fn tambah(a: i32, b: i32) -> i32 {
        a + b
    }
}

fn main() {
    println!("{}", kalkulator::tambah(7, 5));
}
```

###  code snipet 2: Memakai `use`
```rust
mod konversi {
    pub fn celsius_ke_fahrenheit(c: f64) -> f64 {
        c * 9.0 / 5.0 + 32.0
    }
}

use konversi::celsius_ke_fahrenheit;

fn main() {
    println!("{}", celsius_ke_fahrenheit(30.0));
}
```

###  code snipet 3: Fungsi Pembantu Privat
```rust
mod kasir {
    fn hitung_diskon(total: u32) -> u32 {
        if total >= 100000 { total / 10 } else { 0 }
    }

    pub fn bayar(total: u32) -> u32 {
        total - hitung_diskon(total)
    }
}

fn main() {
    println!("Bayar: {}", kasir::bayar(150000));
}
```

###  code snipet 4: Modul Bersarang
```rust
mod toko {
    pub mod makanan {
        pub fn daftar() {
            println!("Roti, Mie");
        }
    }

    pub mod minuman {
        pub fn daftar() {
            println!("Teh, Kopi");
        }
    }
}

fn main() {
    toko::makanan::daftar();
    toko::minuman::daftar();
}
```

###  code snipet 5: Struct dalam Modul
```rust
mod bank {
    pub struct Rekening {
        saldo: u32,
    }

    impl Rekening {
        pub fn baru() -> Rekening {
            Rekening { saldo: 0 }
        }

        pub fn setor(&mut self, jumlah: u32) {
            self.saldo += jumlah;
        }

        pub fn saldo(&self) -> u32 {
            self.saldo
        }
    }
}

fn main() {
    let mut rekening = bank::Rekening::baru();
    rekening.setor(50000);
    println!("Saldo: {}", rekening.saldo());
}
```

## Security and Privacy

- Sifat privat secara default membatasi akses ke data dan fungsi internal. Beri `pub` hanya pada yang memang perlu.
- Privasi modul diperiksa saat kompilasi. Ini bukan enkripsi atau pengamanan data.

## Technical Summary

- Item privat bisa diakses oleh modul tempatnya dibuat beserta modul turunannya.
- `mod` mendeklarasikan modul, sedangkan `use` hanya mempersingkat jalur.

## Spesifications

- Bahasa: Rust
- Kata kunci: `mod`, `pub`, `use`
- Pemasangan tambahan: tidak perlu library luar

## Compability

| Teknologi | Dukungan | Keterangan |
|---|---|---|
| Compiler `rustc` | Ya | Fitur bawaan bahasa |
| Cargo | Ya | Memudahkan pengelolaan proyek banyak file |
| Struct dan `impl` | Ya | Bisa ditempatkan di dalam modul |
| Library eksternal (crate) | Ya | Isinya diakses lewat jalur modul |

## Reference

- Rust Project. (n.d.). *Defining modules to control scope and privacy*. The Rust programming language. Retrieved December 28, 2026, from https://doc.rust-lang.org/book/ch07-02-defining-modules-to-control-scope-and-privacy.html
- W3Schools. (n.d.). *Rust modules*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_modules.php
