---
date: 2026-12-28T09:00:00+07:00
title: "Rust Syntax Code Challenge"
group: "Rust"
sorts: 35
terms: "programing"
owner: "Kaesya Nursyafitri"
description: "Practice basic Rust syntax by displaying text using `println!`"
---
## General
Tantangan ini menguji pemahaman sintaks dasar Rust. Di dalam `main()`, gunakan `println!()` untuk mencetak `Hello, Rust!`. Teks ditulis dalam tanda kutip ganda dan baris diakhiri titik koma.

Kode awal dari W3Schools:
```rust
fn main() {
  // Write your code here
}
```
Jawaban:
```rust
fn main() {
  println!("Hello, Rust!");
}
```
Output:
```text
Hello, Rust!
```
## Attribute
| Atribut | Fungsi |
|---|---|
| `fn` | Mendeklarasikan fungsi |
| `main()` | Fungsi yang pertama kali dijalankan |
| `{ }` | Membungkus isi fungsi |
| `//` | Komentar, tidak dijalankan |
| `println!()` | Mencetak teks lalu pindah baris |
| `print!()` | Mencetak teks tanpa pindah baris |
| `;` | Mengakhiri pernyataan |
## Example
### code snippet 1: Dua baris teks
```rust
fn main() {
  println!("Selamat datang!");
  println!("Saya belajar Rust.");
}
```
Output:
```text
Selamat datang!
Saya belajar Rust.
```
### code snippet 2: print! tanpa baris baru
```rust
fn main() {
  print!("Perpustakaan ");
  print!("Digital");
}
```
Output:
```text
Perpustakaan Digital
```
### code snippet 3: Menyisipkan variabel
```rust
fn main() {
  let judul = "Dasar Katalogisasi";
  println!("Judul buku: {}", judul);
}
```
Output:
```text
Judul buku: Dasar Katalogisasi
```
### code snippet 4: Menghitung angka
```rust
fn main() {
  let dipinjam = 3;
  let dikembalikan = 1;
  println!("Belum kembali: {}", dipinjam - dikembalikan);
}
```
Output:
```text
Belum kembali: 2
```
### code snippet 5: Memanggil fungsi lain
```rust
fn sapa() {
  println!("Halo, pengunjung!");
}
fn main() {
  sapa();
}
```
Output:
```text
Halo, pengunjung!
```
## Security and Privacy
Menampilkan teks tetap tidak berisiko khusus. Namun, jangan mencetak kata sandi atau data pribadi ke layar maupun log.
## Technical Summary
- Tanda `!` menunjukkan bahwa `println!` adalah macro, bukan fungsi biasa.
- Rust membedakan huruf besar dan kecil.
## Spesifications
Rust adalah bahasa yang dikompilasi dan bertipe statis. File kodenya berekstensi `.rs` dan dikompilasi dengan `rustc` atau Cargo.
## Compability
| Teknologi | Keterangan |
|---|---|
| Windows, Linux, macOS | Didukung compiler Rust |
| WebAssembly | Rust dapat dikompilasi ke Wasm |
| C | Dapat berinteraksi melalui FFI |
## Reference
- W3Schools. (n.d.). *Rust syntax code challenge*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_challenges_syntax.php
