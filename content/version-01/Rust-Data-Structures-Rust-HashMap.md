---
date: 2026-12-28T08:00:00+07:00
title: "Rust HashMap"
group: "rust"
sorts: 47
terms: "programing"
owner: 
- "Andini Aida Ramadhani"
description: "A guide to using the HashMap data structure in Rust to store, access, update, remove, and iterate over key-value pairs."
---

## General

Dalam bahasa pemrograman Rust, **`HashMap`** merupakan struktur data koleksi yang menyimpan informasi dalam bentuk pasangan **kunci dan nilai (*key-value pairs*)**. Struktur ini memungkinkan pencarian nilai secara cepat berdasarkan kunci uniknya. Karena `HashMap` tidak dimuat secara otomatis oleh Rust, pengembang wajib mengimpornya terlebih dahulu dari pustaka standar (`std::collections::HashMap`).

Berikut adalah ilustrasi dasar pembuatan dan pengisian `HashMap` di Rust:

```rust
use std::collections::HashMap;

let mut scores = HashMap::new();
scores.insert("Blue", 10);
println!("{}", scores["Blue"]);
```

## Attribute

Beberapa metode dan karakteristik utama yang digunakan untuk mengelola `HashMap` di Rust meliputi:

1. **Inisialisasi (`HashMap::new()`):** Membuat instans map kosong yang wajib diberi kata kunci `mut` agar isinya dapat ditambah atau diubah.
2. **Menambah & Memperbarui Data (`.insert(key, value)`):** Menyisipkan pasangan kunci-nilai baru; apabila kunci sudah ada sebelumnya, nilai lama akan ditimpa dengan nilai terbaru.
3. **Mengakses Nilai (`.get(&key)`):** Mengambil referensi nilai secara aman dalam bentuk `Option<&V>` (`Some` jika kunci ditemukan atau `None` jika tidak ada) tanpa memicu *panic*.
4. **Menghapus Data (`.remove(&key)`):** Menghapus pasangan data dari `HashMap` berdasarkan kunci tertentu, serta `.len()` untuk menghitung sisa elemen.

## Example

Berikut adalah lima contoh penerapan struktur data `HashMap` dalam bahasa Rust beserta hasil keluarannya:

### code snipet 1

```rust
use std::collections::HashMap;

fn main() {
    let mut ibu_kota = HashMap::new();
    ibu_kota.insert("Indonesia", "Jakarta");
    ibu_kota.insert("Jepang", "Tokyo");
    println!("Ibu kota Jepang: {}", ibu_kota["Jepang"]);
}
```

**Output:**
```text
Ibu kota Jepang: Tokyo
```

### code snipet 2

```rust
use std::collections::HashMap;

fn main() {
    let mut nilai_siswa = HashMap::new();
    nilai_siswa.insert("Andini", 92);

    if let Some(skor) = nilai_siswa.get("Andini") {
        println!("Nilai Andini: {}", skor);
    } else {
        println!("Data tidak ditemukan");
    }
}
```

**Output:**
```text
Nilai Andini: 92
```

### code snipet 3

```rust
use std::collections::HashMap;

fn main() {
    let mut stok = HashMap::new();
    stok.insert("Buku", 10);
    stok.insert("Buku", 25);
    println!("Stok Buku terbaru: {}", stok["Buku"]);
}
```

**Output:**
```text
Stok Buku terbaru: 25
```

### code snipet 4

```rust
use std::collections::HashMap;

fn main() {
    let mut kota = HashMap::new();
    kota.insert("ID", "Bandung");
    kota.insert("SG", "Singapura");

    kota.remove("SG");
    println!("Jumlah data tersisa: {}", kota.len());
}
```

**Output:**
```text
Jumlah data tersisa: 1
```

### code snipet 5

```rust
use std::collections::HashMap;

fn main() {
    let mut bahasa = HashMap::new();
    bahasa.insert("kt", "Kotlin");
    bahasa.insert("rs", "Rust");

    for (ekstensi, nama) in &bahasa {
        println!(".{} adalah ekstensi untuk {}", ekstensi, nama);
    }
}
```

**Output:**
```text
.kt adalah ekstensi untuk Kotlin
.rs adalah ekstensi untuk Rust
```

## Security and Privacy

Secara bawaan, `HashMap` di Rust dilindungi dari serangan **HashDoS (*Hash Denial-of-Service*)** menggunakan algoritma *hashing* **SipHash 1-3** dengan nilai acak (*random seed*) pada setiap instansiasi. Mekanisme ini mencegah penyerang memprediksi nilai *hash* dan membanjiri tabel dengan input bertabrakan untuk melumpuhkan kinerja server. Selain itu, aturan *ownership* dan *borrowing* Rust menjamin tidak adanya akses memori ilegal maupun *data race*.

## Technical Summary

Di balik layar, `std::collections::HashMap` dibangun di atas pustaka **Hashbrown** (implementasi Rust dari desain **SwissTable**). Struktur ini memakai metode *open addressing* yang dioptimalkan dengan instruksi vektor **SIMD** sehingga pencarian, penyisipan, dan penghapusan data berjalan dalam waktu rata-rata konstan $O(1)$.

## Spesifications

* **Modul Pustaka Standar:** `std::collections::HashMap`
* **Syarat Tipe Kunci:** Wajib mengimplementasikan trait `Eq` dan `Hash`
* **Algoritma Hash Default:** SipHash 1-3 (`RandomState`)
* **Alokasi Memori:** Dialokasikan secara dinamis di *Heap*

## Compability

* **Linux, Windows, & macOS:** Didukung penuh sebagai bagian dari pustaka standar `std` Rust.
* **WebAssembly (`wasm32-unknown-unknown`):** Didukung penuh pada lingkungan browser maupun runtime WASI.
* **Embedded (`no_std` tanpa alokator):** Membutuhkan pustaka alternatif seperti `heapless` karena `std` tidak tersedia.

## Reference

- Klabnik, S., & Nichols, C. (2023). *Storing Keys with Associated Values in Hash Maps*. Rust Official Documentation. https://rust-lang.org
- Refsnes Data. (2024). *Rust HashMap*. W3Schools. https://w3schools.com
