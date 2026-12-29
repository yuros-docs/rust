---
date: 2026-12-27T09:00:00+07:00
title: "Rust Iterators"
group: "Rust"
sorts: 62
terms: "programming"
owner: Pasha Haikal Rabbaani
description: "Introduction to iterators in Rust: iter(), next(), enumerate(), map(), collect(), filter(), sum(), and count()."
---

## General

Sebuah *iterator* memberikan item dari sebuah koleksi (*collection*), seperti *vector*, satu per satu.

Kamu sudah menggunakan *iterator*: setiap kali kamu melakukan perulangan pada sebuah *vector* menggunakan `for`, Rust secara otomatis menggunakan *iterator* untukmu.

*Iterator* juga memiliki metode berguna yang memungkinkan kamu mengubah, menyaring (*filter*), dan menjumlahkan item hanya dengan sedikit baris kode.


### Metode `iter()` (The `iter()` Method)

Panggil `iter()` pada sebuah *vector* untuk mendapatkan *iterator*. Setiap pemanggilan `next()` akan mengembalikan item berikutnya yang dibungkus dalam `Some`. Apabila sudah tidak ada item lagi, `next()` akan mengembalikan `None`:

**Contoh**
```rust
let fruits = vec!["apple", "banana", "cherry"];
let mut items = fruits.iter();

println!("{:?}", items.next());
println!("{:?}", items.next());
println!("{:?}", items.next());
println!("{:?}", items.next());
```

`next()` mengembalikan sebuah `Option`, karena bisa saja sudah tidak ada lagi item selanjutnya. Variabel *iterator* tersebut harus bersifat `mut` (*mutable*), karena posisinya berubah setiap kali pindah ke item selanjutnya.


### Perulangan dengan Iterator 
Perulangan `for` memanggil `next()` hingga mendapatkan nilai `None`. Sementara itu, metode `enumerate()` menambahkan nomor indeks pada setiap item:

**Contoh**
```rust
let players = vec!["John", "Liam", "Jenny"];

for (index, player) in players.iter().enumerate() {
  println!("{}: {}", index, player);
}
```

`enumerate()` menghasilkan pasangan `(index, item)`. Perulangan membongkar setiap pasangan tersebut ke dalam dua variabel, mirip seperti sebuah *tuple*.


### Mengubah Item dengan `map()`

`map()` menggunakan *closure* untuk mengubah setiap item. Lalu, `collect()` mengumpulkan hasilnya ke dalam sebuah *vector* baru:

**Contoh**
```rust
let prices = vec![10, 20, 30];
let doubled: Vec<i32> = prices.iter().map(|x| x * 2).collect();
println!("{:?}", doubled);
```

*Vector* `prices` yang asli tidak ikut berubah.


### `collect()` Membutuhkan Tipe Data

`collect()` dapat membuat berbagai jenis koleksi, jadi kamu harus memberi tahu Rust koleksi yang mana yang diinginkan. Jika lupa menuliskan tipe datanya, kamu akan mendapatkan error:

```rust
let prices = vec![10, 20, 30];
let doubled = prices.iter().map(|x| x * 2).collect(); // Error
println!("{:?}", doubled);
```

Perbaiki dengan menuliskan tipe data setelah nama variabel, misalnya: `let doubled: Vec<i32>`.


### Menyaring Item dengan `filter()`

`filter()` hanya menyimpan item yang membuat *closure* mengembalikan nilai `true`:

**Contoh**
```rust
let numbers = vec![1, 2, 3, 4, 5, 6];
for n in numbers.iter().filter(|x| *x % 2 == 0) {
  println!("{}", n);
}
```

Sama seperti `retain()` pada bab *Closures*, `filter()` memberikan referensi ke *closure* untuk setiap item, sehingga kita perlu menuliskan `*x`. Perulangan `for` kemudian mencetak item-item yang tersisa.


### Menjumlahkan dan Menghitung

Metode `sum()` menjumlahkan seluruh item, sedangkan `count()` mengembalikan berapa banyak jumlah item yang ada:

**Contoh**
```rust
let scores = vec![50, 75, 100];
let total: i32 = scores.iter().sum();
let count = scores.iter().count();

println!("Total: {}", total);
println!("Count: {}", count);
```

Sama seperti `collect()`, `sum()` juga perlu untuk mengetahui tipe data dari hasilnya, sehingga kita menulis `total: i32`.

## Attribute

| Atribut | Keterangan |
| :--- | :--- |
| Bahasa pemrograman | Rust |
| Tingkat | -- |
| Prasyarat | Vectors, Closures, dan Option |
| Materi sebelumnya | Closures |
| Materi lanjutan | Modules |
| Tags | -- |

## Example

### Code Snippet 1: Mengambil Item Satu per Satu dengan `iter()` dan `next()`
```rust
fn main() {
    let warna = vec!["Merah", "Hijau"];
    let mut it = warna.iter();

    println!("{:?}", it.next());
    println!("{:?}", it.next());
    println!("{:?}", it.next());
}
```
**Output:**
```text
Some("Merah")
Some("Hijau")
None
```

### Code Snippet 2: Menampilkan Daftar Bernomor dengan `enumerate()`
```rust
fn main() {
    let buku = vec!["Algoritma", "Struktur Data", "Basis Data"];

    for (indeks, judul) in buku.iter().enumerate() {
        println!("Buku ke-{}: {}", indeks + 1, judul);
    }
}
```
**Output:**
```text
Buku ke-1: Algoritma
Buku ke-2: Struktur Data
Buku ke-3: Basis Data
```

### Code Snippet 3: Mengubah Nilai dengan `map()` dan `collect()`
```rust
fn main() {
    let angka = vec![1, 2, 3, 4];
    let kuadrat: Vec<i32> = angka.iter().map(|x| x * x).collect();

    println!("Asli: {:?}", angka);
    println!("Kuadrat: {:?}", kuadrat);
}
```
**Output:**
```text
Asli: [1, 2, 3, 4]
Kuadrat: [1, 4, 9, 16]
```

### Code Snippet 4: Menyaring Nilai Lulus dengan `filter()`
```rust
fn main() {
    let nilai = vec![45, 70, 82, 55, 90];
    let lulus: Vec<&i32> = nilai.iter().filter(|x| **x >= 70).collect();

    println!("Nilai yang lulus: {:?}", lulus);
}
```
**Output:**
```text
Nilai yang lulus: [70, 82, 90]
```

### Code Snippet 5: Menggabungkan `filter()`, `sum()`, dan `count()`
```rust
fn main() {
    let harga = vec![10000, 25000, 5000, 40000];
    let mahal = harga.iter().filter(|x| **x >= 20000);
    let total_mahal: i32 = mahal.clone().sum();
    let jumlah_mahal = mahal.count();

    println!("Total harga barang >= 20000: {}", total_mahal);
    println!("Jumlah barang: {}", jumlah_mahal);
}
```
**Output:**
```text
Total harga barang >= 20000: 65000
Jumlah barang: 2
```

## Technical Summary

> **Catatan:** `map()` dan `filter()` tidak melakukan apa-apa jika dipanggil sendirian. Keduanya baru akan berjalan ketika ada sesuatu yang meminta itemnya, seperti `collect()`, `sum()`, atau perulangan `for`.

| Metode | Deskripsi |
| :--- | :--- |
| `iter()` | Membuat *iterator* yang meminjam setiap item |
| `next()` | Mengembalikan item berikutnya di dalam `Some`, atau `None` jika sudah habis |
| `enumerate()` | Menambahkan nomor indeks ke setiap item |
| `map()` | Mengubah setiap item menggunakan *closure* |
| `filter()` | Hanya menyimpan item yang membuat *closure* bernilai `true` |
| `collect()` | Mengumpulkan item ke dalam sebuah koleksi, seperti `Vec` |
| `sum()` | Menjumlahkan seluruh item |
| `count()` | Mengembalikan jumlah total item |

## Specifications

--

## Compatibility

--

## Reference

- W3Schools. (n.d.). *Rust iterators*. Retrieved December 27, 2026, from https://www.w3schools.com/rust/rust_iterators.php
