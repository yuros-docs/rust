---
date: 2026-12-25T11:00:00+07:00
title: "Rust Data Types"
group: "Rust Tutorial"
sorts: 6
terms: "programing"
owner: Azmia El Fakhira Averus
description: “An explanation of Rust basics, including basic data types (Numbers, char, &str, bool) and explicit type annotations, based on W3Schools.”
---

## General
Rust adalah bahasa pemrograman modern yang dirancang untuk performa, keandalan, dan keamanan—terutama penanganan memori yang aman—pertama kali dibuat oleh Graydon Hoare dan didukung Mozilla dengan rilis stabil 1.0 pada tahun 2015. Berbeda dari bahasa seperti C atau Java yang mewajibkan penulisan tipe di awal, Rust dapat menyimpulkan tipe variabel dari nilai yang diberikan atau menerima anotasi tipe eksplisit. Tipe data dasarnya terbagi menjadi angka (`i32`, `u32`, `f64`, serta variasi bit lain), karakter (`char` dengan kutip tunggal), teks (`&str` dengan kutip ganda), dan boolean (`bool`).

## Attribute
| Atribut / Elemen | Deskripsi |
| :--- | :--- |
| **`i32` / `i8` / `i64`** | Bilangan bulat bertanda (positif, nol, dan negatif) sesuai lebar bit |
| **`u32` / `u8` / `u64`** | Bilangan bulat tak bertanda (*unsigned*, nol dan positif saja) |
| **`f32` / `f64`** | Bilangan desimal (*floating point*), dengan `f64` sebagai *default* desimal |
| **`char`** | Satu karakter dalam tanda kutip tunggal (contoh: `'B'`) |
| **`&str`** | Rangkaian karakter/teks dalam tanda kutip ganda (contoh: `"John"`) |
| **`bool`** | Nilai logika `true` atau `false` |

## Example

### code snipet 1
```rust
fn main() {
    let year = 2026;
    let rating = 4.8;
    let grade = 'A';
    let active = true;
    let city = "Tangerang Selatan";
    println!("{} {} {} {} {}", year, rating, grade, active, city);
}
```

### code snipet 2
```rust
fn main() {
    let delta_temp: i8 = -12;
    let queue_count: u16 = 420;
    let distance_km: f32 = 12.5;
    println!("{} {} {}", delta_temp, queue_count, distance_km);
}
```

### code snipet 3
```rust
fn main() {
    let initial: char = 'R';
    let label: &str = "Rust";
    println!("{}: {}", initial, label);
}
```

### code snipet 4
```rust
fn main() {
    let is_verified: bool = false;
    println!("Verified: {}", is_verified);
}
```

### code snipet 5
```rust
fn main() {
    let item_code: u32 = 9001;
    let discount: f64 = 0.15;
    let in_stock = true;
    println!("Kode {} diskon {} stok {}", item_code, discount, in_stock);
}
```

## Security and Privacy
- Pengecekan akses memori oleh kompiler mencegah *crash*, *memory leak*, dan perilaku memori tidak aman yang sering terjadi pada manajemen manual di C/C++.
- Batas rentang tipe numerik dan *type safety* mencegah nilai di luar kapasitas lolos tanpa terdeteksi saat kompilasi.

## Technical Summary
- Inferensi tipe otomatis memakai `i32` untuk bilangan bulat dan `f64` untuk desimal bila anotasi tidak ditulis.
- Nilai di luar kapasitas tipe (seperti `u8` melebihi rentangnya) memicu *compile error* alih-alih korpsi diam-diam.
- Tipe indeks dan ukuran memori menggunakan `usize` sesuai arsitektur target.

## Spesifications
- Bahasa: Rust (rilis stabil 1.0 tahun 2015).
- Rentang contoh tipe: `i8` (-128 s.d. 127), `u8` (0 s.d. 255), `i32`, `u32`, `i64`, `u64`, `f32`, `f64`.
- Tipe tambahan: `i16`, `u16`, `i128`, `u128`, `usize`.

## Compability
- Sintaksnya memiliki kesamaan dengan  C/C++/Java/C# sehingga relatif mudah dipelajari.
- Cocok untuk *web server*, *game*, sistem operasi, dan kebutuhan komputasi berkinerja tinggi.

## Reference
- W3Schools. (n.d.). Rust data types. W3Schools. [https://www.w3schools.com/rust/rust_data_types.php]
