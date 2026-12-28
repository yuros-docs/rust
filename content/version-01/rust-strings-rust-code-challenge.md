---
date: 2026-12-24T09:00:00+07:00
title: "Rust Strings Code Challenge"
group: "Rust"
sorts: 31
terms: "programing"
owner: Insan Muliananda Hafiizh
description: "Coding challenge for practicing mutable String manipulation in Rust using String::from(), push_str(), push(), format!(), len(), and println!()."
---

# Rust Strings Code Challenge

## General
Halaman ini berisi tantangan kode untuk melatih penggunaan string yang dapat diubah (`String` dengan `let mut`) pada Rust, termasuk menambah teks dengan `push_str()`, menambah satu karakter dengan `push()`, merangkai informasi dengan makro `format!()`, menghitung panjang dengan `len()`, serta mencetak hasilnya menggunakan `println!()`.

## Attributes
| Komponen / Metode | Pengertian |
|---|---|
| `let mut` | Mendeklarasikan variabel yang nilainya dapat diubah |
| `String::from(...)` | Membuat string baru yang memiliki kepemilikan data (*owned String*) di *heap* |
| `push_str(...)` | Menambahkan potongan teks (tanda kutip ganda) ke akhir `String` |
| `push(...)` | Menambahkan satu karakter tunggal (tanda kutip tunggal) ke akhir `String` |
| `format!(...)` | Merangkai teks dan nilai variabel menjadi `String` baru tanpa mencetaknya langsung |
| `len()` | Mengembalikan panjang string dalam satuan byte |
| `println!(...)` | Mencetak teks ke layar diikuti baris baru |

## Examples

### Challenge: Build a Greeting
Buat `String` yang dapat diubah bernama `greeting` dari `"Hello"` dengan `String::from()`, tambahkan `", John"` dengan `push_str()`, tambahkan karakter `'!'` dengan `push()`, buat variabel `info` menggunakan `format!()`, lalu cetak `info`.

#### Contoh asli
```rust
fn main() {
  let mut greeting = String::from("Hello");
  greeting.push_str(", John");
  greeting.push('!');
  let info = format!("{} has {} characters.", greeting, greeting.len());
  println!("{}", info);
}
```

#### 5 contoh tambahan
**1.**
```rust
fn main() {
  let mut pesan = String::from("Halo");
  pesan.push_str(", Budi");
  pesan.push('!');
  let info = format!("{} memiliki panjang {} byte.", pesan, pesan.len());
  println!("{}", info);
}
```

**2.**
```rust
fn main() {
  let mut sapaan = String::from("Selamat pagi");
  sapaan.push_str(", Siti");
  sapaan.push('!');
  let info = format!("{} memiliki panjang {} byte.", sapaan, sapaan.len());
  println!("{}", info);
}
```

**3.**
```rust
fn main() {
  let mut catatan = String::from("Belajar Rust");
  catatan.push_str(" itu seru");
  catatan.push('!');
  let info = format!("{} memiliki panjang {} byte.", catatan, catatan.len());
  println!("{}", info);
}
```

**4.**
```rust
fn main() {
  let mut kalimat = String::from("Hari ini cerah");
  kalimat.push_str(" sekali");
  kalimat.push('.');
  let info = format!("{} memiliki panjang {} byte.", kalimat, kalimat.len());
  println!("{}", info);
}
```

**5.**
```rust
fn main() {
  let mut judul = String::from("Daftar Tugas");
  judul.push_str(" Hari Ini");
  judul.push('!');
  let info = format!("{} memiliki panjang {} byte.", judul, judul.len());
  println!("{}", info);
}
```

## Security and Privacy
Tidak ada dampak langsung terhadap keamanan atau privasi karena seluruh data hanya diproses di memori lokal dan dicetak ke konsol. Hindari memasukkan data sensitif pengguna atau rahasia aplikasi ke dalam pesan string yang dicetak ke *log* maupun keluaran publik.

## Technical Summary
Penggunaan `String` dengan `push_str()` dan `push()` memungkinkan penambahan teks secara dinamis di *heap*, sementara `format!()` menyusun string terformat tanpa memindahkan kepemilikan (*ownership*) argumen yang dipinjam.

## Specifications
Menggunakan tipe `std::string::String`, metode `push_str`, `push`, `len`, serta makro `format!` dan `println!` pada bahasa pemrograman Rust.

## Compatibility
Kompatibel dengan seluruh versi Rust Edition dan target kompilasi Rust.

## References
W3Schools Rust Strings Code Challenge: https://www.w3schools.com/rust/rust_challenges_strings.php