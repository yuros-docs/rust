---
date: 2026-12-28T23:55:00+07:00
title: "Rust Vectors"
group: "Rust"
sorts: 54
terms: "programing"
owner: Ahmad Haikal Farrih
description: "Explanation of how to use Vectors (Vec) in Rust to store a list of elements with a dynamic size."
---

## General

*Vector* adalah struktur data pada bahasa pemrograman Rust yang digunakan untuk menyimpan sekumpulan elemen dengan tipe data yang sama. Berbeda dengan *array* yang ukurannya tetap, ukuran *vector* dapat bertambah atau berkurang secara dinamis saat program berjalan.

*Vector* umumnya dibuat menggunakan makro `vec![]`. Untuk dapat mengubah isi elemen atau menambahkan/menghapus data di dalam *vector*, variabel tersebut harus dideklarasikan menggunakan kata kunci `mut` (*mutable*). Beberapa metode dasar yang sering digunakan pada *vector* meliputi `push()` untuk menambah elemen di akhir, `pop()` untuk menghapus elemen terakhir, `insert()` untuk menyisipkan elemen pada indeks tertentu, `remove()` untuk menghapus elemen berdasarkan indeks, dan `len()` untuk mengetahui jumlah elemen.

## Attribute

* **Dinamis**: Ukuran *vector* dapat berubah selama waktu eksekusi (*runtime*).
* **Tipe data seragam**: Seluruh elemen di dalam satu *vector* harus memiliki tipe data yang sama.
* **Indeks berbasis nol**: Elemen pertama berada pada indeks `0`.
* **Mutability**: Memerlukan kata kunci `mut` untuk memodifikasi, menambah, atau menghapus elemen.

## Example

### code snipet 1

Membuat *vector* berisi daftar nilai ujian dan mengakses nilai pada indeks pertama.

```rust
fn main() {
    let scores = vec![85, 90, 78];
    println!("First score: {}", scores[0]);
}
```

**Output:**

```text
First score: 85
```

### code snipet 2

Mengubah data kota tujuan di dalam *vector* yang bersifat *mutable* (`mut`).

```rust
fn main() {
    let mut cities = vec!["Jakarta", "Bandung", "Surabaya"];
    cities[1] = "Yogyakarta";
    println!("Updated destination: {}", cities[1]);
}
```

**Output:**

```text
Updated destination: Yogyakarta
```

### code snipet 3

Menambahkan tugas baru ke dalam daftar menggunakan metode `push()`.

```rust
fn main() {
    let mut tasks = vec!["Belajar Rust", "Membuat catatan"];
    tasks.push("Mengumpulkan tugas");
    println!("{:?}", tasks);
}
```

**Output:**

```text
["Belajar Rust", "Membuat catatan", "Mengumpulkan tugas"]
```

### code snipet 4

Menghapus elemen pada indeks tertentu menggunakan metode `remove()`.

```rust
fn main() {
    let mut numbers = vec![10, 20, 30, 40];
    numbers.remove(2);
    println!("{:?}", numbers);
}
```

**Output:**

```text
[10, 20, 40]
```

### code snipet 5

Menghitung total harga barang dari seluruh elemen di dalam *vector* menggunakan perulangan `for` dan menampilkan jumlah item dengan `len()`.

```rust
fn main() {
    let prices = vec![15000, 25000, 10000];
    let mut total = 0;

    println!("Total items: {}", prices.len());
    for price in &prices {
        total += price;
    }
    println!("Total price: Rp{}", total);
}
```

**Output:**

```text
Total items: 3
Total price: Rp50000
```

## Security and Privacy

Akses indeks di luar batas akan menyebabkan *panic* untuk mencegah pembacaan memori yang tidak sah.

## Technical Summary

`Vec<T>` mengalokasikan data di memori *heap* dan mengelola kepemilikan (*ownership*) memori secara otomatis melalui mekanisme *borrowing* di Rust.

## Spesifications

* Bagian dari *standard library* Rust (`std::vec::Vec`).
* Mendukung makro inisialisasi `vec![]`.

## Compability

| Teknologi | Status | Keterangan |
| :--- | :--- | :--- |
| Rust (Standard Library) | Kompatibel | Tipe koleksi bawaan bahasa Rust. |

## Reference

* W3Schools. (n.d.). *Rust Vectors*. Diakses pada 28 Desember 2026, dari https://www.w3schools.com/rust/rust_vectors.php
