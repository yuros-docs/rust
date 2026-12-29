---
date: 2026-12-29T09:00:00+07:00
title: "Rust Closures"
group: "Rust"
sorts: 60
terms: "programing"
owner: Mutiara Rengganis
description: "Penjelasan closure pada Rust beserta contoh kode dan outputnya"
---

## General

**Closure** adalah fungsi kecil tanpa nama. Closure dapat disimpan di dalam variabel, dipanggil seperti fungsi biasa, atau diberikan kepada fungsi dan *method* lain. Keistimewaannya, closure bisa memakai variabel yang ada di sekitarnya.

Closure cocok untuk tugas singkat, misalnya menghitung denda atau menyaring daftar buku.

## Attribute

| Atribut | Kegunaan | Contoh |
|---|---|---|
| `\| \|` | Tempat menulis parameter | `\|x\|` |
| Badan satu baris | Langsung menghasilkan nilai | `\|x\| x + 1` |
| Badan `{ }` | Dipakai jika kode lebih dari satu baris | `\|x\| { ... }` |
| Tipe parameter | Boleh ditulis, sering kali dapat ditebak oleh Rust | `\|a: i32\|` |
| *Capture* | Memakai variabel dari luar closure | `\|hari\| hari * tarif` |
| `retain()` | Mempertahankan item yang menghasilkan `true` | `v.retain(\|x\| *x > 0)` |

## Example

Semua contoh berikut telah dikompilasi dengan `rustc` 1.75.0.

###  code snipet 1

**Membuat Closure**

Parameter ditulis di antara dua garis vertikal. Tipe data boleh ditulis atau dibiarkan agar ditentukan oleh Rust.

```rust
fn main() {
    let tambah_satu = |x| x + 1;
    let tambah = |a: i32, b: i32| a + b;

    println!("{}", tambah_satu(5));
    println!("{}", tambah(2, 3));
}
```

Output:

```text
6
5
```

###  code snipet 2

**Closure Lebih dari Satu Baris**

Jika langkahnya lebih dari satu, kode dibungkus dengan kurung kurawal. Baris terakhir tanpa titik koma menjadi hasilnya.

```rust
fn main() {
    let hitung_denda = |hari: i32| {
        let tarif = 1000;
        hari * tarif
    };

    println!("Denda: Rp{}", hitung_denda(3));
}
```

Output:

```text
Denda: Rp3000
```

###  code snipet 3

**Menangkap Variabel Sekitar (Capture)**

Variabel `tarif` dibuat di luar closure, tetapi tetap bisa digunakan di dalamnya.

```rust
fn main() {
    let tarif = 1000;
    let hitung_denda = |hari: i32| hari * tarif;

    println!("Rp{}", hitung_denda(2));
    println!("Rp{}", hitung_denda(5));
}
```

Output:

```text
Rp2000
Rp5000
```

###  code snipet 4

**Fungsi Biasa Tidak Bisa Capture**

Contoh ini **sengaja salah**. Fungsi yang dibuat dengan `fn` tidak dapat memakai variabel `tarif` di sekitarnya.

```rust
fn main() {
    let tarif = 1000;

    fn hitung_denda(hari: i32) -> i32 {
        hari * tarif // Error
    }

    println!("{}", hitung_denda(2));
}
```

Output (pesan error dari kompiler):

```text
error[E0434]: can't capture dynamic environment in a fn item
 --> s4.rs:5:16
  |
5 |         hari * tarif // Error
  |                ^^^^^
  |
  = help: use the `|| { ... }` closure form instead

error: aborting due to previous error

For more information about this error, try `rustc --explain E0434`.
```

Solusinya adalah memakai closure seperti pada contoh 3.

###  code snipet 5

**Closure pada Method Vector**

`retain()` hanya menyisakan data yang memenuhi syarat. Closure menerima *reference* ke setiap item, sehingga nilainya diambil dengan `*`.

```rust
fn main() {
    let mut tahun_terbit = vec![1998, 2021, 2015, 2024, 2009];
    tahun_terbit.retain(|tahun| *tahun >= 2015);
    println!("{:?}", tahun_terbit);
}
```

Output:

```text
[2021, 2015, 2024]
```

## Security and Privacy

- **Data yang tertangkap:** closure dapat menyimpan data dari sekitarnya. Berhati-hatilah jika data itu sensitif, apalagi jika closure dikirim ke bagian program lain.
- **`retain()` mengubah data asli:** item yang tidak lolos akan dihapus. Buat salinan terlebih dahulu jika data lama masih diperlukan.
- **Perlindungan kompiler:** aturan *ownership* dan *borrowing* juga berlaku pada variabel yang ditangkap.

## Technical Summary

- Closure menangkap variabel dengan meminjam (`&` atau `&mut`) atau mengambil kepemilikan, sesuai kebutuhan.
- Kata kunci `move` memaksa closure mengambil variabel ke dalam dirinya. Untuk tipe seperti `i32`, nilainya disalin.
- Closure mengimplementasikan *trait* `FnOnce`, dan bergantung pada cara memakai variabel, juga `FnMut` atau `Fn`.
- Tipe parameter yang tidak ditulis ditentukan sekali dari pemakaian, sehingga satu closure tidak dapat dipakai untuk dua tipe berbeda.

## Spesifications

| Spesifikasi | Keterangan |
|---|---|
| Bahasa | Rust |
| Sintaks | `\|parameter\| ekspresi` |
| *Trait* terkait | `Fn`, `FnMut`, `FnOnce` |
| Ekstensi berkas | `.rs` |
| Diuji dengan | `rustc` 1.75.0 |

## Compability

| Teknologi | Dukungan | Keterangan |
|---|---|---|
| Iterator | Ya | Dipakai pada `map()`, `filter()`, dan lainnya |
| Vector | Ya | Dipakai pada `retain()`, `sort_by_key()`, dan lainnya |
| Thread | Ya | Umumnya memakai `move` |
| Function pointer `fn` | Sebagian | Hanya closure yang tidak menangkap variabel |
| WebAssembly | Ya | Memerlukan target Wasm |

## Reference

- Klabnik, S., & Nichols, C. (n.d.). *Closures: Anonymous functions that capture their environment*. In *The Rust programming language*. https://doc.rust-lang.org/book/ch13-01-closures.html
- W3Schools. (n.d.). *Rust closures*. https://www.w3schools.com/rust/rust_closures.php
