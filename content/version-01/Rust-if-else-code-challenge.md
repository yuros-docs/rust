---
date: 2026-12-29T03:37:00+07:00
title: "Rust If...Else Code Challenge"
group: "Rust"
sorts: 15
terms: "programming"
owner: "Lulu Nafisha Lauda"
description: "A practical code challenge guide covering Rust conditional expressions using if, else if, and else, including using if inside let statements."
---

## General
**Rust If...Else Code Challenge** adalah kumpulan latihan dan tantangan kode untuk menguji pemahaman mengenai percabangan kondisional (`if`, `else if`, dan `else`) di bahasa pemrograman **Rust**. Percabangan ini digunakan untuk menentukan blok kode mana yang akan dijalankan berdasarkan evaluasi nilai boolean (`true` atau `false`).

## Attribute
Berikut adalah aturan utama percabangan `if...else` di Rust:
1. **Tanpa Tanda Kurung di Kondisi**
   Tidak seperti JavaScript atau Kotlin, kondisi pada `if` di Rust tidak perlu dibungkus tanda kurung `(...)`.
2. **Harus Bertipe Boolean Murni**
   Rust tidak melakukan konversi otomatis dari angka atau string ke boolean; kondisi wajib menghasilkan `true` atau `false`.
3. **If sebagai Ekspresi (`let`)**
   Karena `if` di Rust adalah sebuah ekspresi, hasilnya dapat langsung disimpan ke dalam variabel menggunakan `let`, selama semua cabangnya mengembalikan tipe data yang sama.

## Example
Berikut adalah 5 contoh tantangan kode (*code challenge*) Rust If...Else beserta output-nya:

### code snipet 1
Tantangan `if` sederhana untuk memeriksa tingkat bahaya anomali:

```rust
fn main() {
    let danger_level = 8;

    if danger_level > 5 {
        println!("Peringatan: Tingkat anomali tinggi!");
    }
}
```

**Output:**
```text
Peringatan: Tingkat anomali tinggi!
```

### code snipet 2
Tantangan `if...else` untuk menentukan status keamanan lantai di Daydream Inc.:

```rust
fn main() {
    let floor = 3;

    if floor == 1 {
        println!("Lantai aman untuk evakuasi.");
    } else {
        println!("Lantai sedang dalam pengawasan Tim Keamanan 3.");
    }
}
```

**Output:**
```text
Lantai sedang dalam pengawasan Tim Keamanan 3.
```

### code snipet 3
Tantangan `else if` untuk menentukan laporan status agen:

```rust
fn main() {
    let stamina = 65;

    if stamina >= 80 {
        println!("Agent Grapes siap bertugas.");
    } else if stamina >= 50 {
        println!("Agent Grapes butuh istirahat singkat.");
    } else {
        println!("Agent Grapes harus segera dievakuasi.");
    }
}
```

**Output:**
```text
Agent Grapes butuh istirahat singkat.
```

### code snipet 4
Tantangan menggunakan `if...else` di dalam pernyataan `let` (*expression*):

```rust
fn main() {
    let mission_success = true;
    let status = if mission_success { "Selesai" } else { "Gagal" };

    println!("Status misi: {}", status);
}
```

**Output:**
```text
Status misi: Selesai
```

### code snipet 5
Tantangan menggabungkan kondisi dengan operator logika `&&` (AND):

```rust
fn main() {
    let has_mask = true;
    let cleared = true;

    if has_mask && cleared {
        println!("Akses ke ruang cctv diberikan.");
    } else {
        println!("Akses ditolak.");
    }
}
```

**Output:**
```text
Akses ke ruang cctv diberikan.
```

## Security and Privacy
Pastikan semua cabang kondisi (`if` / `else if` / `else`) menangani kasus yang tidak diharapkan (gunakan `else` sebagai *fallback* default) agar tidak terjadi celah logika seperti pemberian akses tanpa izin. Di Rust, pemeriksaan tipe data yang ketat pada waktu kompilasi juga mencegah *bug* umum akibat konversi tipe implisit.

## Technical Summary
Pada Rust, blok `if` dievaluasi dari atas ke bawah. Begitu satu kondisi bernilai `true`, blok kode tersebut dijalankan dan sisa cabang lainnya dilewati. Saat digunakan bersama `let`, kompiler `rustc` memastikan setiap cabang mengembalikan tipe data yang identik (misalnya sama-sama `&str` atau sama-sama `i32`).

## Spesifications
* **Sintaks Dasar:** `if kondisi { ... } else if kondisi_lain { ... } else { ... }`.
* **Tipe Kondisi:** Wajib berupa nilai `bool` (`true` atau `false`).
* **Ekspresi `let`:** Nilai terakhir di dalam blok tanpa titik koma (`;`) akan menjadi nilai kembalian ke variabel.
* **Konsistensi Tipe:** Semua cabang pada ekspresi `let ... = if ...` harus memiliki tipe data yang sama.

## Compability
* Didukung pada seluruh versi **Rust** (edisi 2015, 2018, 2021, dan 2024) di Windows, macOS, dan Linux melalui kompiler `rustc`.

## Reference
- W3Schools. (n.d.). *Rust If...Else*. Retrieved December 29, 2026, from https://www.w3schools.com/rust/rust_if_else.php
- The Rust Programming Language Book. (n.d.). *Control Flow*. Retrieved December 29, 2026, from https://doc.rust-lang.org/book/ch03-05-control-flow.html
