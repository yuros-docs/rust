---
date: 2026-12-29T20:21:00+07:00
title: "Apa Itu Rust?"
group: "Rust"
sorts: 1
terms: "Rust, bahasa pemrograman, memory safety, ownership, borrowing, compiler"
owner: "Maulana Malik Ibrahim"
description: "An introduction to the Rust programming language, covering its characteristics, advantages, basic concepts, and code examples with their outputs."
---

# Apa Itu Rust? (*Introduction to Rust*)

## General

### 1. Pengertian Rust

Rust adalah bahasa pemrograman modern yang dirancang untuk menghasilkan program dengan performa tinggi, penggunaan memori yang efisien, dan keamanan memori (*memory safety*).

Rust awalnya dikembangkan oleh Graydon Hoare dan kemudian mendapat dukungan dari Mozilla. Versi stabil pertamanya, Rust 1.0, dirilis pada tahun 2015.

Rust banyak digunakan untuk mengembangkan berbagai jenis perangkat lunak, seperti sistem operasi, aplikasi, server web, perangkat lunak jaringan, dan gim.

### 2. Karakteristik Rust

Beberapa karakteristik utama Rust adalah:

- **Performa tinggi:** program Rust dapat berjalan dengan cepat dan efisien.
- **Memory Safety:** membantu mencegah kesalahan pengelolaan memori.
- **Ownership:** menggunakan aturan kepemilikan data untuk mengatur penggunaan memori.
- **Concurrency:** mendukung pemrograman konkuren dengan pemeriksaan keamanan tertentu.
- **Static Typing:** tipe data diperiksa oleh compiler sebelum program dijalankan.
- **Open Source:** pengembangan Rust dilakukan secara terbuka dan didukung komunitas.

### 3. Keunggulan Rust

Rust memiliki beberapa keunggulan dibandingkan bahasa pemrograman lainnya:

1. **Keamanan memori:** compiler membantu mendeteksi kesalahan penggunaan memori sebelum program dijalankan.
2. **Performa:** Rust dikompilasi menjadi kode mesin sehingga dapat menghasilkan program yang efisien.
3. **Pengelolaan memori:** menggunakan sistem ownership tanpa memerlukan garbage collector.
4. **Pengembangan sistem:** cocok untuk perangkat lunak yang membutuhkan kontrol terhadap sumber daya komputer.
5. **Ekosistem:** menyediakan berbagai pustaka dan alat pengembangan melalui Cargo.

### 4. Perbedaan Rust dengan C dan C++

Rust memiliki tujuan yang mirip dengan C dan C++, yaitu menghasilkan program yang cepat dan memberikan kontrol terhadap sumber daya komputer.

Namun, Rust memiliki sistem pemeriksaan keamanan memori melalui compiler. C dan C++ memberikan kebebasan pengelolaan memori yang lebih besar kepada programmer sehingga beberapa kesalahan memori perlu dicegah melalui praktik pemrograman yang tepat.

| Aspek | Rust | C | C++ |
|---|---|---|---|
| Performa | Tinggi | Tinggi | Tinggi |
| Pemeriksaan tipe | Static Typing | Static Typing | Static Typing |
| Keamanan memori | Memiliki pemeriksaan ownership dan borrowing | Bergantung pada praktik programmer dan alat tambahan | Bergantung pada praktik programmer dan alat tambahan |
| Garbage Collector | Tidak wajib | Tidak tersedia secara bawaan | Tidak tersedia secara bawaan |
| Kompilasi | Ya | Ya | Ya |
| Pengelolaan memori | Ownership dan borrowing | Manual | Manual dan berbagai mekanisme otomatis |

### 5. Konsep Dasar Rust

Beberapa konsep penting yang perlu dipahami ketika mempelajari Rust:

- **Variable:** tempat untuk menyimpan nilai.
- **Immutable:** variabel tidak dapat diubah setelah dibuat secara default.
- **Mutable:** variabel yang nilainya dapat diubah menggunakan kata kunci `mut`.
- **Ownership:** aturan yang menentukan siapa pemilik suatu data.
- **Borrowing:** menggunakan referensi terhadap data tanpa mengambil kepemilikannya.
- **Compiler:** perangkat lunak yang memeriksa dan menerjemahkan kode sumber menjadi program yang dapat dijalankan.

### 6. Tools Pengembangan Rust

Rust menyediakan beberapa alat untuk membantu proses pengembangan program.

| Tools | Fungsi |
|---|---|
| `rustc` | Compiler untuk menerjemahkan kode Rust. |
| `cargo` | Mengelola proyek, dependensi, kompilasi, dan pengujian. |
| `rustup` | Mengelola instalasi dan versi toolchain Rust. |
| `rustfmt` | Merapikan format kode Rust. |
| `clippy` | Memberikan saran untuk meningkatkan kualitas kode. |

## Attributes

Rust tidak menggunakan atribut HTML seperti bahasa markup. Namun, bahasa ini memiliki beberapa kata kunci dan fitur penting yang digunakan dalam penulisan program.

| Kata Kunci / Fitur | Fungsi |
|---|---|
| `fn` | Mendefinisikan fungsi. |
| `main()` | Fungsi utama yang menjadi titik awal program. |
| `let` | Membuat variabel yang tidak dapat diubah secara default. |
| `mut` | Mengizinkan nilai variabel untuk diubah. |
| `println!()` | Menampilkan teks ke terminal dengan baris baru. |
| `String::from()` | Membuat objek String dari teks. |
| `&` | Membuat referensi atau meminjam data. |
| `if` dan `else` | Membuat percabangan kondisi. |

## Example

### 1. Cetak Teks Dasar

Fungsi `println!()` digunakan untuk menampilkan teks ke terminal. Tanda `!` menunjukkan bahwa `println!` merupakan macro Rust.

**Code Snippet:**

```rust
fn main() {
    println!("Halo Rust");
}
```

**Output:**

```text
Halo Rust
```

### 2. Variabel dan Interpolasi

Rust menggunakan `let` untuk membuat variabel. Variabel dapat dimasukkan ke dalam teks menggunakan format `{nama_variabel}`.

**Code Snippet:**

```rust
fn main() {
    let v = 1.0;
    println!("Versi {v}");
}
```

**Output:**

```text
Versi 1
```

### 3. Variabel yang Dapat Diubah (`mut`)

Secara default, variabel Rust tidak dapat diubah setelah dibuat. Kata kunci `mut` digunakan agar nilai variabel dapat diperbarui.

**Code Snippet:**

```rust
fn main() {
    let mut x = 2;

    x += 3;

    println!("{x}");
}
```

**Output:**

```text
5
```

### 4. Referensi dan Peminjaman (*Borrowing*)

Rust menggunakan tanda `&` untuk membuat referensi terhadap data. Referensi memungkinkan program menggunakan data tanpa mengambil kepemilikannya.

Pada contoh berikut, metode `len()` digunakan untuk mengetahui jumlah byte dalam String.

**Code Snippet:**

```rust
fn main() {
    let s = String::from("Rust");

    println!("{}", s.len());
}
```

**Output:**

```text
4
```

### 5. Percabangan Singkat

Rust menggunakan `if` dan `else` untuk menentukan hasil berdasarkan kondisi. Percabangan juga dapat digunakan sebagai ekspresi untuk menghasilkan nilai.

**Code Snippet:**

```rust
fn main() {
    let aman = true;

    println!(
        "{}",
        if aman { "Aman" } else { "Cek" }
    );
}
```

**Output:**

```text
Aman
```

## Security and Privacy

Rust dirancang dengan perhatian khusus terhadap keamanan memori dan keandalan program.

Beberapa hal yang perlu diperhatikan:

1. **Memory Safety:** aturan ownership dan borrowing membantu mencegah kesalahan seperti penggunaan referensi yang tidak valid.
2. **Compiler Checking:** compiler memeriksa berbagai kesalahan sebelum program dijalankan.
3. **Input Validation:** data dari pengguna tetap harus diperiksa agar tidak menimbulkan kesalahan.
4. **Dependency Security:** pustaka eksternal perlu diperiksa sebelum digunakan dalam proyek.
5. **Unsafe Rust:** blok `unsafe` memberikan akses terhadap operasi tertentu yang tidak diperiksa dengan jaminan keamanan Rust seperti kode biasa.

Rust membantu meningkatkan keamanan program, tetapi tidak menjamin bahwa seluruh program bebas dari kesalahan atau kerentanan.

## Technical Summary

Rust adalah bahasa pemrograman yang berfokus pada performa, keandalan, dan keamanan memori.

Ringkasan karakteristiknya:

- Dikembangkan pertama kali oleh Graydon Hoare.
- Mendapat dukungan Mozilla pada tahap awal pengembangannya.
- Rust 1.0 dirilis pada tahun 2015.
- Menggunakan sistem static typing.
- Memiliki konsep ownership dan borrowing.
- Tidak membutuhkan garbage collector.
- Menggunakan compiler untuk memeriksa kode.
- Menyediakan Cargo sebagai alat pengelolaan proyek.
- Cocok untuk pengembangan perangkat lunak sistem dan aplikasi berkinerja tinggi.

## Specifications

| Spesifikasi | Keterangan |
|---|---|
| Nama Bahasa | Rust |
| Jenis | Bahasa pemrograman sistem |
| Paradigma | Multi-paradigma |
| Sistem Tipe | Static Typing |
| Compiler | `rustc` |
| Package Manager dan Build Tool | Cargo |
| Pengelolaan Memori | Ownership dan Borrowing |
| Garbage Collector | Tidak diperlukan |
| Rilis Stabil Pertama | Rust 1.0 (2015) |
| Ekstensi File | `.rs` |
| Situs Resmi | https://www.rust-lang.org/ |

## Compatibility

Rust mendukung berbagai sistem operasi dan arsitektur perangkat keras.

| Platform | Dukungan |
|---|---|
| Windows | Didukung |
| Linux | Didukung |
| macOS | Didukung |
| FreeBSD | Didukung pada target tertentu |
| WebAssembly | Didukung |
| ARM | Didukung pada target tertentu |
| x86 dan x86-64 | Didukung |

Ketersediaan target tertentu bergantung pada dukungan toolchain, sistem operasi, dan arsitektur perangkat keras.

## Reference
W3Schools. (n.d.). W3Schools online web tutorials. https://www.w3schools.com
