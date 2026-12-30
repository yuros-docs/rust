---
date: 2026-12-29T09:00:00+07:00
title: "Rust HashSet"
group: "Rust"
sorts: 48
terms: "programming"
owner: 
- "Bella Safana Azzahra"
description: "An explanation of HashSet in Rust, including how to create a set, insert and remove values, check whether values exist, iterate through elements, and perform set operations such as intersection and union."
---

## General

HashSet merupakan salah satu jenis struktur data dalam bahasa pemrograman Rust yang digunakan untuk menyimpan sekumpulan nilai unik. Artinya, setiap nilai hanya dapat muncul satu kali di dalam HashSet. Jika suatu nilai dimasukkan lebih dari sekali, HashSet hanya akan menyimpan satu nilai tersebut.

HashSet cocok digunakan ketika program perlu menyimpan data tanpa duplikasi, seperti daftar nama pemain yang bergabung dalam permainan atau daftar negara yang pernah dikunjungi.

Untuk menggunakan HashSet, kita perlu mengimpor pustaka `HashSet` dari standard library Rust dengan menuliskan kode berikut:

```rust
use std::collections::HashSet;
```

## Attribute

Berikut beberapa metode dan karakteristik yang terdapat pada HashSet:

### 1. Create a HashSet

Untuk membuat HashSet kosong, gunakan `HashSet::new()`. Setelah itu, nilai dapat ditambahkan menggunakan metode `insert()`.

Contoh:

```rust
let mut fruits = HashSet::new();
fruits.insert("apple");
fruits.insert("banana");
```

Kata kunci `mut` digunakan karena isi HashSet akan diubah dengan menambahkan nilai.

### 2. Add Values

Metode `insert()` digunakan untuk menambahkan nilai ke dalam HashSet. Metode ini juga memberikan hasil berupa Boolean:

- `true`: nilai berhasil ditambahkan karena belum ada di dalam HashSet.
- `false`: nilai tidak ditambahkan karena sudah tersedia sebelumnya.

### 3. Check if a Value Exists

Metode `contains()` digunakan untuk memeriksa apakah suatu nilai terdapat di dalam HashSet. Hasil pemeriksaannya berupa `true` atau `false`.

### 4. Remove Values

Metode `remove()` digunakan untuk menghapus nilai tertentu dari HashSet. Jika nilai tersebut berhasil ditemukan dan dihapus, data tidak lagi menjadi bagian dari HashSet.

### 5. Loop Through a HashSet

HashSet dapat ditelusuri menggunakan perulangan `for`. Dengan cara ini, program dapat membaca setiap nilai yang tersimpan di dalamnya.

Namun, HashSet tidak mempertahankan urutan data. Oleh karena itu, urutan nilai yang ditampilkan dapat berbeda ketika program dijalankan.

### 6. Set Operations

HashSet menyediakan beberapa operasi untuk membandingkan dua kumpulan data, antara lain:

| Method | Function |
|---|---|
| `intersection()` | Mengambil nilai yang terdapat pada kedua HashSet. |
| `union()` | Menggabungkan seluruh nilai dari dua HashSet tanpa duplikasi. |
| `count()` | Menghitung jumlah elemen yang dihasilkan dari suatu iterator. |

### 7. Comparison of Data Structures

Rust memiliki beberapa struktur data yang dapat digunakan sesuai kebutuhan program.

| Data Structure | Function |
|---|---|
| Vector | Digunakan ketika urutan data penting atau nilai yang sama boleh muncul berulang kali. |
| HashMap | Digunakan untuk menyimpan pasangan key dan value sehingga nilai dapat dicari berdasarkan key. |
| HashSet | Digunakan ketika setiap nilai hanya boleh muncul satu kali dan program perlu memeriksa keberadaan suatu nilai. |

## Example

### Code Snippet 1: Create a HashSet

Contoh berikut menunjukkan cara membuat HashSet dan menambahkan beberapa nilai. Nilai yang dimasukkan lebih dari satu kali tidak akan dihitung sebagai data baru.

```rust
use std::collections::HashSet;

fn main() {
    let mut fruits = HashSet::new();

    fruits.insert("Apple");
    fruits.insert("Banana");
    fruits.insert("Apple");

    println!("Total fruits: {}", fruits.len());
}
```

**Output:**

```text
Total fruits: 2
```

**Explanation:**

Terdapat tiga kali proses penambahan nilai, tetapi Apple dimasukkan dua kali. Karena HashSet hanya menyimpan nilai unik, jumlah data yang tersimpan adalah dua.

### Code Snippet 2: Add Values

Contoh ini menggunakan metode `insert()` untuk menambahkan nilai dan mengetahui apakah nilai tersebut berhasil dimasukkan.

```rust
use std::collections::HashSet;

fn main() {
    let mut players = HashSet::new();

    println!("{}", players.insert("John"));
    println!("{}", players.insert("Liam"));
    println!("{}", players.insert("John"));
}
```

**Output:**

```text
true
true
false
```

**Explanation:**

John dan Liam berhasil ditambahkan sehingga menghasilkan `true`. Ketika John dimasukkan kembali, hasilnya `false` karena nilai tersebut sudah tersedia di dalam HashSet.

### Code Snippet 3: Check if a Value Exists

Contoh berikut menggunakan `contains()` untuk memeriksa apakah suatu negara terdapat di dalam HashSet.

```rust
use std::collections::HashSet;

fn main() {
    let mut countries = HashSet::new();

    countries.insert("Indonesia");
    countries.insert("Japan");
    countries.insert("Brazil");

    println!("Japan exists: {}", countries.contains("Japan"));
    println!("Spain exists: {}", countries.contains("Spain"));
}
```

**Output:**

```text
Japan exists: true
Spain exists: false
```

**Explanation:**

Japan menghasilkan `true` karena sudah dimasukkan ke dalam HashSet. Sementara itu, Spain menghasilkan `false` karena belum tersimpan di dalam kumpulan data.

### Code Snippet 4: Remove Values

Contoh ini memperlihatkan cara menghapus nilai menggunakan metode `remove()`.

```rust
use std::collections::HashSet;

fn main() {
    let mut countries = HashSet::new();

    countries.insert("Indonesia");
    countries.insert("Japan");
    countries.insert("Brazil");

    countries.remove("Japan");

    println!("Total countries: {}", countries.len());
    println!("Japan exists: {}", countries.contains("Japan"));
}
```

**Output:**

```text
Total countries: 2
Japan exists: false
```

**Explanation:**

Nilai Japan berhasil dihapus dari HashSet. Jumlah data yang tersisa menjadi dua dan pemeriksaan terhadap Japan menghasilkan `false`.

### Code Snippet 5: Intersection and Union

Contoh berikut menunjukkan penggunaan `intersection()` dan `union()` untuk membandingkan dua HashSet.

```rust
use std::collections::HashSet;

fn main() {
    let mut john = HashSet::new();
    john.insert("Chess");
    john.insert("Football");

    let mut jenny = HashSet::new();
    jenny.insert("Chess");
    jenny.insert("Tennis");

    println!("Common hobbies:");

    for hobby in john.intersection(&jenny) {
        println!("{}", hobby);
    }

    println!("Total unique hobbies: {}", john.union(&jenny).count());
}
```

**Output:**

```text
Common hobbies:
Chess
Total unique hobbies: 3
```

**Explanation:**

Metode `intersection()` menghasilkan nilai yang dimiliki oleh kedua HashSet, yaitu Chess. Sementara itu, `union()` menggabungkan seluruh nilai dari kedua kumpulan tanpa mengulang nilai yang sama. Jumlah keseluruhan hobi unik adalah tiga.

## Security and Privacy

HashSet dapat membantu mengelola data agar tidak memiliki nilai duplikat. Hal ini berguna ketika program perlu memastikan bahwa suatu data hanya tercatat satu kali, misalnya daftar pengguna yang telah mengikuti suatu kegiatan.

Meskipun demikian, HashSet bukanlah sistem keamanan atau metode untuk melindungi informasi pribadi. Data sensitif tetap perlu dikelola dengan langkah keamanan yang sesuai, seperti pembatasan akses dan perlindungan data.

Pengembang juga perlu memastikan bahwa data yang dimasukkan telah diperiksa sesuai kebutuhan program agar tidak terjadi kesalahan dalam pengelolaan informasi.

## Technical Summary

HashSet merupakan struktur data dalam Rust yang menyimpan nilai unik tanpa mempertahankan urutan tertentu. Struktur data ini cocok digunakan ketika program membutuhkan kumpulan data tanpa duplikasi.

Beberapa hal penting mengenai HashSet:

1. `HashSet::new()` digunakan untuk membuat HashSet kosong.
2. `insert()` digunakan untuk menambahkan nilai.
3. `contains()` digunakan untuk memeriksa keberadaan nilai.
4. `remove()` digunakan untuk menghapus nilai.
5. `len()` digunakan untuk mengetahui jumlah nilai yang tersimpan.
6. Perulangan `for` dapat digunakan untuk membaca setiap nilai.
7. `intersection()` digunakan untuk menemukan nilai yang sama dari dua HashSet.
8. `union()` digunakan untuk menggabungkan dua HashSet tanpa duplikasi.
9. `count()` digunakan untuk menghitung jumlah elemen pada iterator.

## Specifications

Beberapa spesifikasi dan karakteristik HashSet dalam Rust:

- **Library:** `std::collections`
- **Data Structure:** HashSet
- **Creation Method:** `HashSet::new()`
- **Insertion Method:** `insert()`
- **Checking Method:** `contains()`
- **Removal Method:** `remove()`
- **Counting Method:** `len()` dan `count()`
- **Set Operations:** `intersection()` dan `union()`
- **Data Characteristics:** Menyimpan nilai unik dan tidak menjamin urutan elemen.

## Compatibility

HashSet merupakan bagian dari standard library Rust sehingga dapat digunakan bersama struktur data dan fitur Rust lainnya.

| Technology / Data Structure | Compatibility | Description |
|---|---|---|
| Rust Standard Library | Compatible | HashSet tersedia melalui `std::collections`. |
| Vector | Compatible | Data dari Vector dapat digunakan untuk membentuk HashSet, dengan menghilangkan nilai duplikat. |
| HashMap | Compatible | HashMap dan HashSet sama-sama tersedia dalam `std::collections`, tetapi memiliki fungsi penyimpanan yang berbeda. |
| For Loop | Compatible | Perulangan dapat digunakan untuk membaca elemen HashSet. |
| Iterator | Compatible | Operasi seperti `intersection()` dan `union()` menghasilkan iterator yang dapat diproses lebih lanjut. |

## Reference

W3Schools. (n.d.). *Rust HashSet*. https://www.w3schools.com/rust/rust_hashset.php
