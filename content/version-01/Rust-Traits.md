---
date: 2026-12-25T16:30:00+07:00
title: "Kotlin Print Numbers"
group: "Kotlin Tutorial"
sorts: 64
terms: "programing"
owner: Azmia El Fakhira Averus
description: “An explanation of the basics of Kotlin, the println() and print() output functions, and how to print numbers and perform basic mathematical operations in Kotlin.”
---

## General
Kotlin adalah bahasa pemrograman modern yang dirilis pada tahun 2016 oleh JetBrains dan sepenuhnya kompatibel dengan Java, sehingga kode serta *library* Java dapat digunakan di dalam program Kotlin. Kotlin banyak digunakan untuk aplikasi seluler (terutama Android), pengembangan web, aplikasi *server-side*, hingga *data science*. Untuk menampilkan output (teks maupun nilai) ke layar, Kotlin menyediakan fungsi `println()` (menambahkan baris baru di akhir output) dan `print()` (tidak menambahkan baris baru di akhir output). Pada bagian **Print Numbers**, angka dapat dicetak langsung menggunakan `println()` **tanpa tanda kutip ganda** (berbeda dengan teks yang wajib berada di dalam tanda kutip), dan perhitungan matematika dasar (`+`, `-`, `*`, `/`) juga dapat dilakukan langsung di dalam `println()` di mana Kotlin menghitung hasilnya terlebih dahulu sebelum mencetaknya.

## Attribute
| Atribut / Elemen | Deskripsi |
| :--- | :--- |
| **`println()`** | Fungsi untuk mencetak teks atau angka dan otomatis menambahkan baris baru (*newline*) setelahnya. |
| **`print()`** | Fungsi untuk mencetak teks atau angka tanpa menambahkan baris baru di akhir output. |
| **Teks (String)** | Wajib ditulis di dalam tanda kutip ganda (`"..."`). |
| **Angka (Numbers)** | Ditulis langsung **tanpa** tanda kutip ganda (contoh: `3`, `358`, `50000`). |
| **Operator Matematika** | Mendukung `+` (tambah), `-` (kurang), `*` (kali), dan `/` (bagi) langsung di dalam fungsi output. |

## Example

### code snipet 1
```kotlin
fun main() {
    println(7)
    println(2026)
    println(15412)
}
// Output: 7, 2026, 15412
```

### code snipet 2
```kotlin
fun main() {
    print(100)
    print(" - ")
    print(200)
    print(" - ")
    println(300)
}
// Output: 100 - 200 - 300
```

### code snipet 3
```kotlin
fun main() {
    println(15000 + 25000)
    println(100000 - 45000)
}
// Output: 40000, 55000
```

### code snipet 4
```kotlin
fun main() {
    println(12 * 8)
    println(144 / 12)
    println(50 * 3 - 25)
}
// Output: 96, 12, 125
```

### code snipet 5
```kotlin
fun main() {
    print("Total skor tim A: ")
    println(25 + 18)
    print("Sisa kuota (GB): ")
    println(100 - 37)
}
// Output: Total skor tim A: 43 dan Sisa kuota (GB): 63
```

## Security and Privacy
- Type Safety: Kotlin membedakan secara ketat antara teks (yang diapit tanda kutip ganda) dan angka (tanpa tanda kutip), sehingga mencegah kesalahan tipe data saat menampilkan atau menghitung nilai.
- Statically-Typed & Safe: Sebagai bahasa modern yang dirancang aman (*concise and safe*), operasi aritmatika dasar dievaluasi secara aman sebelum dikirim ke aliran output standar (*stdout*).

## Technical Summary
- Fungsi `println()` dan `print()` digunakan untuk mencetak nilai ke konsol; perbedaannya hanya pada penambahan baris baru di akhir output.
- Ekspresi matematika di dalam `println()` dievaluasi terlebih dahulu oleh kompiler/runtime Kotlin sebelum hasil akhirnya dikonversi dan ditampilkan sebagai output.
- Mendukung sintaksis yang ringkas tanpa kewajiban tanda titik koma (`;`) di akhir baris.

## Spesifications
- Bahasa Pemrograman: Kotlin (dirilis 2016 oleh JetBrains).
- Fungsi Output: `println()` dan `print()`.
- Operator Aritmatika Dasar: `+`, `-`, `*`, `/`.
- Target Aplikasi: Mobile (Android), Web, Server-side, Data Science.

## Compability
- Kompatibel penuh dengan bahasa dan *library* Java.
- Berjalan di berbagai sistem operasi/platform: Windows, Mac, Linux, Raspberry Pi, dan lainnya.

## Reference
- W3Schools. (n.d.). Kotlin print numbers. W3Schools. [https://www.w3schools.com/kotlin/kotlin_output_numbers.php]
