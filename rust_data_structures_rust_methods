---
date: 2026-12-28T09:00:00+07:00
title: "Rust Methods"
group: "rust methods"
sorts: 1
terms: "programing"
owner: Fathimah Al Zahra
description: "Penjelasan method pada struct di Rust beserta contohnya."
---
## General
Struct dipakai untuk mengumpulkan data yang saling berkaitan. Function yang menjadi milik sebuah struct disebut method, dan ditulis di dalam blok `impl`.
Method dipanggil memakai titik, misalnya `objek.nama_method()`. Kalau perlu mengembalikan nilai, tulis `->` lalu tipe datanya. Function di dalam `impl` yang parameter pertamanya bukan `self` tidak dipanggil dari objek, melainkan dengan `::`, misalnya `NamaStruct::new()`. Rust tidak punya constructor khusus, nama `new` hanya kebiasaan.
## Attribute
| Bagian | Keterangan |
| --- | --- |
| `impl` | blok tempat method ditulis |
| `&self` | meminjam objek untuk dibaca |
| `&mut self` | meminjam objek untuk diubah, objek dibuat dengan `let mut` |
| `self.field` | mengakses data objek |
| `::` | memanggil associated function |
## Example
###  code 1
Info Buku
```rust
struct Book {
    title: String,
    pages: u32,
}

impl Book {
    fn summary(&self) {
        println!("{} ({} halaman)", self.title, self.pages);
    }
}

fn main() {
    let book = Book {
        title: String::from("Laskar Pelangi"),
        pages: 529,
    };
    book.summary();
}
```

Output:
```
Laskar Pelangi (529 halaman)
```
###  code 2
Luas Persegi Panjang
```rust
struct Rectangle {
    width: u32,
    height: u32,
}

impl Rectangle {
    fn area(&self) -> u32 {
        self.width * self.height
    }
}

fn main() {
    let room = Rectangle { width: 4, height: 6 };
    println!("Luas: {}", room.area());
}
```
Output:
```
Luas: 24
```
###  code 3
Cek Kelulusan
```rust
struct Student {
    name: String,
    score: u8,
}

impl Student {
    fn passed(&self) -> bool {
        self.score >= 75
    }
}

fn main() {
    let students = [
        Student { name: String::from("Nadia"), score: 88 },
        Student { name: String::from("Raka"), score: 60 },
    ];

    for student in &students {
        let status = if student.passed() { "lulus" } else { "remedial" };
        println!("{}: {}", student.name, status);
    }
}
```
Output:
```
Nadia: lulus
Raka: remedial
```
###  code 4
Saldo Dompet
```rust
struct Wallet {
    balance: u64,
}

impl Wallet {
    fn top_up(&mut self, amount: u64) {
        self.balance += amount;
    }

    fn pay(&mut self, amount: u64) -> bool {
        if amount > self.balance {
            return false;
        }
        self.balance -= amount;
        true
    }
}

fn main() {
    let mut wallet = Wallet { balance: 10_000 };
    wallet.top_up(15_000);

    println!("Bayar 20000: {}", wallet.pay(20_000));
    println!("Bayar 8000: {}", wallet.pay(8_000));
    println!("Sisa saldo: {}", wallet.balance);
}
```
Output:
```
Bayar 20000: true
Bayar 8000: false
Sisa saldo: 5000
```
###  code 5
Daftar Tugas

```rust
struct TodoList {
    items: Vec<String>,
}

impl TodoList {
    fn add(&mut self, task: &str) {
        self.items.push(task.to_string());
    }

    fn count(&self) -> usize {
        self.items.len()
    }

    fn show(&self) {
        for (i, task) in self.items.iter().enumerate() {
            println!("{}. {}", i + 1, task);
        }
    }
}

fn main() {
    let mut todo = TodoList { items: Vec::new() };
    todo.add("Belajar Rust");
    todo.add("Kumpulkan remedial");

    todo.show();
    println!("Total: {} tugas", todo.count());
}
```

Output:

```
1. Belajar Rust
2. Kumpulkan remedial
Total: 2 tugas
```

## Security and Privacy

- Aturan peminjaman (borrowing) membantu mencegah kesalahan akses memori.
- Input dari pengguna tetap perlu dicek, misalnya nominal pembayaran.
- Data pada contoh hanya data rekaan.

## Technical Summary
Semua function di dalam `impl` disebut associated function. Method adalah yang parameter pertamanya `self`, `&self`, atau `&mut self`.

## Spesifications
Sintaks method dijelaskan dalam The Rust Reference. File kode Rust berekstensi `.rs` dan dikompilasi dengan `rustc` atau Cargo.

## Compability
| Teknologi | Keterangan |
| --- | --- |
| Windows, Linux, macOS | didukung oleh compiler Rust |
| Cargo | dipakai untuk menjalankan dan mengelola proyek |
| WebAssembly | Rust bisa dikompilasi ke WebAssembly |

## Reference
- The Rust Project. (n.d.). Method syntax. The Rust programming language. https://doc.rust-lang.org/book/ch05-03-method-syntax.html
- W3Schools. (n.d.). Rust methods. https://www.w3schools.com/rust/rust_methods.php
