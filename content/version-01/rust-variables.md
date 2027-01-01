---
date: 2026-12-28T09:00:00+07:00
title: "Rust Variables"
group: "Rust"
sorts: 39
terms: "programing"
owner: "Kaesya Nursyafitri"
description: "How to create, display, and modify variables in Rust"
---
## General
Variabel adalah wadah untuk menyimpan data, misalnya angka atau teks. Di Rust, variabel dibuat dengan `let`.
### Membuat variabel
```rust
let name = "John";
println!("My first name is: {}", name);
```
Output:
```text
My first name is: John
```
### Placeholder `{}`
```rust
let name = "John";
let age = 30;
println!("{} is {} years old.", name, age);
```
Output:
```text
John is 30 years old.
```
### Urutan nilai
```rust
let name = "John";
let age = 30;
println!("{} is {} years old.", age, name);  // Outputs 30 is John years old
```
Output:
```text
30 is John years old.
```
### Variabel tidak bisa diubah secara bawaan
```rust
let x = 5;
x = 10; // Error
println!("{}", x);
```
Output: gagal dikompilasi.
### Mengubah nilai dengan `mut`
```rust
let mut x = 5;
println!("Before: {}", x);
x = 10;
println!("After: {}", x);
```
Output:
```text
Before: 5
After: 10
```
## Attribute
| Atribut | Fungsi |
|---|---|
| `let` | Membuat variabel |
| `mut` | Membuat variabel bisa diubah |
| `=` | Memberi nilai |
| `{}` | Tempat menampilkan nilai |
| `println!()` | Mencetak teks lalu pindah baris |
## Example
### code snippet 1: Membuat variabel
```rust
fn main() {
  let judul = "Dasar Katalogisasi";
  println!("Judul: {}", judul);
}
```
Output:
```text
Judul: Dasar Katalogisasi
```
### code snippet 2: Placeholder lebih dari satu
```rust
fn main() {
  let nama = "Alya";
  let jumlah = 2;
  println!("{} meminjam {} buku.", nama, jumlah);
}
```
Output:
```text
Alya meminjam 2 buku.
```
### code snippet 3: Urutan nilai terbalik
```rust
fn main() {
  let rak = "A1";
  let jumlah = 20;
  println!("Rak {} berisi {} buku.", jumlah, rak);
}
```
Output:
```text
Rak 20 berisi A1 buku.
```
### code snippet 4: Variabel tidak bisa diubah
```rust
fn main() {
  let kode = 101;
  kode = 102; // Error
  println!("Kode: {}", kode);
}
```
Output: gagal dikompilasi, karena `kode` dibuat tanpa `mut`.
### code snippet 5: Mengubah nilai dengan mut
```rust
fn main() {
  let mut stok = 5;
  println!("Stok awal: {}", stok);
  stok = 4;
  println!("Stok sekarang: {}", stok);
}
```
Output:
```text
Stok awal: 5
Stok sekarang: 4
```
## Security and Privacy
Variabel yang tidak bisa diubah secara bawaan membantu mencegah perubahan nilai tanpa sengaja. Ini tidak mengenkripsi data, jadi jangan mencetak data pribadi ke log.
## Technical Summary
- Rust dapat menebak tipe data dari nilainya.
- `mut` mengizinkan nilai berubah, tetapi tipenya tetap.
## Spesifications
Rust adalah bahasa yang dikompilasi dan bertipe statis, dengan file berekstensi `.rs`.
## Compability
| Teknologi | Keterangan |
|---|---|
| Windows, Linux, macOS | Didukung compiler Rust |
| WebAssembly | Rust dapat dikompilasi ke Wasm |
| C | Dapat berinteraksi melalui FFI |
## References
- W3Schools. (n.d.). *Rust variables*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_variables.php
