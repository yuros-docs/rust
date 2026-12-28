---
date: 2026-12-27T00:50:00+07:00
title: "Rust Data Structures"
group: "rust"
sorts: 26
terms: "programming"
owner: Aylaffaiqa
description: "Terjemahan materi struktur data di Rust (Array, Vector, Tuple, dan HashMap) beserta lima contoh penerapan kode dan output-nya."
---

## General

**Rust Data Structures** membahas cara menyimpan dan menata nilai menggunakan struktur data bawaan di Rust, khususnya Array, Vector (`Vec`), Tuple, dan HashMap. Setiap struktur memiliki karakteristik alokasi, mutabilitas, serta pola akses yang berbeda sesuai kebutuhan aplikasi.

## Attribute

- **Judul Halaman:** Rust Data Structures
- **Bahasa Pemrograman:** Rust
- **Topik Utama:** Array, `Vec`, Tuple, `HashMap` (`std::collections::HashMap`), indeks & iterasi
- **Penulis / Penguji:** Aylaffaiqa
- **Tanggal Pembaruan:** 2026-12-27
- **Format Keluaran:** Markdown (`.md`) dengan blok kode dan blok `**Output**`

## Example

### code snipet 1

Mengakses elemen array berukuran tetap berdasarkan indeks:

```rust
fn main() {
    let cabin = ["aphrodite", "athena", "poseidon", "apollo"];
    println!("cabin terakhir: {}", cabin[3]);
}
```

**Output**

```text
cabin terakhir: apollo
```

### code snipet 2

Menambah elemen ke `Vec` yang dapat berubah ukurannya:

```rust
fn main() {
    let mut students = vec!["Harry", "Hermione"];
    students.push("Ron");
    println!("Jumlah murid Gryffindor: {}", students.len());
    println!("Murid terakhir: {}", students[2]);
}
```

**Output**

```text
Jumlah murid Gryffindor: 3
Murid terakhir: Ron
```

### code snipet 3

Mengelompokkan beberapa nilai lintas tipe dengan tuple:

```rust
fn main() {
    let camper = ("Percy Jackson", 12, "Poseidon");
    println!("Nama: {}", camper.0);
    println!("Umur: {}", camper.1);
    println!("Cabin: {}", camper.2);
}
```

**Output**

```text
Nama: Percy Jackson
Umur: 12
Cabin: Poseidon
```

### code snipet 4

Menyimpan pasangan kunci-nilai menggunakan `HashMap`:

```rust
use std::collections::HashMap;

fn main() {
    let mut houses = HashMap::new();
    houses.insert("Harry", "Gryffindor");
    houses.insert("Draco", "Slytherin");
    println!("Asrama Harry: {}", houses["Harry"]);
    println!("Asrama Draco: {}", houses["Draco"]);
}
```

**Output**

```text
Asrama Harry: Gryffindor
Asrama Draco: Slytherin
```

### code snipet 5

Menelusuri isi `Vec` melalui *borrow* di dalam loop `for`:

```rust
fn main() {
    let spells = vec!["Lumos", "Accio", "Expelliarmus"];
    for spell in &spells {
        println!("Mantra: {}", spell);
    }
}
```

**Output**

```text
Mantra: Lumos
Mantra: Accio
Mantra: Expelliarmus
```

## Security and Privacy

Pengindeksan langsung seperti `array[i]` atau `map["key"]` akan memicu *panic* saat indeks di luar batas atau kunci tidak ditemukan, sehingga pada layanan produksi berisiko menimbulkan *denial of service*; gunakan `.get()` untuk penanganan aman. Untuk `HashMap`, hindari kunci dari input yang tidak tepercaya tanpa perlindungan *hashing* yang sesuai.

## Technical Summary

Array dan tuple memiliki ukuran tetap saat kompilasi (umumnya di *stack* untuk elemen kecil), sedangkan `Vec` mengalokasikan *buffer* dinamis di *heap* dengan kapasitas yang dapat tumbuh. `HashMap` memetakan kunci bertipe `Eq + Hash` ke nilai terkait dan mendukung iterasi melalui referensi agar *ownership* tidak berpindah secara prematur.

## Spesifications

* **Array:** `[T; N]`, ukuran tetap, akses `arr[idx]`
* **Vector:** `alloc::vec::Vec<T>`, ukuran dinamis, makro `vec![]`
* **Tuple:** `(T1, T2, ...)`, heterogen, akses `tup.0`
* **HashMap:** `std::collections::HashMap<K, V>`, pasangan *key-value*

## Compability

| Teknologi / Target | Tingkat Kompatibilitas | Catatan |
| --- | --- | --- |
| rustc / cargo (Rust 2015, 2018, 2021, 2024) | Penuh | Termasuk bagian `core` dan *standard library* |
| Target Embedded / `no_std` | Parsial | Array dan tuple tersedia di `core`; `Vec` memerlukan `alloc`; `HashMap` memerlukan `std` (atau *crate* seperti `hashbrown`) |
| WebAssembly (`wasm32`) | Penuh | Didukung penuh pada target dengan alokator aktif |

## Reference

* The Rust Team. (2025). *Storing lists of values with vectors*. The Rust Programming Language. https://doc.rust-lang.org/book/ch08-01-vectors.html
* The Rust Team. (2025). *Storing keys with associated values in hash maps*. The Rust Programming Language. https://doc.rust-lang.org/book/ch08-02-hash-maps.html
* The Rust Team. (2025). *Types*. The Rust Reference. https://doc.rust-lang.org/reference/types.html
