---
date: 2026-12-29T13:16:00+07:00 
title: "Rush Enums"
group: "Rush"
sorts: 46
terms: "programing"
owner: Ayu Kamila
description: "Understanding enumeration data types in Rust, how to create enums, use variants, and handle enum values ​​with `match`."
---

## General
Dalam pemrograman Rust, enum merupakan singkatan dari enumeration, yaitu tipe data yang digunakan untuk mengelompokkan beberapa pilihan nilai ke dalam satu jenis data. Setiap pilihan nilai di dalam enum disebut sebagai variant.
Enum berguna ketika suatu nilai hanya boleh memiliki beberapa pilihan tertentu. Contohnya adalah arah, hari dalam seminggu, status login, atau hasil suatu proses seperti berhasil dan gagal.
Dengan menggunakan enum, program dapat mengelompokkan nilai-nilai yang saling berhubungan sehingga kode menjadi lebih terstruktur, mudah dibaca, dan lebih aman.

### Membuat Enum
Untuk membuat enum dalam Rust, kita menggunakan kata kunci enum, kemudian menentukan nama enum dan daftar variant yang tersedia.
Setiap variant dipisahkan menggunakan tanda koma. Nama enum dan variant biasanya ditulis menggunakan huruf kapital pada awal setiap kata (PascalCase).
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}
```
Pada contoh tersebut, Direction merupakan nama enum yang memiliki empat variant, yaitu Up, Down, Left, dan Right. Keempat variant tersebut mewakili pilihan arah yang dapat digunakan dalam program.

### Menggunakan Variant Enum 
Setelah enum dibuat, variant dapat digunakan dengan menuliskan nama enum diikuti operator :: dan nama variant yang ingin dipilih.
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

fn main() {
    let my_direction = Direction::Up;
    println!("We are going up!");
}
```
Dalam contoh tersebut, variabel my_direction menyimpan nilai Direction::Up. Operator :: digunakan untuk mengakses variant yang terdapat di dalam enum.

### Match pada Nilai Enum
Rust menyediakan pernyataan match untuk memeriksa nilai enum dan menjalankan instruksi yang berbeda sesuai variant yang digunakan.
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

fn main() {
    let my_direction = Direction::Left;

    match my_direction {
        Direction::Up => println!("Going up"),
        Direction::Down => println!("Going down"),
        Direction::Left => println!("Going left"),
        Direction::Right => println!("Going right"),
    }
}
```
Pada kode tersebut, match memeriksa nilai yang tersimpan dalam my_direction. Karena nilai yang digunakan adalah Direction::Left, program akan menampilkan pesan "Going left".

### Enum dengan Data
Selain menyimpan pilihan nilai sederhana, variant enum juga dapat memiliki data tambahan. Data tersebut dapat berupa teks, angka, maupun tipe data lainnya.
Contohnya, enum dapat digunakan untuk menyimpan informasi mengenai status login, baik ketika proses berhasil maupun mengalami kesalahan.
```
enum LoginStatus {
    Success(String),
    Error(String),
}
```
Pada contoh tersebut, Success dan Error merupakan variant yang masing-masing dapat menyimpan data bertipe String. Dengan begitu, setiap variant dapat membawa informasi tambahan sesuai kebutuhannya.

## Attribute
- **Enum:** Kata kunci yang digunakan untuk mendeklarasikan tipe data enumerasi.
- **Variant:** Pilihan nilai yang terdapat di dalam enum.
- **PascalCase :: :** Gaya penulisan nama enum dan variant dengan huruf kapital pada awal kata.
- **Operator:** Digunakan untuk mengakses variant dari suatu enum.
- **Match:** Pernyataan untuk memeriksa variant dan menentukan instruksi yang akan dijalankan.
- **Data pada Variant:** Variant dapat menyimpan informasi tambahan, seperti String atau tipe data lainnya.

## Example
###  code snipet 1: Membuat Enum Direction
Contoh ini menunjukkan cara membuat enum bernama Direction yang memiliki empat pilihan arah. Setiap pilihan tersebut menjadi variant dari enum.
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

fn main() {
    println!("Enum Direction berhasil dibuat!");
}
```
**Output:**
```
Enum Direction berhasil dibuat!
```
**Penjelasan:** Program membuat enum Direction dengan empat variant. Enum tersebut dapat digunakan untuk merepresentasikan pilihan arah dalam program.

###  code snipet 2
Setelah enum dibuat, salah satu variant dapat dipilih dan disimpan ke dalam variabel menggunakan operator ::.
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

fn main() {
    let my_direction = Direction::Up;

    println!("We are going up!");
}
```
**Output:**
```
We are going up!
```
**Penjelasan:** Variabel my_direction menyimpan variant Direction::Up. Operator :: digunakan untuk mengakses pilihan yang terdapat di dalam enum.

###  code snipet 3: Memeriksa Variant dengan Match
Contoh ini memperlihatkan penggunaan match untuk menjalankan instruksi berdasarkan variant enum yang dipilih.
```
enum Direction {
    Up,
    Down,
    Left,
    Right,
}

fn main() {
    let my_direction = Direction::Left;

    match my_direction {
        Direction::Up => println!("Going up"),
        Direction::Down => println!("Going down"),
        Direction::Left => println!("Going left"),
        Direction::Right => println!("Going right"),
    }
}
```
**Output:**
```
Going left
```
**Penjelasan:** Program memeriksa nilai my_direction menggunakan match. Karena variant yang dipilih adalah Left, program menjalankan instruksi yang sesuai dan menampilkan "Going left".

###  code snipet 4: Enum dengan Data String
Variant enum dapat menyimpan informasi tambahan. Contoh berikut menggunakan String untuk menyimpan pesan status login.
```
enum LoginStatus {
    Success(String),
    Error(String),
}

fn main() {
    let result = LoginStatus::Success(
        String::from("Welcome, John!")
    );

    match result {
        LoginStatus::Success(message) => {
            println!("Success: {}", message)
        }
        LoginStatus::Error(message) => {
            println!("Error: {}", message)
        }
    }
}
```
**Output:**
```
Success: Welcome, John!
```
**Penjelasan:** Enum LoginStatus memiliki dua variant, yaitu Success dan Error. Keduanya dapat menyimpan pesan bertipe String. Program menggunakan match untuk memeriksa variant dan menampilkan pesan yang sesuai.

###  code snipet 5: Menangani Status Login Berhasil dan Gagal
Contoh ini menunjukkan bahwa enum dapat digunakan untuk membedakan beberapa kondisi dalam program. Setiap variant dapat membawa informasi yang berbeda.
```
enum LoginStatus {
    Success(String),
    Error(String),
}

fn main() {
    let result = LoginStatus::Error(
        String::from("Incorrect password")
    );

    match result {
        LoginStatus::Success(message) => {
            println!("Success: {}", message);
        }
        LoginStatus::Error(message) => {
            println!("Error: {}", message);
        }
    }
}
```
**Output:**
```
Error: Incorrect password
```
**Penjelasan:** Variabel result menyimpan variant Error dengan pesan kesalahan. Ketika diperiksa menggunakan match, program menjalankan bagian LoginStatus::Error dan menampilkan pesan yang tersimpan di dalamnya.

## Security and Privacy
Penggunaan enum dapat membantu meningkatkan keamanan dan konsistensi program karena pilihan nilai yang digunakan telah ditentukan sebelumnya. Hal ini dapat mengurangi kemungkinan penggunaan nilai yang tidak sesuai dengan kebutuhan program.
Selain itu, penggunaan match membantu memastikan setiap variant ditangani. Dengan demikian, kemungkinan adanya kondisi yang terlewat dapat dikurangi.
Meskipun demikian, enum bukan alat untuk mengenkripsi atau melindungi informasi pribadi. Data sensitif seperti kata sandi dan informasi akun tetap harus dikelola menggunakan mekanisme keamanan yang sesuai.

## Technical Summary
Enum merupakan tipe data dalam Rust yang digunakan untuk mengelompokkan beberapa pilihan nilai ke dalam satu tipe data. Setiap pilihan disebut variant dan dibuat menggunakan kata kunci enum.
Variant dapat diakses menggunakan operator :: dan diperiksa menggunakan match. Selain itu, variant juga dapat menyimpan data tambahan seperti String dan tipe data lainnya.
Penggunaan enum membantu membuat program lebih terstruktur, mudah dibaca, serta mempermudah penanganan berbagai kondisi dalam program.

## Spesifications
| Spesifikasi | Keterangan |
|---|---|
| Bahasa pemrograman | Rust |
| Nama fitur | Enums |
| Jenis tipe data | Enumerasi |
| Kata kunci deklarasi | 	enum |
| Komponen utama | Variant |
| Penulisan nama | PascalCase |
| Operator akses | :: |
| Pemeriksaan nilai | match |
| Penyimpanan data | Variant dapat menyimpan data tambahan |
| Tujuan penggunaan | Mengelompokkan pilihan nilai yang saling berkaitan |

## Compability
Rust Enums dapat digunakan bersama berbagai fitur dan tipe data lainnya dalam bahasa pemrograman Rust.
| Teknologi/Fitur | Dukungan atau Hubungan |
|---|---|
| Variables | Enum dapat disimpan ke dalam variabel. |
| Match | Digunakan untuk memeriksa dan menangani setiap variant enum. |
| String | Variant dapat menyimpan data berupa teks. |
| Integer | Variant dapat menyimpan data berupa angka. |
| Functions | Enum dapat digunakan sebagai parameter maupun nilai kembalian fungsi. |
| Structs | Enum dapat dikombinasikan dengan struct untuk mengelompokkan data. |
| Option | Enum bawaan Rust yang digunakan untuk merepresentasikan nilai yang tersedia atau tidak tersedia. |
| Result | Enum bawaan Rust yang digunakan untuk menangani hasil berhasil maupun kesalahan. |

## Reference
- W3Schools. (n.d.). Rust Enums. https://www.w3schools.com/rust/rust_enums.php.
