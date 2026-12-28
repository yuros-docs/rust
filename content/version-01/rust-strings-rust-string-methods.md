---
date: 2026-12-24T09:00:00+07:00
title: "Rust String Methods"
group: "Rust"
sorts: 32
terms: "programing"
owner: Insan Muliananda Hafiizh
description: "Guide to built-in Rust string methods for changing case, trimming whitespace, searching, replacing text, counting bytes and characters, iterating characters, and splitting strings."
---

# Rust String Methods

## General
Selain membuat string, menambahkan teks dengan `push_str()`, dan menghitung panjangnya menggunakan `len()`, Rust menyediakan metode bawaan (*built-in methods*) untuk mengubah, mencari, dan membersihkan teks seperti menghapus spasi berlebih pada nama yang diketik pengguna.

## Attributes

| Metode | Pengertian |
|---|---|
| `to_uppercase()` | Mengembalikan string baru dengan semua huruf menjadi huruf kapital |
| `to_lowercase()` | Mengembalikan string baru dengan semua huruf menjadi huruf kecil |
| `trim()` | Menghapus spasi di bagian awal dan akhir string |
| `trim_start()` | Menghapus spasi di bagian awal string |
| `trim_end()` | Menghapus spasi di bagian akhir string |
| `contains(text)` | Mengembalikan `true` jika string mengandung teks yang dicari |
| `starts_with(text)` | Mengembalikan `true` jika string diawali dengan teks tertentu |
| `ends_with(text)` | Mengembalikan `true` jika string diakhiri dengan teks tertentu |
| `replace(from, to)` | Mengganti setiap kecocokan teks tertentu dengan teks pengganti |
| `len()` | Mengembalikan panjang string dalam satuan byte |
| `is_empty()` | Mengembalikan `true` jika string tidak memiliki karakter sama sekali |
| `chars()` | Menghasilkan karakter-karakter di dalam string satu per satu |
| `split(separator)` | Memecah string menjadi beberapa bagian berdasarkan pemisah (*separator*) |
| `split_whitespace()` | Memecah string menjadi kata-kata berdasarkan spasi atau karakter kosong |
| `repeat(n)` | Mengembalikan string yang diulang sebanyak `n` kali |

## Examples

### Uppercase and Lowercase
Metode `to_uppercase()` dan `to_lowercase()` mengembalikan string baru dengan seluruh huruf yang telah diubah tanpa mengubah string aslinya.

#### Contoh asli
```rust
let text = String::from("Hello World");
println!("{}", text.to_uppercase());
println!("{}", text.to_lowercase());
```

#### 5 contoh tambahan
**1.**
```rust
let nama = String::from("Budi Santoso");
println!("{}", nama.to_uppercase());
println!("{}", nama.to_lowercase());
```

**2.**
```rust
let kota = String::from("Bandung");
println!("{}", kota.to_uppercase());
println!("{}", kota.to_lowercase());
```

**3.**
```rust
let buah = String::from("Semangka");
println!("{}", buah.to_uppercase());
println!("{}", buah.to_lowercase());
```

**4.**
```rust
let hari = String::from("Senin");
println!("{}", hari.to_uppercase());
println!("{}", hari.to_lowercase());
```

**5.**
```rust
let warna = String::from("Biru Laut");
println!("{}", warna.to_uppercase());
println!("{}", warna.to_lowercase());
```

### Remove Spaces
Metode `trim()` menghapus spasi di awal dan akhir string. Tanda kurung siku pada contoh di bawah ini hanya membantu menunjukkan batas awal dan akhir teks.

#### Contoh asli
```rust
let name = "  Liam  ";
println!("[{}]", name);
println!("[{}]", name.trim());
```

#### 5 contoh tambahan
**1.**
```rust
let nama = "  Siti  ";
println!("[{}]", nama);
println!("[{}]", nama.trim());
```

**2.**
```rust
let salam = "  Halo  ";
println!("[{}]", salam);
println!("[{}]", salam.trim());
```

**3.**
```rust
let hewan = "  Kucing  ";
println!("[{}]", hewan);
println!("[{}]", hewan.trim());
```

**4.**
```rust
let makanan = "  Nasi Goreng  ";
println!("[{}]", makanan);
println!("[{}]", makanan.trim());
```

**5.**
```rust
let sekolah = "  SMK Negeri 1  ";
println!("[{}]", sekolah);
println!("[{}]", sekolah.trim());
```

### Search in a String
Gunakan `contains()` untuk memeriksa apakah sebuah string memuat potongan teks tertentu, `starts_with()` untuk mengecek awal teks, dan `ends_with()` untuk mengecek akhir teks. Ketiganya mengembalikan `true` atau `false`.

#### Contoh asli
```rust
let text = String::from("I love Rust");
println!("{}", text.contains("Rust"));
println!("{}", text.starts_with("I"));
println!("{}", text.ends_with("Python"));
```

#### 5 contoh tambahan
**1.**
```rust
let kalimat = String::from("Saya suka belajar");
println!("{}", kalimat.contains("belajar"));
println!("{}", kalimat.starts_with("Saya"));
println!("{}", kalimat.ends_with("suka"));
```

**2.**
```rust
let pesan = String::from("Besok libur sekolah");
println!("{}", pesan.contains("libur"));
println!("{}", pesan.starts_with("Besok"));
println!("{}", pesan.ends_with("hari"));
```

**3.**
```rust
let buah = String::from("Jus mangga manis");
println!("{}", buah.contains("mangga"));
println!("{}", buah.starts_with("Jus"));
println!("{}", buah.ends_with("asam"));
```

**4.**
```rust
let cuaca = String::from("Hari ini cerah");
println!("{}", cuaca.contains("cerah"));
println!("{}", cuaca.starts_with("Hari"));
println!("{}", cuaca.ends_with("hujan"));
```

**5.**
```rust
let catatan = String::from("Tugas selesai tepat waktu");
println!("{}", catatan.contains("selesai"));
println!("{}", catatan.starts_with("Tugas"));
println!("{}", catatan.ends_with("pagi"));
```

### Replace Text
Metode `replace()` mengganti setiap teks yang cocok dengan teks pengganti yang ditentukan.

#### Contoh asli
```rust
let text = String::from("I like cats");
let new_text = text.replace("cats", "dogs");
println!("{}", new_text);
```

#### 5 contoh tambahan
**1.**
```rust
let kalimat = String::from("Saya suka apel");
let baru = kalimat.replace("apel", "jeruk");
println!("{}", baru);
```

**2.**
```rust
let minuman = String::from("Minum teh hangat");
let baru = minuman.replace("teh", "kopi");
println!("{}", baru);
```

**3.**
```rust
let hewan = String::from("Ada burung di pohon");
let baru = hewan.replace("burung", "tupai");
println!("{}", baru);
```

**4.**
```rust
let waktu = String::from("Pagi yang cerah");
let baru = waktu.replace("Pagi", "Sore");
println!("{}", baru);
```

**5.**
```rust
let kegiatan = String::from("Membaca buku cerita");
let baru = kegiatan.replace("buku", "majalah");
println!("{}", baru);
```

### Length in Bytes and Characters
Metode `len()` menghitung jumlah byte, bukan jumlah karakter. Untuk menghitung jumlah karakter sebenarnya, gunakan `chars().count()`.

#### Contoh asli
```rust
let word = "Café";
println!("{}", word.len());
println!("{}", word.chars().count());
```

#### 5 contoh tambahan

**1.**
```rust
let kata = "Meja";
println!("{}", kata.len());
println!("{}", kata.chars().count());
```

**2.**
```rust
let kata = "Buku";
println!("{}", kata.len());
println!("{}", kata.chars().count());
```

**3.**
```rust
let kata = "Lampu";
println!("{}", kata.len());
println!("{}", kata.chars().count());
```

**4.**
```rust
let kata = "Pintu";
println!("{}", kata.len());
println!("{}", kata.chars().count());
```

**5.**
```rust
let kata = "Kunci";
println!("{}", kata.len());
println!("{}", kata.chars().count());
```

### Loop Through Characters
Metode `chars()` menghasilkan karakter-karakter di dalam string satu per satu sehingga dapat ditelusuri menggunakan perulangan `for`.

#### Contoh asli
```rust
let name = "John";
for c in name.chars() {
  println!("{}", c);
}
```

#### 5 contoh tambahan
**1.**
```rust
let nama = "Rani";
for huruf in nama.chars() {
  println!("{}", huruf);
}
```

**2.**
```rust
let kata = "Bola";
for huruf in kata.chars() {
  println!("{}", huruf);
}
```

**3.**
```rust
let kota = "Solo";
for huruf in kota.chars() {
  println!("{}", huruf);
}
```

**4.**
```rust
let hari = "Rabu";
for huruf in hari.chars() {
  println!("{}", huruf);
}
```

**5.**
```rust
let angka = "9876";
for digit in angka.chars() {
  println!("{}", digit);
}
```

### Split a String
Metode `split()` memotong string menjadi beberapa bagian berdasarkan pemisah (*separator*), misalnya tanda koma.

#### Contoh asli
```rust
let fruits = "apple,banana,cherry";
for fruit in fruits.split(",") {
  println!("{}", fruit);
}
```

#### 5 contoh tambahan
**1.**
```rust
let buah = "apel,mangga,pisang";
for item in buah.split(",") {
  println!("{}", item);
}
```

**2.**
```rust
let warna = "merah,kuning,hijau";
for item in warna.split(",") {
  println!("{}", item);
}
```

**3.**
```rust
let hari = "Senin,Selasa,Rabu";
for item in hari.split(",") {
  println!("{}", item);
}
```

**4.**
```rust
let minuman = "air,teh,susu";
for item in minuman.split(",") {
  println!("{}", item);
}
```

**5.**
```rust
let benda = "pena,pensil,penghapus";
for item in benda.split(",") {
  println!("{}", item);
}
```

## Security and Privacy
Tidak ada dampak langsung terhadap keamanan atau privasi. Namun, hindari memotong string berdasarkan indeks byte secara sembarangan pada input pengguna yang memuat karakter UTF-8 multibyte agar program tidak mengalami *panic*.

## Technical Summary
Metode seperti `to_uppercase()`, `to_lowercase()`, dan `replace()` membuat `String` baru dengan kompleksitas waktu linear $O(n)$, sedangkan `trim()` dan `split()` mengembalikan irisan string (`&str`) tanpa alokasi salinan penuh.

## Specifications
Bagian dari pustaka standar Rust (`std::string::String` dan `&str`) dengan dukungan pengkodean UTF-8.

## Compatibility
Didukung penuh di seluruh versi dan target kompilasi Rust.

## References
W3Schools Rust Tutorial: https://www.w3schools.com/rust/rust_strings_methods.php