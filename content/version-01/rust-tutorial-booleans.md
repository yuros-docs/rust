---
date: 2026-12-27T09:00:00+07:00
title: "Rust Booleans"
group: "Rust"
sorts: 1
terms: "programming"
owner: Pasha Haikal Rabbaani
description: "Introduction to the boolean data type in Rust: creating variables, comparison results, and using them in if statements."
---

## General

Tipe data boolean pada bahasa pemrograman Rust

### Booleans

Dalam pemrograman, sering sekali kita memerlukan tipe data yang hanya memiliki salah satu dari dua nilai, seperti:

- YA / TIDAK (`YES / NO`)
- NYALA / MATI (`ON / OFF`)
- BENAR / SALAH (`TRUE / FALSE`)

Untuk kebutuhan tersebut, Rust memiliki tipe data `bool`, yang dikenal sebagai *boolean*. 

*Boolean* merepresentasikan nilai yang hanya `true` (benar) atau `false` (salah).


### Membuat Variabel Boolean

Kamu dapat menyimpan sebuah nilai *boolean* ke dalam variabel menggunakan tipe data `bool`:

**Contoh**
```rust
let is_programming_fun: bool = true;
let is_fish_tasty: bool = false;

println!("Is Programming Fun? {}", is_programming_fun);
println!("Is Fish Tasty? {}", is_fish_tasty);
```

Ingat bahwa Rust dapat mengenali bahwa nilai `true` dan `false` adalah nilai *boolean*, sehingga kamu tidak wajib menuliskan kata kunci `bool`:

**Contoh**
```rust
let is_programming_fun = true;
let is_fish_tasty = false;

println!("Is Programming Fun? {}", is_programming_fun);
println!("Is Fish Tasty? {}", is_fish_tasty);
```


### Boolean dari Perbandingan

Sering dalam penerapannya, kamu tidak perlu untuk selalu mengetik `true` atau `false` secara manual. Justru, nilai sebuah *boolean* berasal dari membandingkan dua nilai menggunakan operator seperti `==` atau `>`:

**Contoh**
```rust
let age = 20;
let can_vote = age >= 18;

println!("Can vote? {}", can_vote);
```

Pada contoh di atas, `age >= 18` akan menghasilkan nilai `true` selama nilai `age` tersebut adalah 18 atau lebih.


### Menggunakan Boolean di dalam Pernyataan `if`

Nilai *boolean* sering digunakan di pernyataan `if` untuk menentukan blok kode mana yang harus dijalankan:

```rust
let is_logged_in = true;

if is_logged_in {
  println!("Welcome back!");
} else {
  println!("Please log in.");
}
```

Keren, bukan? *Boolean* adalah dasar untuk semua perbandingan dan percabangan kondisi di Rust. Kamu akan mempelajari lebih banyak lagi mengenai `if` dan `else` pada bab berikutnya.

## Attribute

| Atribut | Keterangan |
| :--- | :--- |
| Bahasa pemrograman | Rust |
| Tingkat | -- |
| Prasyarat | -- |
| Materi sebelumnya | Math |
| Materi lanjutan | If..Else |
| Tags | -- |

## Example

### Code Snippet 1: Deklarasi Boolean Eksplisit dan Implisit
```rust
fn main() {
    let lampu_nyala: bool = true;
    let mode_senyap = false;

    println!("Status lampu: {}", lampu_nyala);
    println!("Mode senyap aktif? {}", mode_senyap);
}
```
**Output:**
```text
Status lampu: true
Mode senyap aktif? false
```

### Code Snippet 2: Perbandingan Angka dengan Operator Relasional
```rust
fn main() {
    let nilai = 85;
    let lulus = nilai >= 75;
    let sempurna = nilai == 100;

    println!("Apakah lulus? {}", lulus);
    println!("Apakah nilai sempurna? {}", sempurna);
}
```
**Output:**
```text
Apakah lulus? true
Apakah nilai sempurna? false
```

### Code Snippet 3: Membandingkan Dua String
```rust
fn main() {
    let kata_sandi = "rahasia123";
    let input = "rahasia123";
    let cocok = kata_sandi == input;

    println!("Password cocok? {}", cocok);
}
```
**Output:**
```text
Password cocok? true
```

### Code Snippet 4: Membalik Nilai Boolean dengan Operator `!` (NOT)
```rust
fn main() {
    let sedang_hujan = false;
    let bisa_keluar = !sedang_hujan;

    println!("Sedang hujan? {}", sedang_hujan);
    println!("Bisa keluar rumah? {}", bisa_keluar);
}
```
**Output:**
```text
Sedang hujan? false
Bisa keluar rumah? true
```

### Code Snippet 5: Menggunakan Hasil Perbandingan di dalam `if-else`
```rust
fn main() {
    let saldo = 50000;
    let harga_buku = 75000;
    let cukup = saldo >= harga_buku;

    if cukup {
        println!("Saldo cukup, transaksi berhasil!");
    } else {
        println!("Maaf, saldo tidak mencukupi.");
    }
}
```
**Output:**
```text
Maaf, saldo tidak mencukupi.
```

## Technical Summary

Tidak ada pada halaman ini

## Specifications

Tidak ada pada halaman ini

## Compatibility

Tidak ada pada halaman ini

## Reference

- W3Schools. (n.d.). *Rust booleans*. Retrieved December 27, 2026, from https://www.w3schools.com/rust/rust_booleans.php
