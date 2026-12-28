### Rust (1 file)

**`Rust-Error-Handling.md`**
```markdown
---
date: 2026-12-24 09:00:00 +0700
title: Rust Error Handling
group: RUST ERRORS
sorts: 55
terms: programming
owner: Intania Arzaqina
description: Recoverable and unrecoverable error handling in Rust using Result and Option.
---

## General
Rust separates recoverable errors (`Result<T, E>`) from unrecoverable errors (`panic!`), and uses `Option<T>` for optional values.

## Attribute
- `Ok(val)` / `Err(err)`, `Some(val)` / `None`, propagation operator `?`.

## Example
```rust
fn parse_double(input: &str) -> Result<i32, std::num::ParseIntError> {
    let n = input.trim().parse::<i32>()?;
    Ok(n * 2)
}

fn main() {
    println!("{:?}", parse_double("21"));
}
