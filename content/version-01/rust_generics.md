---
date: 2026-12-27T22:52:00+07:00
title: "Generik pada Rust (Rust Generics)"
group: "Rust"
sorts: 61
terms: "programming, rust, generics, trait bounds, generic structs"
owner: "Muhammad Syafiq Misy'al"
description: "A comprehensive guide to using Generics in the Rust programming language for writing flexible, reusable, and type-safe code."
---

## General

Dalam pemrograman, menulis ulang logika kode yang sama persis hanya karena perbedaan tipe data (misalnya membuat fungsi terpisah untuk `i32` dan `f64`) sangat memakan waktu dan rentan terhadap kesalahan manusia. **Generics** hadir di Rust sebagai solusi agar pengembang dapat menulis satu blok kode yang fleksibel dan dapat digunakan kembali (*reusable*) untuk berbagai macam tipe data yang berbeda.

Dengan menggunakan *generics*, Anda mengganti tipe data spesifik dengan sebuah penampung sementara (*placeholder*), umumnya dilambangkan dengan huruf `<T>`. Saat program dikompilasi, Rust secara otomatis akan mengganti `T` dengan tipe data asli yang sesuai berdasarkan nilai yang Anda masukkan, tanpa mengorbankan performa maupun keamanan tipe (*type safety*).

## Attribute

Berikut adalah konsep dan komponen utama yang dibahas dalam materi Rust Generics:

* **Type Parameter (`<T>`)**: Parameter tipe yang ditulis di dalam tanda kurung sudut (`< >`) setelah nama fungsi atau *struct*. Huruf `T` (singkatan dari *Type*) bertindak sebagai perwakilan tipe data dinamis seperti `i32`, `f64`, atau `char`.
* **Generic Functions**: Fungsi yang menerima parameter dan/atau mengembalikan nilai dengan tipe generik `T`, memungkinkan satu fungsi memproses berbagai tipe data.
* **Trait Bounds (`T: PartialOrd`)**: Batasan perilaku pada tipe generik. Karena `T` bisa berupa tipe apa saja, Rust memerlukan *trait bound* (seperti `PartialOrd` untuk operasi perbandingan `>` dan `<`) guna memastikan tipe data yang masuk memang mendukung operasi di dalam fungsi tersebut.
* **Generic Structs (`struct Point<T>`)**: Struktur data yang field-nya menggunakan tipe generik. Jika dua *field* menggunakan tipe `T` yang sama, maka saat inisialisasi keduanya wajib memiliki tipe data yang identik (tidak boleh mencampur `i32` dan `f64` pada satu `T`).
* **Built-in Generics (`Vec<T>`, `Option<T>`, `Result<T, E>`)**: Tipe bawaan pustaka standar Rust yang sejatinya menerapkan konsep generik di balik layar untuk menampung berbagai variasi tipe data.

## Example

Berikut adalah 5 contoh kode Rust yang mendemonstrasikan penerapan *Generics* beserta variasi penggunaannya lengkap dengan output-nya.

### Code Snippet 1: Generic Function dengan Trait Bound (`PartialOrd`)

Contoh utama dari materi untuk mencari nilai terbesar di antara dua nilai dengan tipe data yang berbeda-beda (`i32`, `f64`, dan `char`) menggunakan satu fungsi generik.

```rust
fn bigger<T: PartialOrd>(a: T, b: T) -> T {
  if a > b { a } else { b }
}

fn main() {
  println!("{}", bigger(5, 10));
  println!("{}", bigger(2.5, 1.5));
  println!("{}", bigger('a', 'z'));
}
```

**Output:**

```text
10
2.5
z
```

### Code Snippet 2: Generic Struct dengan Satu Tipe Parameter (`Point<T>`)

Mendefinisikan struktur koordinat `Point<T>` di mana atribut `x` dan `y` memiliki tipe generik `T` yang seragam.

```rust
struct Point<T> {
  x: T,
  y: T,
}

fn main() {
  let a = Point { x: 5, y: 10 };
  let b = Point { x: 1.5, y: 4.25 };

  println!("a = ({}, {})", a.x, a.y);
  println!("b = ({}, {})", b.x, b.y);
}
```

**Output:**

```text
a = (5, 10)
b = (1.5, 4.25)
```

### Code Snippet 3: Generic Struct dengan Dua Tipe Parameter (`Pair<T, U>`)

Jika Anda ingin mengizinkan dua *field* memiliki tipe data yang berbeda secara bersamaan, Anda dapat mendeklarasikan dua parameter tipe generik seperti `<T, U>`.

```rust
struct Pair<T, U> {
  first: T,
  second: U,
}

fn main() {
  let mixed = Pair { first: 100, second: "Seratus" };
  println!("Angka: {}, Teks: {}", mixed.first, mixed.second);
}
```

**Output:**

```text
Angka: 100, Teks: Seratus
```

### Code Snippet 4: Generic Function untuk Menukar Dua Nilai (*Swap*)

Contoh fungsi generik tanpa memerlukan *trait bound* karena hanya memindahkan kepemilikan (*ownership*) nilai di dalam *tuple*.

```rust
fn swap<T, U>(a: T, b: U) -> (U, T) {
  (b, a)
}

fn main() {
  let (word, num) = swap(42, "Rust");
  println!("Setelah ditukar -> Teks: {}, Angka: {}", word, num);
}
```

**Output:**

```text
Setelah ditukar -> Teks: Rust, Angka: 42
```

### Code Snippet 5: Penggunaan Built-in Generics (`Vec<T>` dan `Option<T>`)

Implementasi generik bawaan Rust menggunakan `Vec<T>` untuk menyimpan daftar elemen dan `Option<T>` untuk menangani kemungkinan nilai kosong secara aman.

```rust
fn get_first<T>(list: &Vec<T>) -> Option<&T> {
  if list.is_empty() {
    None
  } else {
    Some(&list[0])
  }
}

fn main() {
  let numbers = vec![10, 20, 30];
  let words = vec!["Halo", "Dunia"];

  println!("Angka pertama: {:?}", get_first(&numbers));
  println!("Kata pertama: {:?}", get_first(&words));
}
```

**Output:**

```text
Angka pertama: Some(10)
Kata pertama: Some("Halo")
```

## Security and Privacy

* **Zero-Cost Abstraction & Type Safety**: Rust melakukan proses *monomorphization* saat kompilasi, yaitu mengubah kode generik menjadi kode spesifik untuk setiap tipe data yang digunakan. Hal ini memastikan tidak ada *overhead* performa saat *runtime* sekaligus mencegah kerentanan *type confusion* atau *buffer overflow* akibat kesalahan pencampuran tipe data.
* **Penegakan Kontrak Perilaku melalui Trait Bounds**: Dengan mewajibkan deklarasi *trait bound* (seperti `T: PartialOrd`), kompiler mencegah eksekusi operasi ilegal pada tipe data yang tidak mendukungnya, sehingga potensi *crash* atau perilaku tidak terduga (*undefined behavior*) pada memori tertutup rapat sejak tahap kompilasi.

## Technical Summary

* **Sintaks Deklarasi**: Parameter tipe selalu ditempatkan di dalam kurung sudut `<T>` tepat setelah nama fungsi, *struct*, atau *enum*.
* **Kompilasi Monomorphization**: Kompiler Rust mendeteksi pemanggilan fungsi generik (misalnya `bigger(5, 10)` dan `bigger('a', 'z')`) dan secara otomatis menghasilkan versi fungsi terpisah untuk `i32` dan `char` di dalam kode biner akhir.
* **Pembatasan Operasi**: Tipe `T` murni tidak memiliki operasi bawaan apa pun kecuali dibatasi dengan *trait* tertentu menggunakan sintaks `T: NamaTrait`.
* **Konsistensi Tipe pada Struct**: Satu parameter tipe `T` pada *struct* mengikat seluruh *field* yang menggunakannya untuk memiliki satu tipe konkret yang sama pada setiap instansiasi.

## Specifications

| Komponen Teknis | Spesifikasi |
| :--- | :--- |
| **Bahasa Pemrograman** | Rust (Edisi 2015 / 2018 / 2021 / 2024) |
| **Sintaks Parameter Tipe** | `<T>`, `<T, U>`, `<T: TraitBound>` |
| **Mekanisme Kompilasi** | *Static Dispatch* melalui *Monomorphization* |
| **Trait Umum Terkait** | `PartialOrd`, `PartialEq`, `Display`, `Debug`, `Clone` |
| **Tipe Generik Standar** | `Vec<T>`, `Option<T>`, `Result<T, E>`, `Box<T>` |

## Compatibility

Tabel berikut merangkum kompatibilitas konsep *Generics* di Rust terhadap ekosistem dan teknologi lain:

| Teknologi / Lingkungan | Status Kompatibilitas | Keterangan |
| :--- | :--- | :--- |
| **Rust Standard Library (`std` & `core`)** | Kompatibel Penuh | Seluruh struktur koleksi dan penanganan *error* bawaan Rust dibangun di atas arsitektur *generics*. |
| **WebAssembly (Wasm)** | Kompatibel Penuh | Kode generik dikompilasi menjadi biner Wasm yang ringkas dan cepat tanpa memerlukan *runtime* tambahan. |
| **Embedded Systems (`no_std`)** | Kompatibel Penuh | Karena bersifat *zero-cost abstraction* tanpa alokasi *heap* dinamis, *generics* sangat ideal untuk mikrokontroler. |
| **C FFI (Foreign Function Interface)** | Terbatas | Fungsi generik tidak dapat langsung diekspor sebagai simbol C ABI (`extern "C"`) tanpa membungkusnya dalam fungsi tipe konkret terlebih dahulu. |

## Reference

* Refsnes Data. (2026). *Rust Generics*. W3Schools. https://www.w3schools.com/rust/rust_generics.php
