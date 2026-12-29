---
date: 2026-12-26T09:00:00+07:00
title: "Rust Build the Logic"
group: "rust"
sorts: 57
terms: "programing"
owner: Nayla Farah Nursetyowati 
description: "Penjelasan dan contoh empat blok logika dasar pada Rust"
---

## General

Logika program adalah rencana yang berisi langkah dan keputusan yang mengubah masukan menjadi keluaran. Banyak pemula sudah memahami soalnya, tetapi bingung menulis kodenya. Cara membantunya adalah mengenali *building block*, yaitu potongan kecil berpola tetap yang bisa dipakai berulang.

Tips menyusun logika:

- Perhatikan kata kunci pada pertanyaan untuk memilih blok.
- Tentukan nilai awal sebelum perulangan.
- Gabungkan beberapa blok jika diperlukan.

## Attribute

| Blok | Pertanyaan | Nilai awal | Isi loop |
|---|---|---|---|
| Count | Berapa banyak? | `0` | `if p > 80 { count += 1; }` |
| Sum | Berapa totalnya? | `0` | `sum += p;` |
| Max atau Min | Mana yang tertinggi atau terendah? | `points[0]` | `if p > max { max = p; }` |
| Search | Apakah ada? | `false` | `if p == 100 { found = true; }` |

## Example

Data yang dipakai adalah poin lima pemain: `[72, 95, 61, 88, 79]`. Semua contoh dikompilasi dan dijalankan dengan rustc 1.75.0 (edisi 2021).

###  code snipet 1

**Count: menghitung jumlah data**

 untuk pertanyaan "berapa banyak?", siapkan penghitung dari 0 lalu tambah 1 setiap kali syarat terpenuhi.

```rust
fn main() {
    let points = [72, 95, 61, 88, 79];
    let mut count = 0;

    for p in points {
        if p > 80 {
            count += 1;
        }
    }

    println!("Poin di atas 80: {}", count);
}
```

Output:

```text
Poin di atas 80: 2
```

###  code snipet 2

**Sum: menjumlahkan data**

 untuk pertanyaan "berapa totalnya?", mulai dari 0 lalu tambahkan setiap nilai.

```rust
fn main() {
    let points = [72, 95, 61, 88, 79];
    let mut sum = 0;

    for p in points {
        sum += p;
    }

    println!("Total poin: {}", sum);
}
```

Output:

```text
Total poin: 395
```

###  code snipet 3

**Max atau Min: mencari nilai tertinggi dan terendah**

 jadikan elemen pertama sebagai acuan, lalu ganti setiap kali menemukan nilai yang lebih besar (Max) atau lebih kecil (Min). Halaman sumber mencontohkan Max; Min adalah pengembangan.

```rust
fn main() {
    let points = [72, 95, 61, 88, 79];
    let mut max = points[0];
    let mut min = points[0];

    for p in points {
        if p > max {
            max = p;
        }
        if p < min {
            min = p;
        }
    }

    println!("Tertinggi: {}", max);
    println!("Terendah: {}", min);
}
```

Output:

```text
Tertinggi: 95
Terendah: 61
```

###  code snipet 4

**Search: mencari keberadaan data**

untuk pertanyaan "apakah ada?", mulai dengan `false` jika data belum ditemukan lalu ubah menjadi `true` jika data ditemukan.

```rust
fn main() {
    let points = [72, 95, 61, 88, 79];
    let mut found = false;

    for p in points {
        if p == 100 {
            found = true;
            break;
        }
    }

    println!("Ada yang 100? {}", found);
}
```

Output:

```text
Ada yang 100? false
```

###  code snipet 5

**Menggabungkan blok: rata-rata**

satu soal bisa membutuhkan lebih dari satu blok. Rata-rata adalah hasil penjumlahan dibagi banyaknya data.

```rust
fn main() {
    let points = [72, 95, 61, 88, 79];
    let mut sum = 0;
    let mut count = 0;

    for p in points {
        sum += p;
        count += 1;
    }

    let rata = sum as f64 / count as f64;
    println!("Rata-rata: {:.2}", rata);
}
```

Output:

```text
Rata-rata: 79.00
```

## Security and Privacy

- `points[0]` menyebabkan *panic* jika koleksinya kosong. Untuk data dinamis, gunakan `iter().max()` atau `first()` yang mengembalikan `Option`.
- Penjumlahan angka besar dapat *overflow*. Gunakan tipe lebih besar (`i64`) atau `checked_add()`.
- Rata-rata dari data kosong harus ditangani karena pembaginya nol.
- Jika data berisi identitas pemain, tampilkan hanya yang diperlukan.

## Technical Summary

- Variabel yang berubah di dalam loop harus dideklarasikan dengan `mut`.
- Setiap blok memeriksa data satu per satu, sehingga kompleksitas waktunya O(n) dan memori tambahannya O(1).
- Alternatif ringkas: `filter().count()`, `sum()`, `max()`, `min()`, dan `contains()`.

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Rust |
| Topik | Logika dasar pemecahan masalah |
| Struktur data | Array `[i32; 5]` |
| Versi pengujian | rustc 1.75.0, edisi 2021 |

## Compability

| Blok | Rust | Python | JavaScript |
|---|---|---|---|
| Count | `filter().count()` | `sum(p > 80 for p in data)` | `filter().length` |
| Sum | `sum()` | `sum()` | `reduce()` |
| Max | `max()` | `max()` | `Math.max(...data)` |
| Search | `contains()` | `in` | `includes()` |

## Reference

- The Rust Project. (n.d.). *Trait std::iter::Iterator*. https://doc.rust-lang.org/std/iter/trait.Iterator.html
- The Rust Project. (n.d.). For loops. In *Rust by example*. https://doc.rust-lang.org/rust-by-example/flow_control/for.html
- W3Schools. (n.d.). *Rust build the logic*. https://www.w3schools.com/rust/rust_problem_solving_logic.php
