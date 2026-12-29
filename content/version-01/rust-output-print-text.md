---
date: 2026-12-27T06:00:00+07:00
title: "Rust Output (Print Text)"
group: "Rust"
sorts: 26
terms: "Programing"
owner: Nayla Izzati
description: "An introduction to displaying text in, line breaks and basic output examples"
---

## General
Rush Output (Print Text) merupakan output dalam bahasa pemrograman rust. 
Output print text digunakan untuk menampilkan teks atau informasi melalui terminal. 
Terdapat dua jenis macro print text dalam bahasa rust, yaitu ``print!()``  dan ``println!()``. 
``print!()`` untuk menampilkan teks tanpa menambahkan baris baru secara otomatis, 
sedangkan ``println!()`` digunakan untuk menampilkan teks dan menambahkan baris baru setelahnya. 
Selain itu, karakter ``\n`` atau newline digunakan untuk membuat baris baru secara manual.


## Attribute
| Atribut | Keterangan |
|---|---|
|``Print!()`` | Menampilkan teks tanpa baris baru |
|``Println!()`` | Menampilkan teks dengan baris baru secara otomatis |
|``\n`` | Membuat baris baru secara manual |



## Example
###  code snipet 1  
    
    fn main() {
        println!("Daftar Kehadiran");

fungsi ``fn main ()``  merupakan fungsi utama yang menjadi titik awal program dijalankan, 
di dalam fungsi tersebut terdapat perintah ``println!()`` yang digunakan untuk menampilkan teks 
"Daftar Kehadiran" pada terminal. setelah teks berhasil ditampilkan, ``println!()`` secara otomatis
menambahkan baris baru setelahnya.
###  code snipet 2
    fn main(){
        println!("Daftar Kehadiran");
        println!("Yang Jungwon");
        println!("Park Sunghoon");
    {
penggunaan makro ``println!()`` dalam satu program, setiap penggunaan print akan menampilkan teks sesuai
dengan isi yang dituliskan di dalam tanda kurung. ``println!()`` akan menampilkan baris bari setelah mencetak
teks, setiap hasil teks yang ditampilkan akan ditempatkan pada baris yang berbeda.
###  code snipet 3
    fn main (){
        print!("Harga satu kotak pensil");
        print!("Rp. 25.000");
    {
penggunaan ``print!()`` untuk menampilkan teks pada terminal, dalam fugsi ``fn main ()`` terdapat dua
perintah ``print!()``. oleh karena itu, ketika perintah dijalankan, maka hasil yang ditampilkan pada terminal
ada pada baris yang sama.
###  code snipet 4
    fn main (){
        print!("Daftar Hadir\n");
        print!("Yang Jungwon");
    {
Karakter ``\n`` merupakan simbol untuk membuat teks ditampilkan pada baris baru, ketika program dijalankan
``print!()`` akan menampilkan teks Daftar Hadir terlebih dahulu. Setelah itu, karakter ``\n`` membuat baris baru.
perintah ``print!()`` kedua akan menampilkan teks Yang Jungwon pada baris baru yang sudah dibuat oleh karakter ``\n``.
###  code snipet 5
    fn main(){
        println!("Menu Kopi Kenangan\nKopi Kennangan Mantan");
    {
Karakter ``\n`` digunakan untuk memisahkan kalimat menjadi dua baris

## Security and Privacy
Penggunaan output print text dalam rust tidak berkaitan dengan pengelolaan keamanan dan privasi, karena fungsi utama output
print text adalah menampilkan informasi melalui terminal.

## Technical Summary
Rust menyediakan dua makro dalam output text print, yaitu ``print!()`` dan ``println!()``.  Keduanya memiliki fungsi yang sama, namun
perbedaan nya terletak pada penambahan baris baru dan mengatur tampiilan teks pada program. Selain itu, karakter ``\n`` digunakan 
untuk membuat baris baru secara manual.
 
## Spesifications

Tidak terdapat spesifikasi teknis khusus yang dibahas secara terpisah dalam halaman dokumentasi ini.

## Compability

Tidak terdapat kompatibilitas Rust Output dengan teknologi atau platform lain

## Reference
W3Schools. (n.d.). Output (print text). Retrieved 27 December 2026, from https://www.w3schools.com/rust/rust_output.php
