---
date: 2026-12-28T21:53:16+07:00
title: "Rust Match Code Challenge"
group: "Rust"
sorts: 20
terms: "programing"
owner: hasan sabiq
description: "Challenges in using the `match` expression (pattern matching) in the Rust programming language."
---

## General

Halaman **Rust Match Code Challenge** dari W3Schools mengajak kita untuk melatih pmahaman mengenai penggunaan ekspresi `match` (pencocokan pola atau *pattern matching*) dalam bahasa pemrograman Rust. Tantangan ini biasanya menggunakan skenario sederhana seperti mencocokkan nilai variabel angka (misalnya nomor hari, status, atau pilihan menu) dengan keluaran teks tertentu.

Di dalam fungsi `main()`, peserta diminta untuk menggunakan blok `match` guna memeriksa nilai suatu variabel:

1. Menentukan pola nilai yang ingin dicocokkan (misalnya `1`, `2`, `3`, dan seterusnya).
2. Mengarahkan setiap pola ke aksi atau nilai kembalian tertentu menggunakan tanda panah `=>`.
3. Menyediakan cabang bawaan (*wildcard*) mengunakan simbol garis bawah `_` untuk menangani semua nilai lain yang tidak cocok dengan pola sebelumnya.
4. Mencetak hasil pencocokan tersebut ke layar menggunakan makro `println!`.

Pada bahasa pemrograman Rust, ekspresi `match` bersifat *exhaustive* (harus mencakup semua kemungkinan nilai). Artinya, kompiler Rust akan mewajibkan kita menambahkan cabang `_` (jika tidak semua kemungkinan nilai disebutkan satu per satu) agar program selalu memiliki respons yang jelas dan tidak menimbulkan kesalahan tak terduga.

## Attribute

Berikut adalah atribut, kata kunci, dan simbol utama yang digunakan dalam penggunaan ekspresi `match` di Rust:

* `match`: Kata kunci untuk memulai pencocokan nilai terhadap sekumpulan pola yang telah ditentukan.
* `=>`: Operator pemisah antara pola (*pattern*) dengan kode atau nilai yang akan dijalankan jika pola tersebut cocok.
* `_`: Pola *wildcard* (penampung bawaan) yang menangkap seluruh nilai selain pola-pola yang sudah ditulis di atasnya.
* `|`: Operator *OR* di dalam `match` yang memungkinkan satu cabang mencocokkan lebih dari satu nilai sekaligus (contoh: `6 | 7`).
* `..=`: Operator rentang inklusif untuk mencocokkan sekumpulan angka berurutan dlam satu pola (contoh: `1..=5`).
* `println!`: Makro bawaan Rust untuk menampilkan hasil keluaran ke terminal.

## Example

Berikut adalah 5 contoh kode Rust sederhana yang berbeda untuk mengilustrasikan penggunaan ekspresi `match`:

### code snipet 1

Menentukan warna lampu lalu lintas berdasarkan kode angka:

```rust
fn main() {
    let kode = 2;

    match kode {
        1 => println!("Merah - Berhenti"),
        2 => println!("Kuning - Hati-hati"),
        3 => println!("Hijau - Jalan"),
        _ => println!("Kode tidak dikenal"),
    }
}
```

### code snipet 2

Menyimpan hasil dari ekspresi `match` langsung ke dalam sebuah variabel untuk menentukan pilihan minuman:

```rust
fn main() {
    let pilihan = 1;

    let minuman = match pilihan {
        1 => "Teh Manis",
        2 => "Kopi Hitam",
        3 => "Jus Jeruk",
        _ => "Air Putih",
    };

    println!("Pesanan Anda: {}", minuman);
}
```

### code snipet 3

Menggabungkan beberapa pola angka dalam satu baris menggunakan operator `|` untuk mengecek jenis hari:

```rust
fn main() {
    let hari = 6;

    match hari {
        1 | 2 | 3 | 4 | 5 => println!("Hari kerja"),
        6 | 7 => println!("Akhir pekan"),
        _ => println!("Nomor hari tidak valid"),
    }
}
```

### code snipet 4

Menggunakan rentang angka inklusif (`..=`) untuk mengelompokkan kategori nilai ujian:

```rust
fn main() {
    let nilai = 85;

    match nilai {
        80..=100 => println!("Predikat: A"),
        60..=79 => println!("Predikat: B"),
        0..=59 => println!("Predikat: C"),
        _ => println!("Nilai di luar rentang"),
    }
}
```

### code snipet 5

Mencocokkan nilai boolean (`true` / `false`) untuk menampilkan status koneksi perangkat:

```rust
fn main() {
    let terhubung = true;

    match terhubung {
        true => println!("Perangkat sedang online"),
        false => println!("Perangkat sedang offline"),
    }
}
```

## Security and Privacy

Penggunaan ekspresi `match` di Rust berkontribusi langsung pada keamanan dan keandalan program:

* **Pencocokan Menyeluruh (*Exhaustiveness Checking*):** Kompiler Rust memastikan tidak ada kondisi atau nilai yang twrlewat. Hal ini mencegah bug logika akibat input yang tidak terduga.
* **Menghindari Nilai Null:** Karena Rust tidak memiliki nilai `null` seperti bahasa lain, pencocokan pola dengan `match` (termasuk pada tipe `Option` atau `Result`) membuat penanganan data kosong dan *error* jauh lebih aman.
* **Kejelasan Alur Kontrol:** Struktur `match` lebih terisolasi dan mencegah kesalahan *fall-through* (kode cabang bawah ikut berjalan tanpa sengaja) yang sering terjadi pada pernyataan `switch` di bahasa C atau JavaScript.

## Technical Summary

Secara teknis, `match` di Rust adalah sebuah ekspresi (*expression*), bukan sekadar pernyataan (*statement*), sehingga dapat langsung mengembalikan nilai ke dalam variabel. Kompiler Rust memeriksa seluruh cabang pola pada waktu kompilasi (*compile-time*) dan mengoptimalkan percabangan tersebut menjadi instruksi mesin yang cepat, seperti *jump table* atau perbandingan langsung yang efisien.

## Spesifications

* **Bahasa:** Rust
* **Topik:** Kontrol Alur dengan Ekspresi `match` (*Pattern Matching*)
* **Sifat Pencocokan:** *Exhaustive* (wajib mencakup semua kemungkinan nilai)
* **Pola Bawaan (*Default*):** Garis bawah (`_`)
* **Fungsi Utama Program:** `fn main()`
* **Makro Output:** `println!("...", variabel)`

## Compability

Berikut adalah tabel kompatibilitas penggunaan ekspresi `match` Rust pada bwrbagai lingkungan dan platform:

| Teknologi / Platform | Status Kompatibilitas | Keterangan |
| --- | --- | --- |
| **Windows / macOS / Linux** | Kompatibel Penuh | Dapat dikompilasi dan dijalankan secara native menggunakan `rustc` atau Cargo. |
| **WebAssembly (WASM)** | Kompatibel Penuh | Ekspresi `match` dikompilasi menjadi kontrol alur standar pada WebAssembly untuk browser. |
| **Embedded Systems (`no_std`)** | Kompatibel Penuh | Merupakan fitur inti bahasa Rust sehingga tidak memerlukan pistaka standar (*standard library*). |
| **Interoperabilitas C (FFI)** | Kompatibel | Dapat digunakan untuk memvalidasi nilai kembalian atau kode status dari fungsi bahasa C. |

## Reference

* W3Schools. (n.d.). *Rust match code challenge*. W3Schools. https://www.w3schools.com/rust/rust_challenges_match.php
