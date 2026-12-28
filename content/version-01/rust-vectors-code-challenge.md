---
date: 2026-12-28T23:57:00+07:00
title: "Rust Vectors Code Challenge"
group: "Rust"
sorts: 53
terms: "programing"
owner: Ahmad Haikal Farrih
description: "Code challenge practice and explanation for creating, modifying, and accessing dynamic vectors in Rust."
---

## General

Pada tantangan kode (*code challenge*) ini, pengguna diminta untuk mempraktikkan cara membuat dan memanipulasi *vector* di bahasa pemrograman Rust. *Soal* umumnya mencakup pembuatan *vector* yang bersifat dapat diubah (`mut`) menggunakan makro `vec![]`, menambahkan elemen baru di akhir menggunakan metode `push()`, mengubah atau menghapus elemen tertentu berdasarkan indeksnya, serta menampilkan jumlah atau isi elemen tersebut.

Melalui latihan ini, pengguna dapat memahami secara langsung aturan *mutability* pada Rust—di mana setiap operasi modifikasi data pada *vector* wajib menggunakan kata kunci `mut`—serta penggunaan indeks berbasis nol dan metode bawaan koleksi seperti `len()` dan `pop()`.

## Attribute

* **Kata kunci `mut`**: Wajib ditambahkan saat mendeklarasikan variabel *vector* yang isinya akan diubah.
* **Makro `vec![]`**: Digunakan untuk menginisialisasi *vector* baru secara ringkas.
* **Metode dasar**: `push()` (tambah akhir), `pop()` (hapus akhir), `remove()` (hapus indeks tertentu), dan `len()` (jumlah elemen).
* **Debug formatting**: Menggunakan `{:?}` di dalam `println!` untuk mencetak seluruh isi *vector*.

## Example

### code snipet 1

Membuat *vector* `mut` berisi daftar mata kuliah, menambahkan satu mata kuliah baru, lalu mencetak seluruh isinya.

```rust
fn main() {
    let mut courses = vec!["Algoritma", "Basis Data"];
    courses.push("Pemrograman Web");
    println!("{:?}", courses);
}
```

**Output:**

```text
["Algoritma", "Basis Data", "Pemrograman Web"]
```

### code snipet 2

Mengubah nilai elemen pada indeks ke-1 dan menampilkan nilai terbaru tersebut.

```rust
fn main() {
    let mut stock = vec![12, 5, 20];
    stock[1] = 15;
    println!("Updated stock: {}", stock[1]);
}
```

**Output:**

```text
Updated stock: 15
```

### code snipet 3

Menghapus elemen terakhir dari *vector* antrean menggunakan `pop()` lalu menampilkan sisa elemen.

```rust
fn main() {
    let mut queue = vec!["A01", "A02", "A03"];
    queue.pop();
    println!("Remaining queue: {:?}", queue);
}
```

**Output:**

```text
Remaining queue: ["A01", "A02"]
```

### code snipet 4

Menyisipkan elemen baru di posisi awal (indeks `0`) menggunakan `insert()` dan mencetak jumlah total elemen dengan `len()`.

```rust
fn main() {
    let mut tags = vec!["backend", "rust"];
    tags.insert(0, "tutorial");
    println!("Total tags: {}", tags.len());
    println!("{:?}", tags);
}
```

**Output:**

```text
Total tags: 3
["tutorial", "backend", "rust"]
```

### code snipet 5

Menghapus elemen pada indeks tertentu menggunakan `remove()` dan menampilkan seluruh elemen tersisa dengan perulangan `for`.

```rust
fn main() {
    let mut scores = vec![70, 55, 85, 90];
    scores.remove(1);
    for s in &scores {
        println!("Score: {}", s);
    }
}
```

**Output:**

```text
Score: 70
Score: 85
Score: 90
```

## Security and Privacy

Penggunaan indeks yang melebihi panjang *vector* akan memicu *panic* guna mencegah akses memori yang tidak valid.

## Reference

* W3Schools. (n.d.). *Rust Vectors Code Challenge*. Diakses pada 28 Desember 2026, dari https://www.w3schools.com/rust/rust_challenges_vectors.php
