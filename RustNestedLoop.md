---
date: 2026-12-28T20:00:00+07:00
title: "Rust Nested Loops"
group: "Rust Loops"
sorts: 1
terms: "programing"
owner: Sinta Nurjannah
description: "Panduan dan dokumentasi mengenai konsep perulangan bersarang (nested loops), tabel perkalian, penggunaan break, serta loop labels pada bahasa pemrograman Rust."
---

## General
Dalam bahasa pemrograman Rust, perulangan bersarang (nested loop) adalah kondisi di mana terdapat sebuah blok perulangan di dalam blok perulangan lainnya. Konsep ini sangat berguna ketika kita harus mengolah data yang berbentuk dua dimensi atau memiliki struktur baris dan kolom—misalnya tabel data, papan permainan (grid), atau denah tempat duduk di bioskop.Mekanisme kerjanya berurutan: setiap kali perulangan luar (outer loop) berjalan satu putaran, perulangan dalam (inner loop) akan mengeksekusi seluruh putarannya hingga selesai terlebih dahulu sebelum perulangan luar melanjutkan ke putaran berikutnya.

## Attribute
- Bahasa Pemrograman: Rust
- Topik: Control Flow (`for`, `break`, dan Loop Labels)
- Tingkat Kesulitan: Pemula (Beginner)
- Kata Kunci Utama: `for`, `in, ..=`, `break`, `'label`, `print!`, `println!`

## Example
Berikut adalah penerapan kode sederhana beserta output yang dihasilkan untuk setiap konsep yang ada pada materi:

### Contoh 1: 
Konsep Dasar Nested Loop. Pada contoh ini, perulangan luar berjalan sebanyak 2 kali. Setiap kali perulangan luar berjalan, perulangan dalam berjalan sebanyak 3 kali. Akibatnya, teks bagian dalam akan dicetak total sebanyak 6 kali ($2 \times 3 = 6$).
```rust
fn main() {
    for baris in 1..=2 {
        println!("Putaran luar ke-{}", baris);
        for kolom in 1..=3 {
            println!("  -> Putaran dalam ke-{}", kolom);
        }
    }
}
Output:
``text
Putaran luar ke-1
  -> Putaran dalam ke-1
  -> Putaran dalam ke-2
  -> Putaran dalam ke-3
Putaran luar ke-2
  -> Putaran dalam ke-1
  -> Putaran dalam ke-2
  -> Putaran dalam ke-3
```

### Contoh 2: 
Membuat Tabel Perkalian. Perulangan luar bertugas memilih baris, sedangkan perulangan dalam mencetak nilai perkalian pada baris tersebut. Kita menggunakan makro `print!()` agar angka tetap berada pada satu baris yang sama, lalu menutupnya dengan `println!()` kosong untuk berpindah ke baris baru.
```rust
fn main() {
    for i in 1..=3 {
        for j in 1..=3 {
            print!("{} ", i * j);
        }
        println!(); // Pindah ke baris baru setelah 1 baris selesai
    }
}
Output:
```text
1 2 3 
2 4 6 
3 6 9 
```

### Contoh 3: 
Penggunaan `break` di dalam Nested Loop. Kata kunci `break` hanya akan menghentikan perulangan tempat kata kunci tersebut berada. Di dalam nested loop, jika `break` diletakkan di perulangan dalam, maka hanya perulangan dalam yang berhenti, sedangkan perulangan luar akan tetap melanjutkan putarannya. Pada kasus di bawah ini, perulangan dalam berhenti setiap kali `j` bernilai 2.
```rust
fn main() {
    for i in 1..=3 {
        for j in 1..=3 {
            if j == 2 {
                break; // Hanya menghentikan loop dalam (j)
            }
            println!("i = {}, j = {}", i, j);
        }
    }
}
Output:
```text
i = 1, j = 1
i = 2, j = 1
i = 3, j = 1
```

### Contoh 4: 
Menghentikan Outer Loop dengan Loop Labels. Jika Anda ingin menghentikan perulangan luar secara langsung dari dalam perulangan dalam, berikan sebuah label pada perulangan luar. Label ditulis dengan diawali tanda petik tunggal (`'`), diikuti nama label dan titik dua (contoh: `'outer:`). Kemudian gunakan `break 'outer;` untuk menghentikannya.
```rust
fn main() {
    'outer: for i in 1..=3 {
        for j in 1..=3 {
            if j == 2 {
                break 'outer; // Menghentikan seluruh loop berlabel 'outer
            }
            println!("i = {}, j = {}", i, j);
        }
    }
}
Output:
```text
i = 1, j = 1
```

### Contoh 5: 
Kasus Sederhana (Denah Kursi Bioskop). Sebagai penerapan dunia nyata yang sederhana, kita bisa menggunakan nested loop untuk mencetak kode nomor kursi bioskop yang terdiri dari Baris 1–2 dan Kursi 1–4.
```rust
fn main() {
    for baris in 1..=2 {
        for kursi in 1..=4 {
            print!("[B{}-K{}] ", baris, kursi);
        }
        println!();
    }
}
Output:
```text
[B1-K1] [B1-K2] [B1-K3] [B1-K4] 
[B2-K1] [B2-K2] [B2-K3] [B2-K4] 
```

## Security and Privacy
- Memory Safety: Rust menjamin keamanan memori saat melakukan iterasi menggunakan rentang (range seperti `1..=3`), sehingga mencegah terjadinya buffer overflow atau out-of-bounds access yang sering muncul pada bahasa pemrograman tingkat rendah lainnya.
- Potensi DoS (Denial of Service): Penggunaan nested loop tanpa batasan yang jelas atau dengan jumlah iterasi yang sangat besar dapat menyebabkan kompleksitas waktu meningkat drastis ($O(n^2)$ atau lebih). Pastikan batas iterasi selalu tervalidasi agar tidak membebani CPU secara berlebihan.
- Privasi Data: Contoh kode di atas tidak memproses, menyimpan, ataupun mengirimkan data pribadi pengguna.

## Technical Summary 
- Kompleksitas Waktu: Secara umum, dua tingkat nested loop memiliki kompleksitas waktu kuadratik, yakni $O(n \times m)$, di mana $n$ adalah jumlah iterasi perulangan luar dan $m$ adalah jumlah iterasi perulangan dalam.
- Sintaks Label: Label pada Rust memiliki aturan penulisan yang sama dengan lifetime identifier (diawali apostrof `'`), namun berfungsi sebagai penanda alur kontrol (control flow marker).
- Makro Output: `print!` menulis teks ke standard output (`stdout`) tanpa karakter newline (`\n`), sedangkan `println!` secara otomatis menambahkan karakter newline di akhir teks.

## Spesifications
- Bahasa: Rust (Edisi 2021 atau lebih baru)
- Fitur yang Digunakan: Inclusive Range (`..=`), `for..in` iterator, `break` expression, dan Loop Labels (`'label:`).
- Dependensi: Tidak memerlukan crate eksternal (hanya menggunakan pustaka standar `std`).

## Compability
| Teknologi | Status Kompatibilitas | Keterangan |
| --- | --- | --- |
| Rust Compiler (`rustc`) | Didukung Penuh | Fitur loop labels dan nested loops tersedia sejak rilis stabil awal. | 
| Cargo | Didukung Penuh | Dapat dikompilasi dan dijalankan menggunakan perintah cargo run. | 
| Windows / macOS / Linux | Didukung Penuh | Perilaku output teks dan alur perulangan bersifat lintas platform. |
| WebAssembly (wasm32) | Didukung | Logika perulangan berjalan normal di lingkungan WebAssembly. |

## Reference
- The rust team. (n.d). *The Rust Programming Language: Control Flow. Rust Documentation*. Diakses pasa 28 Desember 2026 dari https://doc.rust-lang.org/book/ch03-05-control-flow.html
- W3Schools. (n.d.). *Rust Nested Loops*. Diakses pada 28 Desember 2026 dari https://www.w3schools.com/rust/rust_loops_nested.php