---
date: 2026-12-27T09:00:00+07:00
title: "Rust Tuples"
group: "Rust"
sorts: 52
terms: "programing"
owner: Ghina Tsawab
description: "A guide to tuples in Rust, covering creation, element access, destructuring, returning tuples from functions, security considerations, and compatibility."
---

## General

Tuple adalah cara menyimpan beberapa nilai, yang tipenya boleh berbeda-beda, dalam satu variabel. Jumlah elemennya tetap sejak tuple dibuat.

```rust
let data: (&str, i32, bool) = ("Sari", 20, true);
```

## Attribute

| Atribut | Fungsi | Contoh |
|---|---|---|
| `( )` | Membuat tuple, nilai dipisahkan koma | `("Sari", 20)` |
| `: (T1, T2)` | Menulis tipe tiap elemen | `(char, i32)` |
| `.indeks` | Mengakses elemen, dimulai dari 0 | `data.0` |
| `let (a, b) =` | Membongkar (*unpacking*) isi tuple | `let (x, y) = (10, 20);` |
| `_` | Mengabaikan satu nilai saat membongkar | `let (a, _, c) = data;` |
| `mut` | Mengizinkan nilai elemen diubah | `let mut skor = ("Tim A", 1);` |
| `-> (T1, T2)` | Mengembalikan beberapa nilai dari fungsi | `fn f() -> (i32, i32)` |
| `{:?}` | Menampilkan seluruh tuple | `println!("{:?}", data);` |

## Example

Setiap `code snipet` memuat satu contoh dari tiap topik: (A) membuat tuple, (B) mengakses nilai, (C) membongkar tuple, dan (D) mengembalikan tuple dari fungsi.

###  code snipet 1

```rust
// D. Data pengguna
fn pengguna() -> (String, i32) {
    (String::from("Liam"), 25)
}

fn main() {
    // A. Data mahasiswa
    let mhs = ("Sari", 20, true);
    println!("{:?}", mhs);

    // B. Nama dan umur
    let orang = ("Budi", 21);
    println!("{} berumur {}", orang.0, orang.1);

    // C. Tiga variabel
    let data = ("Jeni", 45, false);
    let (nama, umur, aktif) = data;
    println!("{} {} {}", nama, umur, aktif);

    let u = pengguna();
    println!("{} ({} tahun)", u.0, u.1);
}
```

Output:

```
("Sari", 20, true)
Budi berumur 21
Jeni 45 false
Liam (25 tahun)
```

###  code snipet 2

```rust
// D. Jumlah dan selisih
fn hitung(a: i32, b: i32) -> (i32, i32) {
    (a + b, a - b)
}

fn main() {
    // A. Titik koordinat
    let titik = (3, 7);
    println!("{:?}", titik);

    // B. Menghitung luas
    let ukuran = (8, 5);
    println!("Luas: {}", ukuran.0 * ukuran.1);

    // C. Koordinat
    let (x, y) = (10, 20);
    println!("x={}, y={}", x, y);

    let (jumlah, selisih) = hitung(10, 4);
    println!("{} {}", jumlah, selisih);
}
```

Output:

```
(3, 7)
Luas: 40
x=10, y=20
14 6
```

###  code snipet 3

```rust
// D. Nilai terkecil dan terbesar
fn min_maks(x: i32, y: i32) -> (i32, i32) {
    if x < y { (x, y) } else { (y, x) }
}

fn main() {
    // A. Data produk
    let produk = ("Pensil", 2500.5);
    println!("{:?}", produk);

    // B. Elemen ketiga
    let warna = ("merah", "kuning", "hijau");
    println!("{}", warna.2);

    // C. Mengabaikan nilai dengan _
    let (matkul, _, sks) = ("Algoritma", "B2", 3);
    println!("{}: {} SKS", matkul, sks);

    let (min, maks) = min_maks(9, 2);
    println!("min={}, maks={}", min, maks);
}
```

Output:

```
("Pensil", 2500.5)
hijau
Algoritma: 3 SKS
min=2, maks=9
```

###  code snipet 4

```rust
// D. Hasil bagi dan sisa
fn bagi(a: i32, b: i32) -> (i32, i32) {
    (a / b, a % b)
}

fn main() {
    // A. Tuple dengan tipe ditulis
    let nilai: (char, i32) = ('A', 90);
    println!("{:?}", nilai);

    // B. Tuple bersarang
    let buku = ("Rust", (2024, 300));
    println!("Halaman: {}", (buku.1).1);

    // C. Menukar nilai
    let (a, b) = (1, 2);
    let (a, b) = (b, a);
    println!("a={}, b={}", a, b);

    let (hasil, sisa) = bagi(17, 5);
    println!("{} sisa {}", hasil, sisa);
}
```

Output:

```
('A', 90)
Halaman: 300
a=2, b=1
3 sisa 2
```

###  code snipet 5

```rust
// D. Status kelulusan
fn cek(nilai: i32) -> (i32, bool) {
    (nilai, nilai >= 70)
}

fn main() {
    // A. Tuple di dalam tuple
    let buku = ("Rust", (2024, 300));
    println!("{:?}", buku);

    // B. Mengubah nilai
    let mut skor = ("Tim A", 1);
    skor.1 += 2;
    println!("{}: {}", skor.0, skor.1);

    // C. Di dalam perulangan
    let daftar = [("Apel", 3), ("Jeruk", 5)];
    for (buah, jumlah) in daftar {
        println!("{}: {}", buah, jumlah);
    }

    let (n, lulus) = cek(82);
    println!("Nilai {}, lulus: {}", n, lulus);
}
```

Output:

```
("Rust", (2024, 300))
Tim A: 3
Apel: 3
Jeruk: 5
Nilai 82, lulus: true
```

## Security and Privacy

- **Data sensitif.** `{:?}` menampilkan seluruh isi tuple. Jangan mencetak tuple berisi kata sandi, token, atau nomor identitas ke log.
- **Makna elemen.** Elemen tuple tidak memiliki nama, sehingga nilai bertipe sama mudah tertukar. Untuk data penting, gunakan `struct`.
- **Indeks aman.** Mengakses indeks yang tidak ada ditolak saat kompilasi, bukan saat program berjalan.
- **Pembagian dengan nol.** Fungsi seperti `bagi` akan *panic* jika pembaginya nol. Periksa input atau gunakan `checked_div` dan `checked_rem`.

## Technical Summary

- Tuple bersifat heterogen dan panjangnya tetap. Tuple dengan susunan tipe berbeda dianggap tipe yang berbeda.
- Indeks harus berupa angka yang ditulis langsung, sehingga `data.i` dengan variabel `i` tidak dapat dipakai.
- Tuple kosong `()` disebut *unit type*.
- Tuple satu elemen ditulis dengan koma, misalnya `(5,)`.
- *Trait* seperti `Debug`, `PartialEq`, `Hash`, dan `Default` tersedia untuk tuple hingga 12 elemen.
- Jika elemennya bukan `Copy` (misalnya `String`), membongkar tuple dapat memindahkan kepemilikan (*ownership*).

## Spesifications

| Item | Keterangan |
|---|---|
| Bahasa | Rust |
| Versi stabil terbaru | 1.101.0 (dirilis 24 Desember 2026) |
| Edisi terbaru | Rust 2024 |
| Pengembang | The Rust Project |
| Jenis konstruksi | Tipe data primitif majemuk (*compound*) |
| Ekstensi file | `.rs` |
| Alat build | Cargo |

## Compability

| Teknologi | Dukungan tuple | Catatan |
|---|---|---|
| Linux | Ya | Melalui `rustc` dan Cargo |
| Windows | Ya | Melalui `rustc` dan Cargo |
| macOS | Ya | Melalui `rustc` dan Cargo |
| WebAssembly | Ya | Memerlukan target Wasm |
| Embedded (`no_std`) | Ya | Tuple tersedia di `core`; `String` memerlukan `alloc` |
| C / C++ (FFI) | Tidak disarankan | Susunan memori tuple tidak dijamin; gunakan `struct` dengan `#[repr(C)]` |

## Reference

- The Rust Project. (n.d.). *Primitive type tuple*. Rust Standard Library. https://doc.rust-lang.org/stable/std/primitive.tuple.html
- The Rust Release Team. (2026, December 24). *Announcing Rust 1.101.0*. Rust Blog. https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/
