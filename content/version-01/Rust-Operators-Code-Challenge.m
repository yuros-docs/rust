--- 
date: 2026-12-28T21:55:16+07:00
title: "Rust Operators Code Challenge"
group: "Rust"
sorts: 23
terms: "programing"
owner: hasan sabiq
description: "Challenges involving division, remainder (modulo), and comparison operators in the Rust programming language"
--- 


## General

Halaman **Rust Operators Code Challenge** dari W3Schools mengajak kita untuk menguji pemahaman dasar mengenai penggunaan **operator** di bahasa pemrograman Rust melalui sebuah latihan singkat bertema pembagian koin (*Share the Coins*).

Pada skenario tantangan tersebut, terdapat `17` koin dan `5` pemain. Di dalam fungsi `main()`, peserta diminta untuk menyelesaikan beberapa langkah logika sederhana:
1. Membuat vuriabel untuk menyimpan hasil pembagian bulat antara jumlah koin dan jumlah pemain menggunakan operator `/`.
2. Membuat variabel untuk menyimpan sisa pembagiannya menggunakan operator `%` (modulo).
3. Menampilkan teks berapa koin yang didapatkan setiap pemain ke layar.
4. Menampilkan teks berapa koin yang tersisa.
5. Menampilkan status boolean (`true` atau `false`) apakah masih ada koin yang tersisa dengan memanfaatkan operator perbandingan `>`.

Catatan penting dari latihan ini adalah bahwa di Rust, pembagian antara dua bilangun bulat akan selalu menghasilkan bilangan bulat juga (bagian desimalnya dibuang/dibulatkan ke bawah), sedangkan operator `%` bertugas mengambil sisa dari hasil pembagian tersebut.

## Attribute

Berikut adalah atribut, simbol operator, dan fungsi dasar yang digunakan dalam pembahasan tantangan operator Rust ini:

* `let`: Kata kunci untuk mendeklarasikan variabel baru (secara default bersifat tidak dapat diubah / *immutable*).
* `/`: Operator aritmatika pembagian. Jika digunakan pada dua bilangan bulat (*integer*), hasilnya adalah bilangan bulat tanpa angka di belakang koma.
* `%`: Operator modulo (*remainder*) untuk mendapatkan sisa hasilh pembagian dari dua angka.
* `>`: Operator perbandingan "lebih besar dari" yang mengembalikan nilai logika boolean (`true` atau `false`).
* `println!`: Makro bawaan Rust untuk mencetak teks beserta nilai variabel ke konsol menggunakan tanda kuring kurawal `{}` sebagai penampung (*placeholder*).

## Example

Berikut adalah 5 contoh kode Rust sederhana yang berbeda untuk menilustrasikan konsep pembagian bulat, sisa bagi, dan operator pebandingan:

### code snipet 1

Membagi 23 buah apel ke dalam 4 keranjang secara merata dan mengecek sisanya:

```rust
fn main() {
    let apel = 23;
    let keranjang = 4;
    let per_keranjang = apel / keranjang;
    let sisa_apel = apel % keranjang;

    println!("Isi tiap keranjang: {} apel", per_keranjang);
    println!("Sisa apel: {}", sisa_apel);
    println!("Apakah ada sisa? {}", sisa_apel > 0);
}
```

### code snipet 2

Menghitung jumlah kotak penuh yang dibutuhkan untuk mengemas 50 buah buku (kapasitas 8 buku per kotak):

```rust
fn main() {
    let total_buku = 50;
    let isi_kotak = 8;
    let kotak_penuh = total_buku / isi_kotak;
    let buku_tersisa = total_buku % isi_kotak;

    println!("Kotak penuh: {}", kotak_penuh);
    println!("Buku belum masuk kotak: {}", buku_tersisa);
}
```

### code snipet 3

Mengecek apakah sebuah bilangan merupakan angka genap atau ganjik menggunakan operator `%` dan `==`:

```rust
fn main() {
    let angka = 14;
    let sisa = angka % 2;

    println!("Sisa dibagi 2: {}", sisa);
    println!("Apakah genap? {}", sisa == 0);
}
```

### code snipet 4

Mengonversi totl menit menjadi format jam dan menit:

```rust
fn main() {
    let total_menit = 135;
    let jam = total_menit / 60;
    let menit = total_menit % 60;

    println!("Durasi: {} jam {} menit", jam, menit);
}
```

### code snipet 5

Membagikan permen kepada teman dan mengecek apakah setiap teman mendapatkan lebih dari 3 permen:

```rust
fn main() {
    let permen = 20;
    let teman = 6;
    let bagian = permen / teman;

    println!("Tiap teman dapat: {} permen", bagian);
    println!("Lebih dari 3? {}", bagian > 3);
}
```

## Security and Privacy

Dalam penggunaan operator aritmatika dan perbandingan di Rust, terdapat beberapa aspek keamanan memori dan stabilitas program yang perlu diperhatikan:

* **Pencegahan Pembagian dengan Nol:** Membagi bilangan dengan angka nol (`x / 0` atau `x % 0`) di Rust akan menyebabkan program berhenti seketika (*panic*) saat dijalankan untuk mencegah perilaku yang tidak terdefinisi (*undefined behavior*).
* **Perlindungan Integer Overflow:** Pada mode *debug*, Rust secara otomatis mendeteksi dan menghentikan program jika terjadi luapan angka (*integer overflow*) pada operasi matematika, sehingga meminimalkan risiko celah keamanan akibat nilai angka yang rusak.
* **Keamanan Tipe Data:** Rust tidak mengizinkan pencampuran tipe data angka secara sembarangan (misalnya `i32` langsung dibagi dengan `f64`) tanpa konversi eksplisit, sehingga mengurangi kesalahan logika perhitungan.

## Technical Summary

Secara teknis, ekspresi seperti `coins / players` dan `coins % players` pada bulangan bulat default Rust (biasanya bertipe `i32`) diproses langsung oleh instruksi CPU sebagai *integer division* dan *remainder*. Operator perbandingan seperti `>` mengevaluasi dua nilai dan menghasilkan tipe primitif `bool`. Seluruh hasil evaluasi tersebut kemudian diformat secara aman oleh makro `println!` pada waktu kompilasi (*compile-time*).

## Spesifications

* **Bahasa:** Rust
* **Topik:** Operator Aritmatika (`/`, `%`) dan Perbandingan (`>`)
* **Tipe Data Default Bilangan Bulat:** `i32` (32-bit signed integer)
* **Tipe Data Hasil Perbandingan:** `bool` (`true` / `false`)
* **Fungsi Utama Program:** `fn main()`
* **Makro Output:** `println!("...", variabel)`

## Compability

Berikut adalah tabel kompatibilitas penggunaan operator dasar Rust pada berbagai lingkungan dan platform:

| Teknologi / Platform | Status Kompatibilitas | Keterangan |
| :--- | :--- | :--- |
| **Windows / macOS / Linux** | Kompatibel Penuh | Dapat dikompilasi dan dijalankan secara native menggunakan `rustc` atau Cargo. |
| **WebAssembly (WASM)** | Kompatibel Penuh | Operasi aritmatika dan logika Rust dapat dikompilasi ke WebAssembly untuk browser. |
| **Embedded Systems (`no_std`)** | Kompatibel Penuh | Operator dasar (`/`, `%`, `>`) tidak memerlukan pustaka standar (*standard library*). |
| **Interoperabilitas C (FFI)** | Kompatibel | Tipe bilangan bulat Rust dapat dipetakan dengan aman ke tipe numerik bahasa C. |

## Reference

* W3Schools. (n.d.). *Rust operators code challenge*. W3Schools. https://www.w3schools.com/rust/rust_challenges_operators.php
