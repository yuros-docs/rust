---
date: 2026-12-28T09:00:00+07:00
title: "Rust Options"
group: "Rust"
sorts: "50"
terms: "programing"
owner: "Divania-Choirunnisa"
description: "explains Rust's Option enum, including Some and None, and how to handle optional values using match, if let, and default values."
---

## General
### Option
Terkadang sebuah nilai bisa tidak tersedia. Misal, kamu meminta elemen ke-10 dari sebuah vector, tetapi vector tersebut hanya mempunya 3 elemen.

Banyak bahasa pemrograman menggunakan nilai spesial yang disebut **null** yang berarti "tidak ada nilai". Jika programmer lupa memeriksa null, bisa mengakibatkan program membuat kesalahan.

Rust tidak memiliki null. Sebagai gantinya, Rust menggunakan **Option**.  Pada halaman <u>Enums</u>, telah dibahas bahwa varian enum dapat menyimpan data. `Option` merupakan enum dari Rust, dan memiliki 2 varian:
- `Some(value)` yang berarti ada nilai
- `None` yang berarti tidak ada nilai
Contohnya, metode `get()` pada vector mengembalikan sebuah `Option`.
**Contoh:**
```
let fruits = vec!["apple", "banana", "cherry];

println!("{:?}", fruits.get(0)); //Some("apple")
println!("{:?}, fruits.get(9)); //None
```
Bandingkan dengan `fruits[9]`, yang menghentikan program dan menghasilkan kesalahan (error) karena tidak ada elemen di index 9. `get()` tidak akan menghasilkan kesalahan. Dan akan mengembalikan `None` sebagai gantinya, sehingga kita bisa menentukan tindakan selanjutnya.

### Memeriksa nilai dengan match
Untuk menggunakan nilai yang ada di `Option`, perlu dicek terlebih dahulu apakan nilai tersebut `Some` atau `None`. Salah satunya dengan menggunakan `match`, sama seperti enum lainnya:
**Contoh:**
```
let fruits = vec!["apple", "banana", "cherry];

match fruit.get(1){
    Some(fruit) => println!("Found: {}", fruit);
    None => println!("No fruit at that position"),
}
```
Jika ada nilainya, `Some(fruit)` akan menyimpan nilai tersebut ke dalam variabel `fruit` agar bisa digunakan pada bagian tersebut.

Rust mengharuskan kita untuk menangani kedua kondisi tersebut. Jika bagian `None` dihapus, kode tidak akan dikompilasi. Dengan begitu, kita tidak akan lupa untuk memeriksa kondisi ketika nilai tidak tersedia

### if let
ketika kamu hanya ingin melakukan sesuatu yang terdapat nilainya, penggunaan `if let` lebih singkat dibandingkan `match`.
**Contoh:**
```
let fruits = vec!["apple", "banana", "cherry"];

if let Some(fruit) = fruits.get(2) {
    println!("The third fruit is {}", fruit);
}
```
Dibaca seperti ini: "jika `fruits.get(2)` adalah `Some(fruit)`, jalankan kode di dalamnya. Jika hasilnya `None`, lewati kode di dalamnya.

Bisa juga menambahkan blok `else`, yang akan menjalankan kode meskipun nilainya tidak tersedia.
**Contoh:**
```
let fruits = vec!["apple", "banana", "cherry"];

if let Some(fruit) = fruits.get(5) {
    println!("The sixth fruit is {}", fruit);
} else {
    println!("There is no sixth fruit);
}
```

**Catatan:** Metode `get()` pada <u>HashMap</u> juga mengembalikan `Option`. Itu sebabnya pada bab HashMap kita menggunakan `if let Some(city) = ...` untuk membaca suatu nilai.

### Mengembalikan suatu Option dari sebuah Fungsi
Fungsi yang kita buat sendiri juga bisa mengembalikan nilai berupa `Option`. Tulis `Option<i32>` sebagai tipe pengembalia, dimana `i32` sendiri merupakan tipe data dari nilai yang berada di dalam `Some`.

Sebagai contoh, kita tidak bisa membagi suatu angka dengan nol, maka fungsi ini akan mengembalikan `None` ketika `b` sama dengan `0`:
**Contoh:**
```
fn divide(a: i32, b: i32) -> Option<i32> {
    if b == 0 {
        None
    } else {
        Some(a / b)
    }
}

fn main() {
    match divide(10, 2){
        Some(result) => println!("10 / 2 = {}", result),
        None => println!("Cannot divide by zero")
    }
    match divide(10, 0) {
        Some(result) => println!(10 / 0 = {}", result),
        None => println!("Cannot divide by zero"),
    }
}
```
### Menggunakan Nilai Default
Metode `unwrap_or()` memberikan nilai yang ada di dalam `Some`, atau nilai bawaan jika hasilnya `None`. Di contoh ini, kita menggunakan fungsi `divide()` dari contoh di atas:
**Contoh:**
```
let x = divide(10, 2).unwrap_or(0);
let y = divide(10, 0).unwrap_or(0);

println!("x = {}", x); //5
println!("y = {}", y); //0
```
**Catatan:** Ada juga metode `unwrap()` yang berfungsi untuk mengambil nilai di dalam `Some`. Tetapi, metode tersebut akan menghentikan program jika nilainya berupa `None`, Pembahasan lebih lanjutnya ada di bab <u>Error Handling</u>.

## Attribute
Rust tidak menggunakan null. Sebagai gantinya, Rust memakai Option untuk menangani nilai yang tersedia `(Some)` dan nilai yang tidak tersedia `(None)`.

## Example
###  code snipet 1 - Option:
```
let mems = vec!["ohyul", "ryul", "woojin", "louis"];

println!("{:?}", mems.get(0)); //Some("ohyul")
println!("{:?}", mems.get(5)); //None
```
###  code snipet 2 -  Memeriksa nilai dengan match
```
let mems = vec!["ohyul", "ryul", "woojin", "louis"];

match mems.get(0){
    Some(mems) => println!("ini member lngshot: {}", mems),
    None => println!("tidak ditemukan krn memb lngshot cuma 4"),
}
```
###  code snipet 3 -  Memeriksa nilai dengan match
```
let mems = vec!["ohyul", "ryul", "woojin", "louis"];

match mems.get(5){
    Some(mems) => println!("ini member lngshot: {}", mems),
    None => println!("tidak ditemukan krn memb lngshot cuma 4"),
}
```
###  code snipet 4 - if let
```
let mems = vec!["ohyul", "ryul", "woojin", "louis"];

if let Some(mems) = mems.get(1) {
    println!("member kedua lngshot: {}", mems);
}
```
###  code snipet 5 - Penambahan blok `else`
```
let mems = vec!["ohyul", "ryul", "woojin", "louis"];

if let Some(mems) = mems.get(4) {
    println!("member kelima lngshot: {}", mems);
} else {
    println!("ga ada memb ke-5, lngshot cm 4 yg 5 newjeans");
}
```
## Security and Privacy

Tidak dibahas pada halaman ini

## Technical Summary

Option dapat diperiksa menggunakan `match` atau `if let`, dikembalikan melalui fungsi, dan ditangani dengan nilai bawaan menggunakan `unwrap_or()`.


## Spesifications

Tidak dibahas pada halaman ini

## Compability

| **Aspek** | **Kompabilitas** |
| ----------|------------------|
| Tidak dibahas di halaman ini | Tidak dibahas di halaman ini |

## Reference

W3Schools. (n.d.). *Rust Option*. https://www.w3schools.com/rust/rust_option.php




