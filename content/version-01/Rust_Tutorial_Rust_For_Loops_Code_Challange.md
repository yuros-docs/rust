---
date: 2026-12-24T09:00:00+07:00
title: Rust For Loop Code Challange
group: Rust
sorts: 1
terms: programing
owner: Ammadhita Aurelia Putri
description: Penjelasan mengenai penggunaan for loop dalam bahasa pemrograman Rust untuk melakukan perulangan, menemukan bilangan genap, dan menghitung jumlah bilangan.
---

## General
Rust For Loop Code Challenge merupakan latihan pemrograman yang bertujuan untuk menguji pemahaman pengguna mengenai penggunaan perulangan `for` dalam bahasa Rust. Tantangan ini memiliki tema "Even Numbers and a Sum", yaitu menemukan bilangan genap dan menghitung jumlahnya. Dalam Rust, `for` digunakan untuk menjalankan suatu blok kode secara berulang berdasarkan rentang angka atau kumpulan data tertentu. Penggunaan `for` juga dapat dikombinasikan dengan kondisi `if` untuk memeriksa bilangan genap, serta variabel untuk menyimpan hasil penjumlahan. Dengan latihan ini, pengguna dapat memahami cara kerja perulangan dan menerapkannya untuk menyelesaikan permasalahan sederhana.

## Attribute
- **Rust:** Bahasa pemrograman yang digunakan untuk membuat program.
- **For Loop:** Struktur perulangan untuk menjalankan kode beberapa kali.
- **In:** Kata kunci yang digunakan untuk menentukan rentang atau kumpulan data yang akan diulang.
- **Range (`..`):** Operator untuk menentukan rentang angka, tetapi angka terakhir tidak ikut dihitung.
- **Inclusive Range (`..=`):** Operator rentang yang menyertakan angka terakhir.
- **Iterator:** Mekanisme untuk membaca setiap nilai dalam suatu kumpulan data secara berurutan.
- **If:** Kondisi untuk memeriksa apakah suatu pernyataan benar atau salah.
- **Modulo (`%`):** Operator untuk mendapatkan sisa hasil pembagian.
- **Even Numbers:** Bilangan genap yang dapat dibagi dua tanpa menghasilkan sisa.
- **Sum:** Hasil penjumlahan dari beberapa bilangan.
- **Break:** Perintah untuk menghentikan perulangan.
- **Continue:** Perintah untuk melewati satu putaran perulangan dan melanjutkan ke putaran berikutnya.
- **Println!:** Macro untuk menampilkan teks atau nilai ke layar.

## Example
###  code snipet 1: – Menampilkan Angka Menggunakan For Loop

Contoh ini menunjukkan penggunaan `for` untuk menampilkan angka dari 1 sampai 5. Rentang `1..6` berarti perulangan dimulai dari angka 1 dan berhenti sebelum angka 6.

```rust
fn main() {
    for i in 1..6 {
        println!("Angka: {}", i);
    }
}
```

**Output:**
```text
Angka: 1
Angka: 2
Angka: 3
Angka: 4
Angka: 5
```

###  code snipet 2: – Menampilkan Bilangan Genap

Contoh ini menggunakan `for` dan kondisi `if` untuk memeriksa bilangan genap. Operator `% 2` digunakan untuk mengetahui apakah suatu angka dapat dibagi dua tanpa sisa.

```rust
fn main() {
    for i in 1..=10 {
        if i % 2 == 0 {
            println!("{}", i);
        }
    }
}
```

**Output:**
```text
2
4
6
8
10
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
```

### Code Snippet 4 – Menampilkan Bilangan Genap dan Hasil Penjumlahannya

Contoh ini menggabungkan dua proses, yaitu menampilkan seluruh bilangan genap dan menghitung jumlah keseluruhannya.

```rust
fn main() {
    let mut sum = 0;

    for i in 1..=10 {
        if i % 2 == 0 {
            println!("Bilangan genap: {}", i);
            sum += i;
        }
    }

    println!("Total jumlah: {}", sum);
}
```

**Output:**
```text
Bilangan genap: 2
Bilangan genap: 4
Bilangan genap: 6
Bilangan genap: 8
Bilangan genap: 10
Total jumlah: 30
```


###  code snipet 5:  – Menggunakan Break dan Continue pada For Loop

Contoh ini memperlihatkan penggunaan `continue` untuk melewati angka tertentu dan `break` untuk menghentikan perulangan sebelum selesai.

```rust
fn main() {
    for i in 1..=10 {
        if i == 3 {
            continue;
        }

        if i == 7 {
            break;
        }

        println!("{}", i);
    }
}
```

**Output:**
```text
1
2
4
5
6
```

## Security and Privacy

Dalam menggunakan bahasa pemrograman Rust, pengguna perlu memperhatikan keamanan kode dan data yang digunakan. Pastikan program tidak memproses informasi pribadi tanpa alasan yang jelas. Selain itu, perhatikan penggunaan variabel dan kondisi agar program tidak menghasilkan kesalahan saat dijalankan. Rust memiliki sistem keamanan memori yang membantu mengurangi risiko kesalahan pengelolaan memori. Pengguna juga disarankan untuk menggunakan sumber pembelajaran dan perangkat pemrograman yang tepercaya.

## Technical Summary
Rust For Loop merupakan salah satu struktur perulangan yang digunakan untuk menjalankan kode berdasarkan rentang angka atau kumpulan data. Perulangan ini menggunakan kata kunci `for` dan `in`, sehingga pengguna tidak perlu mengatur nilai penghitung secara manual. Operator `..` digunakan untuk rentang yang tidak menyertakan angka terakhir, sedangkan `..=` digunakan untuk menyertakan angka terakhir. Dalam penerapannya, `for` dapat dikombinasikan dengan kondisi `if`, operator modulo (`%`), dan variabel penjumlahan untuk menemukan serta menghitung bilangan genap. Selain itu, Rust menyediakan perintah `break` dan `continue` untuk mengatur jalannya perulangan.


## Spesifications

- **Programming Language:** Rust
- **Loop Structure:** For Loop
- **Main Keywords:** `for`, `in`, `if`, `break`, `continue`
- **Range Operator:** `..` dan `..=`
- **Arithmetic Operator:** `%` dan `+=`
- **Output Function:** `println!()`
- **Variable Declaration:** `let` dan `let mut`
- **Data Type:** Integer (`i32` atau tipe bilangan bulat lainnya)
- **Main Topic:** Even Numbers and a Sum
- **Purpose:** Menemukan bilangan genap dan menghitung hasil penjumlahannya.

## Compability

| Komponen | Keterangan |
|---|---|
| Rust Compiler | Digunakan untuk menerjemahkan dan menjalankan kode Rust. |
| Rustc | Compiler resmi untuk bahasa pemrograman Rust. |
| Cargo | Perangkat untuk mengelola proyek, dependensi, dan proses pembangunan program Rust. |
| Visual Studio Code | Editor kode yang dapat digunakan untuk menulis program Rust dengan dukungan ekstensi. |
| IntelliJ IDEA dengan Rust Plugin | IDE yang dapat digunakan untuk mengembangkan program Rust. |
| W3Schools Try It Yourself | Fitur untuk mencoba dan menjalankan contoh kode secara langsung pada situs W3Schools. |

## Reference

W3Schools. (n.d.). *Rust for loop code challenge*. https://www.w3schools.com/rust/rust_challenges_loops_for.php
