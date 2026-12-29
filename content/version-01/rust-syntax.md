---
date: 2026-12-29T08:54:00+07:00
title: "Rust Syntax"
group: "rust"
sorts: 1
terms: "programing"
owner: Rizziq Akbar
description: "Documentation for Rust syntax fundamentals, including the fn main() entry point, the println!() macro, semicolons, whitespace handling, and the main function keyword exercise."
---

## General
Sintaks dasar Rust dimulai dari fungsi `fn main()` sebagai titik masuk utama program, dengan blok kode di dalam kurung kurawal `{}` yang dijalankan saat program dieksekusi. Di dalamnya, `println!()` adalah makro (ditandai tanda seru `!`) untuk mencetak teks ke layar, dan pernyataan diakhiri titik koma (`;`). Kompiler Rust mengabaikan spasi kosong berlebih, sehingga kode bisa ditulis ringkas dalam satu baris, namun pemisahan baris dan indentasi tetap dianjurkan demi keterbacaan.

Untuk latihan (*Drag and drop the keyword that starts the main function*), kata kunci yang tepat adalah `fn`.

## Attribute

| Atribut / Elemen | Jenis | Deskripsi |
| :--- | :--- | :--- |
| `fn` | Keyword | Mendeklarasikan fungsi di Rust (dipakai pada `fn main()`). |
| `main()` | Function | Titik awal eksekusi program biner Rust. |
| `{}` | Delimiter | Membatasi blok kode yang dijalankan di dalam fungsi. |
| `println!()` | Macro | Makro standar untuk mencetak keluaran berformat ke layar. |
| `;` | Punctuation | Menandai akhir pernyataan (*statement*). |

## Example

### 1. Program Hello World Dasar
Struktur minimal Rust dengan `fn main()` dan makro `println!()`.

```rust
fn main() {
    println!("Hello World!");
}
```

### 2. Penulisan Ringkas Tanpa Spasi Berlebih
Menunjukkan bahwa kompiler Rust mengabaikan *whitespace* tambahan.

```rust
fn main(){println!("Hello World!");}
```

### 3. Interpolasi Nilai dengan `println!()`
Mencetak nilai variabel ke terminal menggunakan *placeholder* `{}`.

```rust
fn main() {
    let language = "Rust";
    println!("Belajar {language}!");
}
```

### 4. Memisahkan Pencetakan ke Fungsi Pembantu
Menyusun beberapa pernyataan di dalam fungsi terpisah yang dipanggil dari `main()`.

```rust
fn greet(name: &str) {
    println!("Halo, {name}!");
}

fn main() {
    greet("Rizziq");
}
```

### 5. Beberapa Baris Output dengan Urutan Terjaga
Menampilkan beberapa pesan berurutan di dalam blok `main()`.

```rust
fn main() {
    println!("Baris 1");
    println!("Baris 2");
    println!("Baris 3");
}
```

## Security and Privacy
Hindari mencetak data sensitif (seperti kredensial, token, atau informasi pribadi pengguna) lewat `println!()` ke *stdout* atau log yang dapat diakses pihak lain, serta pastikan string format tidak berasal dari input mentah yang tidak tervalidasi.

## Technical Summary
`fn main()` dikompilasi sebagai simbol entri biner, sedangkan `println!()` diekspansi pada waktu kompilasi menjadi pemanggilan fungsi pemformatan standar Rust tanpa *overhead* refleksi saat *runtime*.

## Spesifications
Bahasa Rust (`fn`, blok `{}`, titik koma `;`, dan makro `std::println!`).

## Compability

| Teknologi / Target | Status Kompatibilitas | Catatan |
| :--- | :--- | :--- |
| `rustc` / Cargo (Linux, macOS, Windows) | Didukung penuh | Standar *toolchain* resmi Rust. |
| WebAssembly (`wasm32`) | Didukung penuh | Memerlukan target output yang sesuai untuk *stdout*. |
| Embedded / `no_std` | Terbatas | `println!()` bergantung pada pustaka standar (`std`). |

## Reference
- W3Schools. (n.d.). *Rust Syntax*. Retrieved December 29, 2026, from https://www.w3schools.com/rust/rust_syntax.php
- The Rust Team. (n.d.). *Hello, World! — The Rust Programming Language*. Retrieved December 29, 2026, from https://doc.rust-lang.org/book/ch01-02-hello-world.html
