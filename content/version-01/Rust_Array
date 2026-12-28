---
date: 2026-12-25T14:30:00+07:00
title: "Rust Arrays"
group: "Rust"
sorts: 43
terms: "programing"
owner: Rio Surya Saputra
description: "Array berukuran tetap di Rust"
---

## General
Array di Rust adalah kumpulan nilai **bertipe sama** dengan **panjang tetap**. Ditulis dengan kurung siku.

- Indeks dimulai dari 0.
- Elemen hanya bisa diubah jika array dideklarasikan dengan `mut`.
- `len()` mengembalikan jumlah elemen.
- Tipe dan panjang dapat ditulis eksplisit, misalnya `[i32; 4]`.
- Untuk mencetak seluruh isi array, gunakan format `{:?}`.
- Jika jumlah data perlu bertambah atau berkurang, gunakan vector (`Vec`).

## Attribute
- `[T
-  N]` : tipe array
- `len()` : panjang
- `mut` : izin mengubah
- `{:?}` : format cetak debug

## Example
### code snipet 1: Mengakses elemen

```rust
fn main() {
    let buah = ["apel", "pisang", "jeruk"];
    println!("{}", buah[0]);
}
```

**Output:**

```text
apel
```

### code snipet 2: Mengubah elemen

```rust
fn main() {
    let mut angka = [1, 2, 3];
    angka[0] = 99;
    println!("{:?}", angka);
}
```

**Output:**

```text
[99, 2, 3]
```

### code snipet 3: Panjang array

```rust
fn main() {
    let nilai: [i32; 4] = [80, 90, 75, 85];
    println!("Jumlah data: {}", nilai.len());
}
```

**Output:**

```text
Jumlah data: 4
```

### code snipet 4: Mengisi nilai yang sama

```rust
fn main() {
    let nol = [0; 5];
    println!("{:?}", nol);
}
```

**Output:**

```text
[0, 0, 0, 0, 0]
```

### code snipet 5: Menjumlahkan isi array

```rust
fn main() {
    let harga = [5000, 7000, 3000];
    let mut total = 0;
    for h in harga {
        total += h;
    }
    println!("Total: {}", total);
}
```

**Output:**

```text
Total: 15000
```

## Security and Privacy
Rust memeriksa batas indeks; akses di luar batas menghentikan program (panic), bukan membaca memori lain.

## Technical Summary
Panjang diketahui saat kompilasi dan menjadi bagian dari tipe.

## Spesifications
Tipe bawaan Rust, dikompilasi dengan rustc.

## Compability
| Teknologi | Dukungan / padanan |
|---|---|
| C | array |
| Java | array |
| Kotlin | Array |
| Python | tuple atau list |

## Reference
- W3Schools. (2026). *Rust Arrays*. https://www.w3schools.com/rust/rust_arrays.php
