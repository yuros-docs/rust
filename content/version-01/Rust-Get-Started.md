| **date**       | 2026-12-27 21:50:00 +0700                                                |
|----------------|--------------------------------------------------------------------------|
| **title**      | Get Started with Rust                                                    |
| **group**      | Rust Tutorial                                                            |
| **sorts**      | 13                                                                       |
| **terms**      | progamming                                                               |
| **owner**      | Kayla Muthmainnah                                                        |
| **description**| Complete Translation and Documentation for the Rust Progamming Languange |

## General
Di W3Schools, Anda dapat mencoba Rust tanpa menginstal apa pun menggunakan Online Rust Editor yang berjalan langsung di browser dan menampilkan kode beserta hasilnya.

Namun, jika ingin mengunduh dan menginstal Rust secara lokal, Anda dapat mengunjungi rust-lang.org dan mengikuti instruksi di sana, atau menjalankan perintah instalasi melalui terminal. Setelah terinstal, periksa instalasi dengan mengecek versi kompilator Rust (rustc).

Untuk membuat proyek Rust baru, gunakan Cargo (manajer paket dan build tool resmi Rust). Perintah ini akan membuat sebuah folder baru bernama my_project yang berisi file:
- Cargo.toml: Berisi pengaturan proyek.
- src/main.rs: File kode sumber utama Rust.

## Attribute

| Perintah / File                     | Fungsi / Deskripsi                                                |
|-------------------------------------|-------------------------------------------------------------------|
| curl https://sh.rustup.rs -sSf  sh  | Untuk mengunduh dan menginstal Rust melalui terminal              |
| rustc --version                     | Untuk memeriksa apakah Rust sudah terinstal beserta nomor versinya|
| cargo new my_project                | Untuk membuat proyek aplikasi biner Rust baru bernama my_project  |
| Cargo.toml                          | File konfigurasi dan pengaturan proyek Rust                       |
| src/main.rs                         | File kode sumber utama Rust                                       |
| cd my_project                       | Untuk berpindah masuk ke dalam direktori folder proyek            |
| cargo run                           | Untuk membangun (build) dan menjalankan proyek Rust               |

## Example 

### code snipet 1

Kode dasar "Hello World!" di Online Rust Editor:

fn main() {
  println!("Hello World!");
}

Output :

Hello World!

### code snipet 2

Menginstal Rust melalui terminal:

curl [https://sh.rustup.rs](https://sh.rustup.rs) -sSf | sh

### code snipet 3

Memeriksa versi instalasi Rust:

rustc --version

Contoh output:

rustc 1.86.0 (05f9846f8 2025-03-31)

### code snipet 4

Membuat proyek baru dengan Cargo dan isi default src/main.rs:

cargo new my_project

Contoh output terminal:

Creating binary (application) `my_project` package
note: see more `Cargo.toml` keys and their definitions at [https://doc.rust-lang.org/cargo/reference/manifest.html](https://doc.rust-lang.org/cargo/reference/manifest.html)

Isi default file src/main.rs:

fn main() {
  println!("Hello, world!");
}

### code snipet 5

Masuk ke folder proyek lalu membangun dan menjalankan program:

cd my_project
cargo run

Output:

Hello, world!

### Security and Privacy
Instalasi resmi Rust dilakukan melalui rustup dari situs resmi rust-lang.org. Saat menjalankan cargo run secara lokal, proses kompilasi dan eksekusi terjadi sepenuhnya di perangkat pengguna.

### Technical Summary
- Kompilator: rustc mengubah kode Rust menjadi biner native.
- Cargo: satu alat untuk membuat struktur proyek, mem-build, dan menjalankan program.
- Titik masuk (entry point): program Rust yang bisa dijalankan mulai dari fn main().

### Spesification
- Bahasa Pemrograman: Rust
- Build Tool & Package Manager: Cargo
- Ekstensi File Sumber: .rs
- File Manifest Proyek: Cargo.toml

### Compability

|Teknologi / Sistem Operasi  |	Status Kompatibilitas |	Keterangan
|----------------------------|------------------------|--------------------------------------------------------|
|W3Schools Online Rust Editor|	Kompatibel Penuh      |	Berjalan langsung di browser tanpa instalasi           |
|Linux / macOS (Terminal)    |	Kompatibel Penuh      |	Mendukung instalasi langsung via curl & rustup         |
|Windows                     |  Kompatibel Penuh      |	Dapat diinstal melalui installer resmi di rust-lang.org|
	                      	
Reference
W3Schools. (2026). Get Started with Rust. W3Schools. https://www.w3schools.com/rust/rust_getstarted.php
