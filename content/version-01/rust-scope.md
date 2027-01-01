---
date: 2026-12-29T13:07:00+07:00
title: "Rust Scope"
group: "Rust"
sorts: 29
terms: "programing"
owner: Sarah Nabila Ramadhanti
description: "Comprehensive documentation regarding variable scope rules, code blocks, variable shadowing, technical specifications, and memory management in Rust."
---

## General

**Scope** (cakupan) dalam bahasa pemrograman Rust adalah aturan yang menentukan di bagian mana saja suatu variabel atau item dapat diakses dan dinyatakan valid di dalam program. Pada Rust, scope dibatasi secara ketat oleh pasangan kurung kurawal `{ }` yang membentuk sebuah blok kode (*block*).

Sebuah variabel hanya hidup mulai dari titik tempat ia dideklarasikan hingga blok kurung kurawal tempatnya berada berakhir. Begitu alur eksekusi keluar dari blok tersebut, variabel secara otomatis dianggap keluar dari cakupan (*out of scope*), tidak lagi dapat diakses, dan sumber daya memorinya akan segera dibersihkan oleh sistem *Ownership* Rust.

## Attribute

Berikut adalah konsep, mekanisme, dan elemen utama yang mengatur perilaku *Scope* di Rust:

* **Block Scope (`{ ... }`)**: Setiap pasangan kurung kurawal (baik pada fungsi, percabangan `if`, perulangan `loop`/`for`/`while`, maupun blok anonim) menciptakan lingkungan cakupan lokal yang terisolasi.
* **Function Scope**: Variabel yang dideklarasikan di dalam parameter atau tubuh fungsi bersifat lokal hanya untuk fungsi tersebut dan tidak terlihat dari luar.
* **Variable Shadowing (`let`)**: Kemampuan untuk mendeklarasikan ulang variabel dengan nama yang sama menggunakan kata kunci `let` di dalam cakupan yang sama atau cakupan bersarang (*nested scope*), sehingga nilai atau bahkan tipe datanya dapat ditransformasi dengan aman.
* **Drop Trait (`std::ops::Drop`)**: Mekanisme otomatis yang dipanggil oleh kompiler Rust tepat saat sebuah variabel mencapai akhir cakupannya untuk membebaskan memori.
* **Global / Static Scope (`const` & `static`)**: Deklarasi konstanta atau variabel statis di luar fungsi yang memiliki cakupan sepanjang seluruh siklus hidup program (`'static` lifetime).

## Example

Berikut adalah 5 contoh implementasi konsep *Scope* dan *Shadowing* di Rust menggunakan skenario yang berbeda:

### code snipet 1

Mendemonstrasikan **Function Scope** dan cara mengembalikan nilai dari fungsi agar data tetap bisa digunakan di cakupan pemanggil (`main`).

```rust
fn calculate_discount() -> i32 {
    let discount_rate = 15; // Hanya hidup di dalam calculate_discount
    discount_rate
}

fn main() {
    let applied_discount = calculate_discount();
    println!("Diskon yang diterapkan: {}%", applied_discount);
    // println!("{}", discount_rate); // Akan error karena discount_rate di luar scope
}
```

### code snipet 2

Menggunakan **Block Expression** (blok kurung kurawal mandiri) untuk membatasi cakupan variabel sementara dan langsung mengembalikan hasil komputasinya ke variabel luar.

```rust
fn main() {
    let final_price = {
        let base_price = 50_000;
        let tax = 5_000;
        base_price + tax // Ekspresi akhir tanpa titik koma mengembalikan nilai
    };

    println!("Total harga akhir: Rp{}", final_price);
}
```

### code snipet 3

Penerapan **Variable Shadowing** di dalam cakupan yang sama untuk mengubah tipe data variabel dari `String` menjadi `usize` tanpa perlu membuat nama variabel baru.

```rust
fn main() {
    let raw_input = "   rust_developer   ";
    let raw_input = raw_input.trim(); // Shadowing: menghapus spasi
    let raw_input = raw_input.len();  // Shadowing: berubah tipe menjadi angka (usize)

    println!("Panjang karakter username bersih: {}", raw_input);
}
```

### code snipet 4

Membedakan perilaku **Inner Scope** (cakupan dalam) dan **Outer Scope** (cakupan luar) ketika terjadi *shadowing* di dalam blok perulangan atau blok bersarang.

```rust
fn main() {
    let temperature = 24;

    {
        let temperature = temperature + 6; // Berlaku hanya di blok dalam
        println!("Suhu di dalam ruangan mesin: {}°C", temperature);
    }

    println!("Suhu normal ruangan luar: {}°C", temperature);
}
```

### code snipet 5

Cakupan variabel di dalam struktur perulangan `for`, di mana variabel iterasi terisolasi di setiap putaran dan tidak bocor ke luar blok perulangan.

```rust
fn main() {
    let items = ["Buku", "Pena", "Penghapus"];

    for item in items {
        let label = format!("Item: {}", item);
        println!("{}", label);
    }

    // Variabel 'item' dan 'label' sudah otomatis dihapus dari memori di sini
    println!("Semua daftar barang selesai diproses.");
}
```

## Security and Privacy

* **Pencegahan *Dangling Pointers* & *Use-After-Free***: Aturan *scope* di Rust terintegrasi langsung dengan *Borrow Checker*. Kompiler memastikan tidak ada referensi (*pointer*) yang bertahan lebih lama daripada cakupan data aslinya, sehingga celah keamanan memori kritis seperti *use-after-free* dicegah sepenuhnya saat kompilasi.
* **Isolasi Data Sensitif**: Dengan membatasi variabel sensitif (seperti kunci kriptografi atau token sesi) ke dalam blok cakupan `{ }` sekecil mungkin, memori yang ditempati variabel tersebut segera dilepaskan begitu blok selesai dieksekusi, mengurangi jendela waktu paparan data di RAM.
* **Immutability by Default pada Shadowing**: Berbeda dengan mutasi variabel (`mut`), *shadowing* menciptakan alokasi baru yang tetap bersifat *immutable* setelah transformasi selesai, mencegah modifikasi nilai yang tidak sah di baris kode berikutnya.

## Technical Summary

Secara teknis, manajemen *scope* di Rust beroperasi secara deterministik menggunakan prinsip **RAII** (*Resource Acquisition Is Initialization*). Kompiler menganalisis *Abstract Syntax Tree* (AST) dan *Control Flow Graph* (CFG) untuk menyisipkan instruksi pemanggilan fungsi `drop()` secara otomatis pada titik keluar setiap blok `{ }`. Tidak ada proses *Garbage Collector* (GC) yang berjalan di latar belakang, sehingga penentuan umur variabel tidak menimbulkan jeda *runtime*.

## Spesifications

* **Bahasa Pemrograman**: Rust (Edition 2015, 2018, 2021, 2024)
* **Jenis Scoping**: *Lexical Scoping* (Cakupan Leksikal / Statis berdasarkan struktur penulisan blok kode)
* **Alokasi Memori**: Variabel lokal berukuran tetap disimpan di *Stack*; data dinamis (seperti `String` atau `Vec`) dialokasikan di *Heap* dengan penunjuk di *Stack* yang dibersihkan saat keluar dari *scope*.
* **Overhead Runtime**: Nol (*Zero-cost abstraction* — pengecekan batas cakupan diselesaikan seluruhnya saat kompilasi)
* **Kata Kunci Terkait**: `let`, `const`, `static`, `fn`, `mod`

## Compability

Tabel berikut membandingkan mekanisme *Scope* dan *Shadowing* pada Rust dengan berbagai bahasa pemrograman lain:

| Bahasa Pemrograman | Mekanisme Scoping | Dukungan Variable Shadowing | Manajemen Pembersihan Akhir Scope |
| :--- | :--- | :--- | :--- |
| **Rust** | Lexical Block Scope (`{ }`) | Penuh (boleh ganti tipe data dengan `let`) | Deterministik otomatis via `Drop` saat kompilasi |
| **C / C++** | Lexical Block Scope (`{ }`) | Didukung pada blok bersarang (dilarang pada blok yang sama) | Manual (`free`/`delete`) atau RAII destruktor di C++ |
| **Java** | Block & Method Scope | Terbatas (tidak boleh *shadow* variabel lokal di blok bersarang) | Otomatis via *Garbage Collector* (non-deterministik) |
| **Python** | LEGB (Local, Enclosing, Global, Built-in) | Penuh (variabel bisa ditimpa kapan saja) | *Reference Counting* & *Garbage Collector* |
| **JavaScript (ES6+)** | Block Scope (`let`/`const`) & Function Scope (`var`) | Didukung pada blok bersarang | Otomatis via *Garbage Collector* |

## Reference

- The Rust Project Developers. (2024). *Variable bindings, scope, and shadowing – Rust by example*. Rust Docs. https://rust-lang.org
- Refsnes Data. (2024). *Rust scope*. W3Schools. https://w3schools.com

