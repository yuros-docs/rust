---
date: 2026-12-27T02:00:00+07:00
title: "Rust Variables Code Challenge"
group: "Rust"
sorts: 37
terms: "Programing"
owner: Nayla Izzati
description: "An introduction to Rust variables, including variable declaration, naming rules"
---

## General
Variabel adalah wadah yang digunakan untuk menyimpan nilai data, seperti angka dan karakter. Variabel dideklarasikan menggunakan kata kunci ``let``, dan diikuti oleh nama variabel dan nilainya. Variabel dalam Rust tidak dapat diubah, digunakan kata kunci ``mut`` untuk mengubah variabel. Selain itu, untuk mempermudah penamaan variable. Maka, nama variabel dapat berisi huruf, angka, dan garis bawah.
## Attribute
| Atribut | Keterangan |
|---|---|
|``let`` | Digunakan untuk mendeklarasikan variabel |
|``mut`` | Mengubah nilai variabel |
|``{}`` | Berfungsi sebagai tempat untuk menampilkan nilai variabel di dalam ``println!()`` |
|``println()`` | Fugsi untuk menampilkan teks atau output |
|``snake_case`` | Aturan penamaan yang menggunakan huruf kecil dan garis bawah sebafai pemisah kata
|``Variable Namw`` | Identitas atau nama untuk mengenalu variabel yang menyimpan data |

## Example
###  code snipet 1
    let name = "Jake";
    println!("My name is {}", name);
output: 
```
My name is Jake
```
###  code snipet 2
    let mut x = 7;
    println!("Before: {}", x);
    x = 6;
    println!("After: {}", x);
output:
```
  Before: 7
  After: 6
```

## Reference
W3Schools. (n.d.). Rust variables. Retrieved 27 December 2026, from https://www.w3schools.com/rust/rust_variables.php

W3Schools. (n.d.). Rust variable names. Retrieved 27 December 2026, from https://www.w3schools.com/rust/rust_variables_names.php
