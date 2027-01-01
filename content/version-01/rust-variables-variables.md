---
date: 2026-12-29T08:56:00+07:00
title: "Rust Variables"
group: "rust"
sorts: 1
terms: "programing"
owner: Rizziq Akbar
description: "Documentation for Rust variables using the let keyword, format string placeholders ({}), positional argument ordering, and common ordering mistakes."
---

## General
Variabel di Rust berfungsi sebagai wadah penyimpanan nilai data dan dideklarasikan menggunakan kata kunci `let`. Untuk menampilkan nilai variabel di dalam makro `println!()`, Rust menggunakan *placeholder* `{}` yang diisi secara berurutan sesuai argumen yang diberikan, sehingga urutan argumen sangat menentukan hasil keluaran.

## Attribute

| Atribut / Elemen | Jenis | Deskripsi |
| :--- | :--- | :--- |
| `let` | Keyword | Mendeklarasikan variabel (secara bawaan *immutable*). |
| `name` | Variable | Contoh variabel bertipe *string slice* (`&str`). |
| `age` | Variable | Contoh variabel numerik (`i32` secara *default*). |
| `{}` | Placeholder | Penanda posisi interpolasi nilai di dalam string format `println!()`. |
| `println!()` | Macro | Mencetak string berformat ke keluaran standar. |

## Example

### 1. Deklarasi Variabel dan Satu Placeholder
Menyimpan nama ke variabel `name` lalu menampilkannya lewat `{}`.

```rust
fn main() {
    let name = "John";
    println!("My first name is: {}", name); // My first name is: John
}
```

### 2. Menggunakan Banyak Placeholder Secara Berurutan
Mengisi beberapa `{}` sesuai urutan argumen `name` dan `age`.

```rust
fn main() {
    let name = "John";
    let age = 30;
    println!("{} is {} years old.", name, age); // John is 30 years old.
}
```

### 3. Dampak Kesalahan Urutan Argumen
Menukar posisi argumen mengubah makna keluaran teks.

```rust
fn main() {
    let name = "John";
    let age = 30;
    println!("{} is {} years old.", age, name); // 30 is John years old.
}
```

### 4. Menggunakan Named Arguments di `println!()`
Mengurangi risiko salah urutan dengan menamai argumen format.

```rust
fn main() {
    let name = "John";
    let age = 30;
    println!("{name} is {age} years old."); // John is 30 years old.
}
```

### 5. Mutabilitas Eksplisit dengan `mut`
Memperbarui nilai variabel setelah deklarasi awal.

```rust
fn main() {
    let mut age = 30;
    age += 1;
    println!("Updated age: {}", age); // Updated age: 31
}
```

## Security and Privacy
Hindari menyisipkan data sensitif (seperti kredensial, token, atau PII) ke dalam `println!()` yang mengarah ke log bersama, dan pastikan argumen format tidak berasal dari string format tak-terpercaya.

## Technical Summary
`let` mengikat nilai ke nama variabel pada *stack frame* aktif, sedangkan `println!()` memeriksa kecocokan jumlah dan tipe *placeholder* `{}` saat kompilasi.

## Spesifications
Bahasa Rust (`let`, `mut`, `std::fmt`, dan makro `std::println!`).

## Compability

| Teknologi / Target | Status Kompatibilitas | Catatan |
| :--- | :--- | :--- |
| `rustc` / Cargo (Linux, macOS, Windows) | Didukung penuh | Standar *toolchain* resmi Rust. |
| WebAssembly (`wasm32`) | Didukung penuh | Kompatibel dengan target `std` yang mendukung output. |
| Embedded / `no_std` | Terbatas | `println!()` bergantung pada `std`; gunakan alternatif `defmt`/UART. |

## Reference
- W3Schools. (n.d.). *Rust Variables*. Retrieved December 29, 2026, from https://www.w3schools.com/rust/rust_variables.php
- The Rust Team. (n.d.). *Variables and Mutability — The Rust Programming Language*. Retrieved December 29, 2026, from https://doc.rust-lang.org/book/ch03-01-variables-and-mutability.html
