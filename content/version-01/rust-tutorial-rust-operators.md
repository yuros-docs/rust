---
date: 2026-12-29T09:00:00+07:00
title: "Rust Operators"
group: "Rust"
sorts: 24
terms: "programing"
owner: "Ghina Tsawab"
description: "A guide to arithmetic, assignment, comparison, and logical operators in Rust, with code examples, security considerations, and platform compatibility."
---

## General

Operator adalah simbol untuk mengolah nilai dan variabel. Dokumentasi ini membahas empat kelompok operator di Rust: aritmetika, penugasan (*assignment*), perbandingan, dan logika.

Pembagian dua bilangan bulat membuang bagian desimal, sehingga `10 / 3` menghasilkan `3`. Untuk hasil desimal, gunakan *float*, misalnya `10.0 / 3.0`. Variabel yang nilainya akan diubah harus dideklarasikan dengan `let mut`.

## Attribute

| Kelompok | Fungsi | Simbol | Tipe hasil |
|---|---|---|---|
| Aritmetika | Hitungan dasar | `+` `-` `*` `/` `%` | Angka |
| Penugasan | Memberi atau memperbarui nilai | `=` `+=` `-=` `*=` `/=` `%=` | `()` |
| Perbandingan | Membandingkan nilai | `==` `!=` `>` `<` `>=` `<=` | `bool` |
| Logika | Mengolah nilai boolean | `&&` `\|\|` `!` | `bool` |

## Example

Setiap `code snipet` memuat satu contoh dari tiap kelompok: (A) aritmetika, (B) penugasan, (C) perbandingan, dan (D) logika.

###  code snipet 1

```rust
fn main() {
    // A. Total belanja (+)
    let buku = 25000;
    let pena = 5000;
    println!("Total: {}", buku + pena); // Total: 30000

    // B. Menambah skor (+=)
    let mut skor = 50;
    skor += 20;
    println!("{}", skor); // 70

    // C. Cek PIN (==)
    let pin = 1234;
    println!("{}", pin == 1234); // true

    // D. Login (&&)
    let username_benar = true;
    let password_benar = false;
    println!("{}", username_benar && password_benar); // false
}
```

###  code snipet 2

```rust
fn main() {
    // A. Uang kembalian (-)
    let bayar = 50000;
    let harga = 32000;
    println!("Kembalian: {}", bayar - harga); // Kembalian: 18000

    // B. Stok berkurang (-=)
    let mut stok = 100;
    stok -= 35;
    println!("{}", stok); // 65

    // C. Jawaban berbeda (!=)
    let jawaban = "B";
    println!("{}", jawaban != "C"); // true

    // D. Hari libur (||)
    let sabtu = true;
    let minggu = false;
    println!("{}", sabtu || minggu); // true
}
```

###  code snipet 3

```rust
fn main() {
    // A. Luas persegi panjang (*)
    let panjang = 8;
    let lebar = 5;
    println!("Luas: {}", panjang * lebar); // Luas: 40

    // B. Bakteri berlipat ganda (*=)
    let mut bakteri = 1;
    for _ in 0..5 {
        bakteri *= 2;
    }
    println!("{}", bakteri); // 32

    // C. Melebihi batas kecepatan (>)
    let kecepatan = 55;
    println!("{}", kecepatan > 60); // false

    // D. Membalik nilai (!)
    let hujan = false;
    println!("Bisa jalan kaki: {}", !hujan); // Bisa jalan kaki: true
}
```

###  code snipet 4

```rust
fn main() {
    // A. Rata-rata dengan desimal (/)
    let total = 255.0;
    let jumlah = 3.0;
    println!("Rata-rata: {}", total / jumlah); // Rata-rata: 85

    // B. Membagi tagihan (/=)
    let mut tagihan = 120000;
    tagihan /= 4;
    println!("{}", tagihan); // 30000

    // C. Suhu dingin (<)
    let suhu = 18;
    println!("{}", suhu < 20); // true

    // D. Rentang nilai (&& dengan perbandingan)
    let nilai = 78;
    println!("Grade B: {}", nilai >= 70 && nilai < 80); // Grade B: true
}
```

###  code snipet 5

```rust
fn main() {
    // A. Cek ganjil atau genap (%)
    let angka = 17;
    println!("Sisa: {}", angka % 2); // Sisa: 1 (ganjil)

    // B. Sisa menit (%=)
    let mut menit = 135;
    menit %= 60;
    println!("{}", menit); // 15

    // C. Kelulusan dan kuota (>= dan <=)
    let nilai = 70;
    let peserta = 32;
    println!("Lulus: {}", nilai >= 70); // Lulus: true
    println!("Kuota cukup: {}", peserta <= 30); // Kuota cukup: false

    // D. Gabungan ||, &&, dan !
    let member = false;
    let belanja = 200000;
    let diblokir = false;
    println!("Diskon: {}", (member || belanja > 150000) && !diblokir); // Diskon: true
}
```

## Security and Privacy

- **Integer overflow.** Pada mode *debug*, overflow menyebabkan *panic*. Pada mode *release*, secara bawaan nilainya berputar (*wrap*). Gunakan `checked_add`, `checked_sub`, `checked_mul`, atau `saturating_add` untuk data penting seperti uang dan stok.
- **Pembagian dengan nol.** Pada bilangan bulat, `/` dan `%` dengan pembagi nol menyebabkan *panic*. Gunakan `checked_div` atau periksa pembaginya.
- **Ketelitian float.** Jangan membandingkan hasil perhitungan *float* dengan `==` secara langsung. Untuk uang, simpan dalam bilangan bulat.
- **Logika akses.** Beri tanda kurung pada gabungan `&&`, `||`, dan `!` agar aturan izin tidak salah dibaca.
- **Data rahasia.** Contoh PIN hanya untuk pembelajaran. Jangan menulis PIN atau kata sandi langsung di kode maupun mencetaknya ke log.

## Technical Summary

- `&&` dan `||` bersifat *short-circuit*: sisi kanan tidak dievaluasi jika hasil sudah ditentukan sisi kiri.
- Rust tidak mengonversi tipe angka secara otomatis. Operasi `i32 + f64` menghasilkan galat kompilasi, sehingga perlu `as` atau `f64::from`.
- Rust tidak memiliki operator `++` dan `--`. Gunakan `+= 1` dan `-= 1`.
- Penugasan menghasilkan nilai `()`, sehingga tidak dapat dirangkai seperti `a = b = 1` dengan tipe angka.
- Banyak operator dapat di-*overload* melalui *trait* di `std::ops` dan `std::cmp`.

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Rust |
| Versi stabil terbaru | 1.101.0 (dirilis 24 Desember 2026) |
| Edisi terbaru | Rust 2024 |
| Pengembang | The Rust Project |
| Jenis konstruksi | Ekspresi operator |
| Ekstensi file | `.rs` |
| Alat build | Cargo |

## Compability

| Teknologi | Dukungan operator | Catatan |
|---|---|---|
| Linux | Ya | Melalui `rustc` dan Cargo |
| Windows | Ya | Melalui `rustc` dan Cargo |
| macOS | Ya | Melalui `rustc` dan Cargo |
| WebAssembly | Ya | Memerlukan target Wasm |
| Embedded (`no_std`) | Ya | Operator dasar tersedia di `core` |
| C / C++ (FFI) | Sebagian | Operator tidak dibagikan lintas bahasa; data bertukar melalui fungsi FFI |

## Reference

- The Rust Project. (n.d.). *Operator expressions*. The Rust Reference. https://doc.rust-lang.org/reference/expressions/operator-expr.html
- The Rust Release Team. (2026, December 24). *Announcing Rust 1.101.0*. Rust Blog. https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/
