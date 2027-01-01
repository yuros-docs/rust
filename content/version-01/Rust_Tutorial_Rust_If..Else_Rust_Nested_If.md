---
date: 2026-12-28T09:00:00+07:00
title: Rust Nested If
group: Rust
sorts: 17
terms: programing
owner: Ammadhita Aurelia Putri
description: An explanation of nested `if` statements in the Rust programming language, including the use of multi-level conditions as well as the `AND`, `OR`, and `NOT` operators to manage decision-making within a program.
---

## General
Rust Nested If merupakan salah satu bentuk percabangan dalam bahasa pemrograman Rust yang memungkinkan sebuah pernyataan `if` ditempatkan di dalam pernyataan `if` lainnya. Teknik ini digunakan ketika suatu kondisi perlu diperiksa terlebih dahulu sebelum program memeriksa kondisi berikutnya. Contohnya adalah pemeriksaan usia dan kepemilikan tiket sebelum seseorang diperbolehkan masuk ke sebuah konser. Program akan memeriksa usia terlebih dahulu, kemudian memeriksa tiket jika usia sudah memenuhi syarat. Selain menggunakan nested if, Rust juga menyediakan operator logika seperti `&&` (AND), `||` (OR), dan `!` (NOT) untuk menggabungkan atau membalik kondisi. Penggunaan percabangan ini membantu program menentukan tindakan berdasarkan situasi tertentu. Namun, terlalu banyak tingkatan `if` sebaiknya dihindari karena dapat membuat kode sulit dibaca dan dipahami.

## Attribute
- **Nested If:** Pernyataan `if` yang ditempatkan di dalam pernyataan `if` lainnya.
- **If:** Digunakan untuk memeriksa suatu kondisi.
- **Else:** Menjalankan kode ketika kondisi pada `if` bernilai salah (`false`).
- **Condition:** Pernyataan atau ekspresi yang menghasilkan nilai `true` atau `false`.
- **Boolean:** Tipe data yang memiliki dua nilai, yaitu `true` dan `false`.
- **Logical AND (`&&`):** Operator yang menghasilkan `true` jika kedua kondisi bernilai benar.
- **Logical OR (`||`):** Operator yang menghasilkan `true` jika setidaknya salah satu kondisi bernilai benar.
- **Logical NOT (`!`):** Operator yang membalik nilai kondisi, dari `true` menjadi `false` atau sebaliknya.
- **Comparison Operator (`>=`):** Operator untuk membandingkan dua nilai, misalnya memeriksa apakah usia sudah mencapai batas tertentu.
- **Variable:** Tempat untuk menyimpan data yang digunakan dalam pemeriksaan kondisi.
- **Println!:** Macro yang digunakan untuk menampilkan teks atau hasil program ke layar.

## Example
###  code snipet 1:  – Memeriksa Usia dan Kepemilikan Tiket

Contoh ini menunjukkan penggunaan nested if untuk memeriksa apakah seseorang sudah cukup umur dan memiliki tiket sebelum diperbolehkan masuk ke konser. Program akan memeriksa usia terlebih dahulu, kemudian memeriksa tiket jika usia sudah memenuhi syarat.

```rust
fn main() {
    let age = 20;
    let has_ticket = true;

    if age >= 18 {
        println!("You are old enough.");

        if has_ticket {
            println!("Welcome to the concert!");
        } else {
            println!("You need a ticket.");
        }
    } else {
        println!("You are too young.");
    }
}
```

**Output:**
```text
You are old enough.
Welcome to the concert!
```

###  code snipet 2: – Memeriksa Usia yang Belum Memenuhi Syarat

Contoh ini memperlihatkan kondisi ketika usia seseorang belum mencapai batas minimum. Karena kondisi `age >= 18` bernilai salah, program langsung menjalankan bagian `else` dan tidak memeriksa kondisi tiket di dalam nested if.

```rust
fn main() {
    let age = 16;
    let has_ticket = true;

    if age >= 18 {
        println!("You are old enough.");

        if has_ticket {
            println!("Welcome to the concert!");
        } else {
            println!("You need a ticket.");
        }
    } else {
        println!("You are too young.");
    }
}
```

**Output:**
```text
You are too young.
```

###  code snipet 3: – Menghitung Jumlah Bilangan Genap

Contoh ini menggabungkan perulangan dan operasi penjumlahan. Setiap bilangan genap yang ditemukan akan ditambahkan ke variabel `sum`.

```rust
fn main() {
    let mut sum = 0;

    for i in 1..=10 {
        if i % 2 == 0 {
            sum += i;
        }
    }

    println!("Jumlah bilangan genap: {}", sum);
}
```

**Output:**
```text
Jumlah bilangan genap: 30
```– Menggunakan Operator AND (&&)

Contoh ini menggunakan operator `&&` untuk menggabungkan dua kondisi dalam satu pernyataan `if`. Seseorang hanya dapat masuk ke konser jika sudah berusia minimal 18 tahun dan memiliki tiket.

```rust
fn main() {
    let age = 20;
    let has_ticket = true;

    if age >= 18 && has_ticket {
        println!("Welcome to the concert!");
    } else {
        println!("You cannot enter.");
    }
}
```

**Output:**
```text
Welcome to the concert!
```


### Code Snippet 4 – Menggunakan Operator OR (||)

Contoh ini menggunakan operator `||` untuk memeriksa apakah hari termasuk akhir pekan. Jika hari adalah Sabtu atau Minggu, program akan menampilkan pesan bahwa hari tersebut merupakan akhir pekan.

```rust
fn main() {
    let day = "Saturday";

    if day == "Saturday" || day == "Sunday" {
        println!("It is the weekend!");
    } else {
        println!("It is a weekday.");
    }
}
```

**Output:**
```text
It is the weekend!
```


###  code snipet 5:  – Menggunakan Operator NOT (!)

Contoh ini menggunakan operator `!` untuk membalik nilai kondisi. Karena variabel `is_raining` bernilai `false`, penggunaan `!is_raining` membuat kondisi menjadi `true`, sehingga program menampilkan pesan untuk pergi berjalan-jalan.

```rust
fn main() {
    let is_raining = false;

    if !is_raining {
        println!("Let's go for a walk.");
    }
}
```

**Output:**
```text
Let's go for a walk.
```

## Security and Privacy

Dalam menggunakan percabangan pada Rust, pengguna perlu memastikan bahwa setiap kondisi diperiksa dengan benar agar program tidak menghasilkan keputusan yang keliru. Data yang digunakan dalam pemeriksaan, seperti usia atau status kepemilikan tiket, sebaiknya berasal dari sumber yang dapat dipercaya. Informasi pribadi juga perlu dilindungi dan tidak ditampilkan sembarangan melalui perintah `println!()`. Selain itu, penggunaan nested if yang terlalu dalam sebaiknya dihindari karena dapat menyulitkan proses pemeriksaan dan pemeliharaan kode. Operator logika seperti `&&` dan `||` dapat digunakan untuk membuat kondisi lebih ringkas jika sesuai dengan kebutuhan program.

## Technical Summary
Nested If dalam Rust merupakan struktur percabangan yang memungkinkan suatu kondisi diperiksa di dalam kondisi lainnya. Struktur ini berguna ketika pemeriksaan kedua hanya perlu dilakukan setelah pemeriksaan pertama berhasil. Selain nested if, Rust menyediakan operator logika `&&` untuk memeriksa apakah dua kondisi sama-sama benar, `||` untuk memeriksa apakah salah satu kondisi benar, dan `!` untuk membalik nilai suatu kondisi. Pemilihan struktur percabangan perlu disesuaikan dengan kebutuhan program. Nested if cocok digunakan ketika setiap tahap pemeriksaan membutuhkan tindakan atau pesan yang berbeda, sedangkan operator logika dapat digunakan untuk menyederhanakan kondisi yang lebih sederhana.


## Spesifications

- **Programming Language:** Rust
- **Main Topic:** Nested If
- **Control Structure:** Conditional Statement
- **Main Keywords:** `if`, `else`
- **Logical Operators:** `&&`, `||`, `!`
- **Comparison Operator:** `>=`, `==`
- **Data Type:** Boolean, Integer, String
- **Output Function:** `println!()`
- **Variable Declaration:** `let`
- **Main Purpose:** Memeriksa beberapa kondisi dan menentukan tindakan berdasarkan hasil pemeriksaan.
- **Additional Concept:** Conditional Logic and Decision Making

## Compability

|| Komponen | Keterangan |
|---|---|
| Rust Compiler | Digunakan untuk menerjemahkan kode Rust menjadi program yang dapat dijalankan. |
| Rustc | Compiler resmi untuk bahasa pemrograman Rust. |
| Cargo | Perangkat untuk mengelola proyek, dependensi, dan proses pembangunan program Rust. |
| Visual Studio Code | Editor kode yang dapat digunakan untuk menulis program Rust dengan dukungan ekstensi. |
| IntelliJ IDEA dengan Rust Plugin | IDE yang dapat digunakan untuk mengembangkan program Rust. |
| W3Schools Try It Yourself | Fitur untuk mencoba dan menjalankan contoh kode secara langsung pada situs W3Schools. |


## Reference

W3Schools. (n.d.). *Rust nested if*. https://www.w3schools.com/rust/rust_if_else_nested.php
- W3Schools. (n.d.). *Rust if...else*. https://www.w3schools.com/rust/rust_if_else.php
