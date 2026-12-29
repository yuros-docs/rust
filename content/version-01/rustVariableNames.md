---
date: 2026-12-28T09:00:00+07:00
title: "Rust Variable Names"
group: "Rust"
sorts: 38
terms: "programing"
owner: "Divania-Choirunnisa"
description: "explains Rust variable naming rules, reserved keywords, snake_case conventions, and the importance of using clear and descriptive variable names."
---
## General
### Nama-nama variabel
Nama variabel yang baik dapat memberi tahu informasi yang disimpan. Misalnya ketika kita membaca nama variabel ```umur```, kita dapat langsung mengetahui informasi apa yang disimpan pada variabel tersebut tanpa harus melihat nilainya.

Rust mempunyai beberapa aturan tentang pemberian nama. Jika aturan tersebut tidak diikuti, program tidak akan berjalan. Rust juga mempunyai gaya penamaan yang diikuti oleh semua programmer Rust.

### Aturan Penamaan
- Nama bisa memuat dengan huruf, angka, dan garis bawah (_).
- Nama harus diawali dengan huruf atau garis bawah, bukan angka.
- Nama tidak bisa memuat spasi atau karakter khusus seperti tanda seru (!), tanda strip (-), atau tagar (#).
- Nama variabel merupakan *case-sensitive* artinya jika terdapat sedikit saja perbedaan pada penulisan nama, maka akan langsung dianggap sebagai 2 variabel yang berbeda (```umur``` dan ```Umur``` dianggan sebagai 2 variabel yang berbeda).
- Kata-kata yang sudah dicadangkan, misal kata kunci pada Rust seperti ```let```, ```fn ```, dan ```if``` tidak bisa digunakan sebagai nama variabel.
**Contoh:**
```
let age = 25;
let first_name = "John";
let player2 = "Liam";

println! (" {} ", age);
println! ("{}", first_name);
println! ("{}", player2);
```
### Nama-nama yang tidak bisa dipakai
Nama yang dimulai dengan angka menyebabkan error, karena Rust membaca itu sebagai angka.
**Contoh:**
```
let 2nd_place = "Liam"; // Error
println!("{}", 2nd_place);
```
Sebagai gantinya, awali nama variabel dengan abjad. Misal `second_place`.
Kondisi yang sama juga berlaku untuk kata kuni. Rust menggunakan kata-kata seperti `let`, `fn`, `if`, `else`, `match`, `loop`,`while`, `for`, `mut`, dan `const` sebagai kode tersendiri, oleh sebab itu kata-kata tersebut tidak bisa digunakan sebagai nama variabel.

### Gunakan Snake_Case
Ketika nama variabel terdiri lebih dari satu kata, Programmer Rust biasanya menulis semua hurufnya dengan huruf kecil dan menaruh garis bawah diantara kata. Gaya penamaan ini disebut `Snake_Case`:
| Style | Contoh | Digunakan untuk |
| ------|--------|---------------- |
| snake_case | `first_name`, `total_score` | Variabel dan fungsi |
| UPPER_SNAKE_CASE | `MAX_SPEED` | Konstanta |
| UpperCamelCase | `Person`, `Direction` | Structs dan enums (akan dipelajari nanti) |
Jika menggunakan gaya penamaan lain, misal `firstName`, program tetap bisa berjalan. Tetapi, ketika dikompilasi di komputer, compiler Rust akan memberi peringatan: `variable firstName should have a snake case name` (variabel `firstName` harus memakai gaya penamaan snake case ). Compiler juga menyarankan nama `first_name`.

### Pilih Nama yang Jelas
Nama singkat seperti `x` boleh saja dipakai untuk contoh sederhana, tetapi di program nyata, gunakan nama yang menjelaskan nilai yang disimpan. 
**Contoh:**
```
let minutes_per_hour = 60;
let hours = 3;
let total_minutes = minutes_per_hour * hours;

println! ("{} hours is {} minutes", hours, total_minutes);
```
Program yang sama dengan menggunakan nama-nama seperti `a`,`b`, dan `c` akan memberi hasil yang sama juga, tetapi akan lebih sulit untuk memahami kegunaannya.

## Attribute
Penamaan variabel Rust bersifat case-sensitive, tidak boleh diawali angka, dan tidak boleh menggunakan kata kunci yang dicadangkan.

## Example
###  code snipet 1 - Aturan Penamaan 
```
let nama = "Ohyul";
let posisi_di_grup = "Vokalis utama";
let posisi2 = "Leader";

println!("{}", nama);
println!("{}", posisi_di_grup);
println!("{}", posisi2); 
```
###  code snipet 2 - Aturan Penamaan
```
let nama = "Diva";
let bias = "Ohyul";
let bias_kedua = "Tom Welling";

println!("{}", nama);
println!("{}", bias);
println!("{}", bias_kedua);
```
###  code snipet 3 - Nama yang tidak bisa dipakai
```
let  1st_user = "Tom"; // Error
println!("{}", 1st_user);
```

###  code snipet 4 - Nama yang jelas
```
let kuota_mb_24jam = 700;
let hari = 7;
let total_kuota = kuota_mb_24jam * hari;

println!("pemakaian kuota {} hari sebanyak {} MB", hari, total_kuota);
```
###  code snipet 5 - Nama yang jelas
```
let nabung_per_hari = 10000;
let hari = 365;
let total_tabungan = nabung_per_hari * hari;

println!("Congrats! tabungan km di hari ke-{} sebanyak {} rupiah!!", hari, total_tabungan);
```
## Security and Privacy

Tidak dibahas pada halaman ini

## Technical Summary
Rust menggunakan snake_case untuk variabel dan fungsi, UPPER_SNAKE_CASE untuk konstanta, serta UpperCamelCase untuk struct dan enum.


## Spesifications

Tidak dibahas pada halaman ini

## Compability
| **Aspek** | **Kompabilitas** |
|----------|------------------- |
| Tidak dibahas pada halaman ini | Tidak dibahas pada halaman ini. | 

## Reference

W3Schools. (n.d.). *Rust Variable*. https://www.w3schools.com/rust/rust_variables_names.php
