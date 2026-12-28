---
Date: 2026-12-27T09:00:00+07:00
Title: "Rust Ownership"
Group: Rust
sorts: 27
Terms: "Programing"
Owner: Nur Adelia Sispa
Description: "Explanation of the ownership concept in Rust along with code examples."
---

## General

Ownership adalah sistem yang digunakan Rust untuk mengelola memori dengan aman. Jadi setiap nilai memiliki pemilik, biasanya berupa variabel. Jika pemiliknya keluar dari cakupan (scope), nilai tersebut akan otomatis dihapus.

Di Rust, kepemilikan bisa berpindah (move), misalnya saat nilai `String` diberikan ke variabel lain atau ke fungsi. Setelah berpindah, variabel lama tidak bisa digunakan lagi. Jika keduanya masih ingin digunakan, datanya bisa disalin dengan `clone()`. Sedangkan tipe sederhana seperti angka, `bool`, dan `char` akan disalin secara otomatis (copy).

Aturan ownership:

1. Setiap nilai memiliki satu pemilik.
2. Dalam satu waktu hanya boleh ada satu pemilik.
3. Nilai dihapus ketika pemiliknya keluar dari scope.

## Atribute

| Istilah | Penjelasan |
|---|---|
| Owner | Variabel yang memiliki suatu nilai |
| Scope | Area tempat variabel berlaku |
| Move | Pemindahan kepemilikan ke pemilik baru |
| Clone | Membuat salinan data dengan `.clone()` |
| Copy | Penyalinan otomatis pada tipe sederhana |
| Drop | Penghapusan nilai dari memori |

## Example

Bentuk umum:

```Rust
fn main() {
    let pemilik = String::from("nilai");

    //move
    let pemilik_baru = pemilik;    
    //clone       
    let salinan = pemilik_baru.clone();  

    println!("{} {}", pemilik_baru, salinan);
} // semua nilai dihapus (drop) di sini
```

### code snipet 1

Scope variabel.

```rust
fn main() {
    {
        let pesaan = String::from("Hai");
        println!("{}", pesan);
    } // pesan dihapus di sini
    println!("Selesai");
}
```

Output:

```
Hai
Selesai
```

### code snipet 2

Move : Tiket berpindah pemilik.

```rust
fn main() {
    let tiket_adel = String::from("Tiket A12");
    let tiket_dhika = tiket_adel;
    println!("Dhika memegang {}", tiket_dhika);
}
```

Output:

```
Dhika memegang Tiket A12
```

### code snipet 3

Clone: menyalin catatan.

```rust
fn main() {
    let asli = String::from("Tugas RPL");
    let mut salinan = asli.clone();
    salinan.push_str(" (revisi)");
    println!("Asli: {}", asli);
    println!("Salinan: {}, Salinan);
}
```

Output:

```
Asli: Tugas RPL
Salinan: Tugas RPL (Revisi)
```

### code snipet 4

Copy: Menyalin angka.

```rust
fn main() {
    let harga = 15000;
    let harga_promo = harga;
    println!("Normal: {}", harga);
    println!("Promo: {}", harga_promo - 2000);
}
```

Output:

```
Normal: 15000
Promo: 13000
```

### code snipet 5

Ownership pada fungsi.

```rust
fn tambah_salam(mut tek: String) -> String {
    teks.push_str(", selamat belajar");
    teks
}

fn main() {
    let nama = String::from("Adel");
    let hasil = tambah_salam(nama);
    println!("{}", hasil);
}
```

Output:

```
Adel, selamat belajar
```

## Security and Privacy

- Ownership mencegah penggunaan memori yang sudah dihapus (use-after-free).
- Memori tidak dibebaskan dua kali (double free).
- Ownership tidak mengenkripsi data, jadi data sensitif tetap harus dilindungi.

## Technical Summary

- Aturan ownership diperiksa oleh compiler saat kompilasi.
- Rust tidak menggunakan garbage collector.
- `String` dipindahkan (move), sedangkan angka, `bool`, dan `char` disalin (copy).
- Borrowing dengan `&` memungkinkan penggunaan nilai tanpa mengambil kepemilikan.

## Spesification

| Item | Keterangan |
|---|---|
| Bahasa | Rust |
| Ekstensi file | `.rs` |
| Compiler | `rustc` |
| Jenis fitur | Manajemen memori |

## Compability

| Platform / Teknologi | Dukungan | Keterangan |
|---|---|---|
| Windows | Ya | Program native |
| Linux | Ya | Program native |
| mac0S | Ya | Program native |
| WebAssembly | Ya | Aturan ownership tetap berlaku |
| Embedded | Ya | Bisa tanpa garbage collector |

## Reference

- W3Schools. (n.d.). Rust ownership. Retrieved December 27, 2026, from https://www.w3schools.com/rust/rust_ownership.php
