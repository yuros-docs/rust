---
date: 2026-12-25T15:45:00+07:00
title: "Rust Code Challenge: Arrays"
group: "Rust"
sorts: 44
terms: "programing"
owner: Rio Surya Saputra
description: "Latihan array di Rust"
---

## General
Halaman ini berisi latihan interaktif untuk menguji pemahaman tentang array: membuat array, mengambil elemen lewat indeks, mengubah nilai, dan menghitung panjangnya. Lima latihan berikut dibuat sendiri dengan konsep yang sama, lengkap dengan jawabannya.

## Attribute
- Deklarasi array
- Akses dan ubah elemen
- `len()`
- Perulangan `for`

## Example
### code snipet 1: Soal: cetak elemen kedua

```rust
fn main() {
    let warna = ["merah", "hijau", "biru"];
    println!("{}", warna[1]);
}
```

**Output:**

```text
hijau
```

### code snipet 2: Soal: ganti elemen terakhir

```rust
fn main() {
    let mut skor = [60, 70, 80];
    skor[2] = 100;
    println!("{}", skor[2]);
}
```

**Output:**

```text
100
```

### code snipet 3: Soal: ambil elemen terakhir memakai len()

```rust
fn main() {
    let data = [4, 8, 15, 16, 23];
    println!("{}", data[data.len() - 1]);
}
```

**Output:**

```text
23
```

### code snipet 4: Soal: cari nilai terbesar

```rust
fn main() {
    let angka = [12, 45, 7, 30];
    let mut maks = angka[0];
    for n in angka {
        if n > maks {
            maks = n;
        }
    }
    println!("Terbesar: {}", maks);
}
```

**Output:**

```text
Terbesar: 45
```

### code snipet 5: Soal: hitung banyaknya bilangan genap

```rust
fn main() {
    let angka = [1, 2, 3, 4, 5, 6];
    let mut genap = 0;
    for n in angka {
        if n % 2 == 0 {
            genap += 1;
        }
    }
    println!("Bilangan genap: {}", genap);
}
```

**Output:**

```text
Bilangan genap: 3
```

## Security and Privacy
Gunakan `get()` bila indeks belum tentu valid karena hasilnya berupa `Option`.

## Technical Summary
Latihan mencakup pencarian nilai terbesar dan penghitungan dengan perulangan.

## Spesifications
Dikompilasi dengan rustc.

## Compability
| Teknologi | Dukungan / padanan |
|---|---|
| C | array dan loop for |
| Java | array |
| Kotlin | Array |
| Python | list |

## Reference
- W3Schools. (2026). *Rust Code Challenge: Arrays*. https://www.w3schools.com/rust/rust_challenges_arrays.php
