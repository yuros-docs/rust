---
date: 2026-12-27 10:37:00 +0700
title: "Rust Constants"
group: "Rust"
sorts: 1
terms: "programming"
owner: "Firsya Faridah"
description: "How to create constants in Rust and how they differ from variables."
---

## General
Konstanta dipakai untuk menyimpan nilai yang tidak boleh berubah. Aturannya:
- Dibuat dengan kata kunci const
- Tipe datanya wajib ditulis, misalnya i32 atau char.
- Namanya disarankan memakai huruf kapital, seperti MAX_SPEED, supaya mudah dikenali. 
Ini kebiasaan, bukan kewajiban.

Beda dengan variabel:
- Nilai: variabel let bisa diubah jika memakai mut, sedangkan const tidak bisa diubah.
- Tipe data: pada let boleh tidak ditulis, sedangkan pada const wajib.

## Contoh dari w3school
Membuat Konstanta
fn main() {
    const BIRTHYEAR: i32 = 1980;
    const MINUTES_PER_HOUR: i32 = 60;
    println!("{}", BIRTHYEAR);
    println!("{}", MINUTES_PER_HOUR); 
}

Output:
1980
60

## Attribute
- Kata kunci: const
- Bentuk penulisan: const NAMA: tipe = nilai;
- Penamaan yang disarankan: huruf kapital dengan garis bawah
- Tingkat materi: pemula

## Example
1. Code snippet 1: jumlah hari dalam seminggu
fn main() {
    const HARI_PER_MINGGU: i32 = 7;
    println!("3 minggu = {} hari", 3 * HARI_PER_MINGGU);
}

Output:
3 minggu = 21 hari

jumlah hari dalam seminggu selalu tetap 

2. Code snippet 2: Menghitung luas lingkaran
fn main() {
    const PI: f64 = 3.14;
    let jari_jari = 10.0;
    println!("Luas: {}", PI * jari_jari * jari_jari);
}

Output:
Luas: 314

PI bertipe f64 karena berupa bilangan desimal.

3. Code snippet 3: Nilai minimum kelulusan
fn main() {
    const KKM: i32 = 75;
    let nilai = 80;
    println!("Lulus: {}", nilai >= KKM);
}

Output:
Lulus: true 

Batas kelulusan disimpan sebagai Konstanta

4. Code snippet 4: Harga tiket
fn main() {
    const HARGA_TIKET: u32 = 35000;
    let jumlah = 4;
    println("Total: {}", HARGA_TIKET * jumlah); 
}

Output:
Total: 140000

u32 dipakai untuk bilangan bulat yang tidak negatif. 

5. Code snippet 5: Simbol mata uang
fn main() {
    const SIMBOL: char = '$';
    let harga = 25;
    println!("Harga: {}{}", SIMBOL, harga);
}

Output:
Harga: $25

char menyimpan satu karakter dan ditulis dengan tanda kutip tunggal

## Security and Privacy
Konstanta tertanam di dalam program hasil kompilasi. Jangan menyimpan password, token, atau kunci rahasia sebagai konstanta.

## Technical Summary
- Nilai konstanta harus bisa dihitung saar kompilasi
- Konstanta tidak bisa memakai mut

## Spesifications
Aturan resmi konstanta dijelaskan dalam The Rust Reference, bagian Constant items.

## Compability
- Windows: Didukung
- Linux: Didukung
- MacOS: Didukung
- WebAssembly: Didukung dengan target tambahan

## Reference: W3Schools. (n.d.). *Rust constants*. https://www.w3schools.com/rust/rust_constants.php
