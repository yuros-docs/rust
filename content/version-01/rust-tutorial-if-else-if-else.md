---
date: 2026-12-29T02:00:00+07:00
title: "Rust If...Else"
group: "Rust"
sorts: 16
terms: "programing"
owner: Ayu Kamila
description: "Understanding the use of `if`, `else`, and `else if` conditions in Rust to control the flow of a program based on specific conditions."
---

## General
Dalam pemrograman, kondisi digunakan untuk menentukan tindakan yang harus dilakukan oleh program berdasarkan situasi tertentu. Salah satu cara untuk membuat keputusan tersebut adalah menggunakan pernyataan if...else.
Rust menyediakan beberapa bentuk percabangan, yaitu if, else, dan else if. Ketiganya digunakan untuk memeriksa kondisi yang menghasilkan nilai boolean, yaitu true atau false.

### Penggunaan If
if digunakan untuk menjalankan suatu blok kode apabila kondisi yang diperiksa bernilai true. Jika kondisi bernilai false, maka blok kode tersebut akan dilewati.``
```
fn main() {
    let number = 7;

    if number > 5 {
        println!("Angka lebih besar dari 5.");
    }
}
```
Pada contoh tersebut, program memeriksa apakah nilai number lebih besar dari 5. Karena kondisinya benar, program menjalankan perintah println!().

### Penggunaan If...Else
Selain if, Rust menyediakan else untuk menentukan tindakan alternatif ketika kondisi pada if bernilai false.
``` 
fn main() {
    let age = 16;

    if age >= 18 {
        println!("You can vote.");
    } else {
        println!("You are too young to vote.");
    }
}
```
Pada kode tersebut, program memeriksa nilai age. Jika usia memenuhi kondisi, program menjalankan blok if. Sebaliknya, jika kondisi tidak terpenuhi, program menjalankan blok else.

### Penggunaan Else If
else if digunakan ketika program perlu memeriksa lebih dari satu kondisi. Pemeriksaan dilakukan secara berurutan, mulai dari kondisi pertama hingga menemukan kondisi yang bernilai true.```
```
fn main() {
    let score = 85;

    if score >= 90 {
        println!("Grade: A");
    } else if score >= 80 {
        println!("Grade: B");
    } else if score >= 70 {
        println!("Grade: C");
    } else {
        println!("Grade: F");
    }
}
```
Pada contoh tersebut, program memeriksa nilai score secara bertahap. Karena nilai 85 memenuhi kondisi kedua, program menampilkan Grade B dan tidak melanjutkan pemeriksaan kondisi berikutnya.

### If sebagai Expression
Berbeda dari beberapa bahasa pemrograman lain, Rust memungkinkan if...else digunakan sebagai expression, yaitu bagian kode yang menghasilkan suatu nilai dan dapat disimpan ke dalam variabel.
```
fn main() {
    let time = 20;

    let greeting = if time < 18 {
        "Good day."
    } else {
        "Good evening."
    };

    println!("{}", greeting);
}
```
Dalam penggunaan ini, setiap blok harus menghasilkan tipe data yang sama. Selain itu, else wajib disertakan agar selalu ada nilai yang dihasilkan, baik ketika kondisi benar maupun salah.

## Attribute
- **If:** Menjalankan blok kode ketika kondisi bernilai true.
- **Else:** Menjalankan blok kode ketika kondisi if bernilai false.
- **Else If:** Memeriksa kondisi tambahan apabila kondisi sebelumnya tidak terpenuhi.
- **Comparison Operators:** Operator perbandingan seperti <, >, <=, >=, ==, dan != untuk membentuk kondisi.
- **Boolean:** Hasil pemeriksaan kondisi berupa true atau false.
- **If Expression:** Penggunaan if...else untuk menghasilkan nilai yang dapat disimpan ke dalam variabel.

## Example
###  code snipet 1: Menggunakan If
Contoh ini menunjukkan penggunaan if untuk memeriksa apakah sebuah angka lebih besar dari nilai tertentu.
```
fn main() {
    let number = 10;

    if number > 5 {
        println!("Angka lebih besar dari 5.");
    }
}
```
**Output:**
```
Angka lebih besar dari 5.
```
**Penjelasan:** Variabel number memiliki nilai 10. Program memeriksa apakah angka tersebut lebih besar dari 5. Karena kondisi bernilai true, perintah di dalam blok if dijalankan.

###  code snipet 2: Menggunakan If dan Else
Contoh ini memperlihatkan penggunaan if dan else untuk menentukan hasil berdasarkan suatu kondisi.
```
fn main() {
    let temperature = 30;

    if temperature > 35 {
        println!("Cuaca sangat panas.");
    } else {
        println!("Cuaca tidak terlalu panas.");
    }
}
```
**Output:**
```
Cuaca tidak terlalu panas.
```
**Penjelasan:** Program memeriksa apakah suhu lebih besar dari 35. Karena nilai suhu adalah 30, kondisi bernilai false. Oleh karena itu, program menjalankan blok else.

###  code snipet 3: Menggunakan Else If
Contoh ini menggunakan beberapa kondisi untuk menentukan kategori nilai berdasarkan skor yang diperoleh.
```
fn main() {
    let score = 85;

    if score >= 90 {
        println!("Grade: A");
    } else if score >= 80 {
        println!("Grade: B");
    } else if score >= 70 {
        println!("Grade: C");
    } else {
        println!("Grade: F");
    }
}
```
**Output:**
```
Grade: B
```
**Penjelasan:** Program memeriksa nilai score mulai dari kondisi pertama. Nilai 85 tidak memenuhi syarat Grade A, tetapi memenuhi syarat Grade B. Karena itu, program menampilkan Grade B dan menghentikan pemeriksaan kondisi berikutnya.

###  code snipet 4: Menggunakan If sebagai Expression
Selain menentukan instruksi yang dijalankan, if...else juga dapat digunakan untuk menghasilkan nilai yang disimpan ke dalam variabel.
```
fn main() {
    let time = 20;

    let greeting = if time < 18 {
        "Good day."
    } else {
        "Good evening."
    };

    println!("{}", greeting);
}
```
**Output:**
```
Good evening.
```
**Penjelasan:** Variabel time memiliki nilai 20. Karena kondisi time < 18 bernilai false, program memilih nilai dari blok else, yaitu "Good evening.". Nilai tersebut kemudian disimpan ke dalam variabel greeting dan ditampilkan.

###  code snipet 5: Menggunakan If Expression dengan Sintaks Sederhana
Rust juga memperbolehkan penulisan if...else dalam bentuk yang lebih singkat apabila setiap blok hanya menghasilkan satu expression.
```
fn main() {
    let time = 10;

    let greeting = if time < 18 {
        "Good day."
    } else {
        "Good evening."
    };

    println!("{}", greeting);
}
```
**Output:**
```
Good day.
```
**Penjelasan:** Karena nilai time adalah 10, kondisi time < 18 bernilai true. Program memilih "Good day." sebagai nilai variabel greeting. Penulisan kondisi juga dapat diringkas menjadi satu baris jika setiap blok hanya berisi satu expression.

## Security and Privacy
Penggunaan if...else dapat membantu program memeriksa kondisi sebelum menjalankan suatu instruksi. Misalnya, program dapat melakukan validasi masukan pengguna atau memeriksa apakah suatu data memenuhi persyaratan tertentu.
Namun, kondisi if...else tidak secara otomatis menjamin keamanan data. Pemeriksaan seperti autentikasi pengguna dan validasi informasi tetap harus dirancang dengan benar. Hindari menampilkan informasi sensitif, seperti kata sandi atau token akses, melalui println!().

## Technical Summary
if...else merupakan struktur percabangan dalam Rust yang digunakan untuk menentukan instruksi berdasarkan kondisi tertentu. if menjalankan kode ketika kondisi bernilai true, sedangkan else menjalankan kode ketika kondisi bernilai false. Untuk memeriksa beberapa kondisi, Rust menyediakan else if.
Selain sebagai pernyataan percabangan, if...else juga dapat digunakan sebagai expression untuk menghasilkan nilai yang disimpan ke dalam variabel. Ketika digunakan sebagai expression, blok if dan else harus menghasilkan tipe data yang sama, serta else wajib disertakan.

## Spesifications
| Spesifikasi | Keterangan |
|---|---|
| Bahasa pemrograman | Rust |
| Nama fitur | If...Else |
| Jenis struktur | Percabangan atau kondisi |
| Kata kunci utama | if, else, else if |
| Operator perbandingan | <, >, <=, >=, ==, != |
| Tipe hasil kondisi | Boolean (true atau false) |
| Penggunaan | Pernyataan dan expression |
| Syarat expression | Setiap cabang menghasilkan tipe data yang sama |
| Fungsi utama | Mengatur jalannya program berdasarkan kondisi |


## Compability
| Teknologi/Fitur | Dukungan atau Hubungan |
|---|---|
| Boolean | Digunakan sebagai hasil pemeriksaan kondisi if. |
| Comparison Operators | Membantu membandingkan nilai untuk menentukan kondisi. |
| Logical Operators | Operator &&, ||, dan ! dapat digunakan untuk menggabungkan atau membalik kondisi. |
| Variables | Nilai variabel dapat digunakan sebagai dasar pemeriksaan kondisi. |
| Functions | Percabangan dapat ditulis di dalam fungsi Rust. |
| Match | Dapat digunakan sebagai alternatif untuk menangani banyak kemungkinan kondisi. |
| Rust Compiler | Memeriksa sintaks dan kesesuaian tipe data pada expression. |
| Rust Playground | Dapat digunakan untuk mencoba dan menjalankan kode Rust secara daring. |

## Reference
- W3Schools. (n.d.). Rust If .. Else Conditions. https://www.w3schools.com/rust/rust_if_else.php. 
