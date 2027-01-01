---
date: 2026-12-29T15:52:00+07:00
title: "Rust Vectors"
group: "Rust"
sorts: 54
terms: "programing"
owner: Ahmad Haikal Farrih
description: "Overview of Rust vectors as resizable arrays, covering creation with vec!, indexing, push, pop, insert, remove, length, and borrowing in loops."
---

## General

Dalam bahasa pemrograman Rust, *vector* adalah *array* yang ukurannya dapat diubah (*resizable array*). Berbeda dengan *array* biasa yang ukurannya tetap, *vector* dapat bertambah besar atau mengecil selama program berjalan.

Untuk membuat *vector* baru, Rust menyediakan makro `vec!`. Elemen di dalam *vector* dapat diakses menggunakan nomor indeks yang dimulai dari `0`, sama seperti pada *array*. Jika ingin mengubah nilai elemen tertentu atau menambah dan menghapus elemen, *vector* tersebut wajib dideklarasikan bersifat *mutable* menggunakan kata kunci `mut`.

Penambahan elemen baru di bagian akhir dilakukan dengan metode `push()`, sedangkan penghapusan elemen terakhir dilakukan dengan `pop()`. Selain di akhir, *vector* juga mendukung penyisipan elemen pada indeks tertentu menggunakan `insert()` dan penghapusan pada indeks tertentu menggunakan `remove()`. Namun, menambah atau menghapus elemen di bagian awal *vector* lebih lambat dibandingkan di bagian akhir karena seluruh elemen lainnya harus bergeser posisinya.

Untuk mengetahui jumlah elemen di dalam *vector*, digunakan metode `.len()`. Saat melakukan perulangan dengan `for`, sebaiknya gunakan referensi (`&nama_vector`) agar *vector* dipinjam (*borrowing*) dan tidak dipindahkan kepemilikannya (*move*), sehingga *vector* tetap dapat digunakan kembali setelah perulangan selesai.

## Attribute

* **`vec![...]`**: Makro untuk membuat *vector* baru beserta elemen awalnya.
* **`mut`**: Kata kunci agar *vector* dapat diubah nilainya, ditambah, atau dikurangi elemennya.
* **`[index]`**: Mengakses atau mengubah nilai elemen pada posisi indeks tertentu (dimulai dari `0`).
* **`push(value)`**: Menambahkan satu elemen baru di bagian akhir *vector*.
* **`pop()`**: Menghapus elemen terakhir dari *vector*.
* **`insert(index, value)`**: Menyisipkan elemen baru pada posisi indeks tertentu.
* **`remove(index)`**: Menghapus elemen pada posisi indeks tertentu.
* **`.len()`**: Mengembalikan jumlah elemen yang ada di dalam *vector*.
* **`&` (*borrowing*)**: Meminjam *vector* saat perulangan `for` agar kepemilikannya tidak berpindah dan tetap bisa dipakai setelahnya.

## Example

### code snipet 1

Membuat *vector*, mengakses elemen pertama dengan indeks, dan mengubah nilainya menggunakan `mut`.

```rust
fn main() {
    let mut colors = vec!["red", "green", "blue"];
    println!("Warna pertama: {}", colors[0]);

    colors[0] = "yellow";
    println!("Warna pertama setelah diubah: {}", colors[0]);
}
```

**Output:**

```text
Warna pertama: red
Warna pertama setelah diubah: yellow
```

### code snipet 2

Menambahkan elemen di akhir dengan `push()` dan menghapus elemen terakhir dengan `pop()`.

```rust
fn main() {
    let mut scores = vec![75, 80];
    scores.push(90);
    println!("Setelah push: {:?}", scores);

    scores.pop();
    println!("Setelah pop: {:?}", scores);
}
```

**Output:**

```text
Setelah push: [75, 80, 90]
Setelah pop: [75, 80]
```

### code snipet 3

Menyisipkan elemen di awal dan di tengah *vector* menggunakan `insert()`.

```rust
fn main() {
    let mut books = vec!["Algoritma", "Jaringan"];
    books.insert(0, "Basis Data");
    books.insert(2, "Katalogisasi");
    println!("{:?}", books);
}
```

**Output:**

```text
["Basis Data", "Algoritma", "Katalogisasi", "Jaringan"]
```

### code snipet 4

Menghapus elemen pertama dengan `remove(0)` dan menampilkan jumlah elemen dengan `.len()`.

```rust
fn main() {
    let mut queue = vec!["Antrean A", "Antrean B", "Antrean C"];
    queue.remove(0);
    println!("Sisa antrean: {:?}", queue);
    println!("Jumlah antrean: {}", queue.len());
}
```

**Output:**

```text
Sisa antrean: ["Antrean B", "Antrean C"]
Jumlah antrean: 2
```

### code snipet 5

Melakukan perulangan `for` dengan *borrowing* (`&`) agar *vector* tetap dapat digunakan setelah perulangan.

```rust
fn main() {
    let cities = vec!["Jakarta", "Bandung", "Surabaya"];
    for city in &cities {
        println!("Kota: {}", city);
    }
    println!("Total kota yang terdaftar: {}", cities.len());
}
```

**Output:**

```text
Kota: Jakarta
Kota: Bandung
Kota: Surabaya
Total kota yang terdaftar: 3
```

## Security and Privacy

Perlu berhati-hati saat mengakses atau menghapus elemen berdasarkan indeks (`[index]` atau `remove(index)`). Mengakses indeks di luar batas ukuran *vector* akan menyebabkan *panic* saat program dijalankan.

## Technical Summary

*Vector* pada Rust dirancang untuk tumbuh dan menyusut secara efisien di bagian akhir menggunakan `push()` dan `pop()`. Operasi `insert()` maupun `remove()` di awal atau tengah memerlukan pergeseran elemen lain sehingga lebih lambat. Penggunaan `&` pada perulangan `for` mencegah perpindahan kepemilikan (*ownership move*).

## Spesifications

* **Bahasa**: Rust (mendukung fitur dasar `Vec` melalui makro `vec!`).
* **Tipe Data Koleksi**: *Resizable array* (ukuran dinamis saat *runtime*).
* **Pengindeksan**: Berbasis nol (*zero-based index*).

## Compability

| Lingkungan / Versi | Status Kompatibilitas | Keterangan |
| :--- | :--- | :--- |
| Rust (seluruh versi stabil) | Kompatibel penuh | `vec!`, `push()`, `pop()`, `insert()`, `remove()`, dan `.len()` tersedia di pustaka standar Rust. |

## Reference

* W3Schools. (n.d.). *Rust Vectors*. Diakses pada 29 Desember 2026, dari https://www.w3schools.com/rust/rust_vectors.php
