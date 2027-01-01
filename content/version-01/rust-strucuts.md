---
date: 2026-12-28T12:00:00+07:00
title: "Rust Structs"
group: "Rust"
sorts: 51
terms: "programing"
owner: "Davina Shafa Malika"
description: "How to create, access, and modify structs in Rust"
---

## General

Struct (kependekan dari *structure*) adalah tipe data buatan sendiri untuk mengelompokkan beberapa nilai yang saling berhubungan, misalnya nama dan usia seseorang.

### Membuat Struct
Struct dideklarasikan dengan kata kunci `struct`. Data di dalamnya disebut **field**. Field mirip variabel, tetapi merupakan bagian dari struct.

```rust
struct Siswa {
    nama: String,
    umur: u32,
}
```

### Membuat Objek dan Mengakses Field
Setelah struct dibuat, kita bisa membuat objek (instance) darinya, lalu membaca isinya dengan tanda titik (`.`).

```rust
let s = Siswa { nama: String::from("Rina"), umur: 16 };
println!("{} berumur {} tahun", s.nama, s.umur);
```

### Mengubah Field
Nilai field hanya bisa diubah jika objeknya dideklarasikan dengan `mut`.

```rust
let mut s = Siswa { nama: String::from("Rina"), umur: 16 };
s.umur = 17;
```

### Manfaat Struct
Data terkait tersusun rapi, kode lebih mudah dibaca dan dirawat, dan benda nyata seperti pengguna, buku, atau mobil lebih mudah digambarkan.

## Attribute

| Informasi | Keterangan |
|---|---|
| Topik | Struct |
| Bahasa | Rust |
| Tingkat | Pemula |
| Prasyarat | Variabel, tipe data, dan `String` |
| Jalur materi | RUST DATA STRUCTURES → Rust Structs |

## Example

###  code snipet 1: Data Buku
```rust
struct Buku {
    judul: String,
    halaman: u32,
}

fn main() {
    let buku = Buku { judul: String::from("Belajar Rust"), halaman: 120 };
    println!("{} ({} halaman)", buku.judul, buku.halaman);
}
```

###  code snipet 2: Mengurangi Stok Produk
```rust
struct Produk {
    nama: String,
    stok: u32,
}

fn main() {
    let mut produk = Produk { nama: String::from("Pensil"), stok: 10 };
    produk.stok -= 3;
    println!("Sisa {}: {}", produk.nama, produk.stok);
}
```

###  code snipet 3: Struct sebagai Parameter Fungsi
```rust
struct PersegiPanjang {
    panjang: u32,
    lebar: u32,
}

fn luas(p: &PersegiPanjang) -> u32 {
    p.panjang * p.lebar
}

fn main() {
    let kotak = PersegiPanjang { panjang: 8, lebar: 5 };
    println!("Luas: {}", luas(&kotak));
}
```

###  code snipet 4: Daftar Nilai Siswa
```rust
struct Nilai {
    nama: String,
    skor: u32,
}

fn main() {
    let daftar = vec![
        Nilai { nama: String::from("Andi"), skor: 80 },
        Nilai { nama: String::from("Sari"), skor: 65 },
    ];

    for n in &daftar {
        let status = if n.skor >= 75 { "Lulus" } else { "Remedial" };
        println!("{}: {}", n.nama, status);
    }
}
```

###  code snipet 5: Menyalin Pengaturan dari Objek Lain
Sintaks `..` mengisi field yang tidak ditulis dengan nilai dari objek lain.
```rust
struct Akun {
    nama: String,
    level: u32,
    aktif: bool,
}

fn main() {
    let a = Akun { nama: String::from("Budi"), level: 1, aktif: true };
    let b = Akun { nama: String::from("Dewi"), ..a };
    println!("{} level {} aktif {}", b.nama, b.level, b.aktif);
}
```

## Security and Privacy

- Struct bisa menampung data pribadi. Jangan mencetak data sensitif seperti kata sandi ke layar atau log.
- Field bersifat privat di luar modul tempat struct dibuat, kecuali diberi `pub`. Ini membantu membatasi akses, tetapi bukan enkripsi.

## Technical Summary

- `mut` berlaku untuk seluruh objek, tidak bisa hanya untuk satu field.
- Semua field harus diisi saat objek dibuat.
- Sintaks `..` dapat memindahkan (*move*) field bertipe seperti `String` jika field itu tidak diisi ulang.

## Spesifications

- Bahasa: Rust
- Fitur: kata kunci `struct`
- Pemasangan tambahan: tidak perlu library luar

## Compability

| Teknologi | Dukungan | Keterangan |
|---|---|---|
| Compiler `rustc` dan Cargo | Ya | Fitur bawaan bahasa |
| `impl` (method) | Ya | Menambahkan fungsi pada struct |
| `Vec` | Ya | Menyimpan banyak objek struct |
| Serde | Perlu library | Mengubah struct ke format seperti JSON |

## Reference

- Rust Project. (n.d.). *Defining and instantiating structs*. The Rust programming language. Retrieved December 28, 2026, from https://doc.rust-lang.org/book/ch05-01-defining-structs.html
- W3Schools. (n.d.). *Rust structs*. Retrieved December 28, 2026, from https://www.w3schools.com/rust/rust_structs.php
