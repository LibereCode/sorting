//! speed: (--release) ~0.472 ms | (cargo flags): ~49.55 ms  | (no flags) ~??? ms
//! See: <../../Cargo.toml>
//! [wikipedia](https://en.wikipedia.org/wiki/Merge_sort)

use std::{fmt::Display, time::Instant};

// const DATA_LEN: i32 = 0x100_000; // took just 18.9 ms !!
const DATA_LEN: i32 = 0x8_000;

/// Used in `merge_sort()`
///
/// Unsure if I should use `Ord` or `PartialOrd`(allows using f32|f64)
///
/// # Example
/// ```rust
/// use sorting::merge::merge_pair;
/// let mut lhs: Vec<i32> = vec![3, 1];
/// let mut rhs: Vec<i32> = vec![2, 4];
/// let merged: Vec<i32> = merge_pair(&lhs, &rhs);
/// assert_eq!(&merged, &[2, 3, 1, 4]);
/// ```
/// ```rust
/// use sorting::merge::merge_pair;
/// let mut lhs: Vec<&str> = vec!["3", "\n", "a"];
/// let mut rhs: Vec<&str> = vec!["$", "1", "4"];
/// let merged: Vec<&str> = merge_pair(&lhs, &rhs);
/// assert_eq!(&merged, &["$", "1", "3", "\n", "4", "a"]);
/// ```
/// ```rust
/// use sorting::merge::merge_pair;
/// let mut lhs: Vec<i32> = vec![33, 73, 13, 12];
/// let mut rhs: Vec<i32> = vec![14, 71, 99, 21];
/// let merged: Vec<i32> = merge_pair(&lhs, &rhs);
/// assert_eq!(&merged, &[14, 33, 71, 73, 13, 12, 99, 21]);
/// ```
pub fn merge_pair<T: Ord + Copy>(lhs: &[T], rhs: &[T]) -> Vec<T> {
    let mut out: Vec<T> = Vec::with_capacity(lhs.len() + rhs.len());
    let (mut i, mut j) = (0usize, 0usize);

    while i < lhs.len() && j < rhs.len() {
        if lhs[i] <= rhs[j] {
            out.push(lhs[i]);
            i += 1;
        } else {
            out.push(rhs[j]);
            j += 1;
        }
    }

    // add leftovers
    out.extend_from_slice(&lhs[i..]);
    out.extend_from_slice(&rhs[j..]);
    out
}

/// A pretty good algorithm. Basically split list apart into smaller lists until
/// you have a bunch of 1 item lists, then you will merge them in a sorted manner.
///
/// Either way: HOLY SHIT IT IS MUCH FASTER !
pub fn merge_sort<T: Ord + Copy + Display>(data: &mut [T]) {
    let len = data.len();
    if len <= 1 {
        return;
    }

    let mid = data.len() / 2;
    let merged = {
        let (lhs, rhs) = data.split_at_mut(mid); // <- the smaller boxes are made here
        merge_sort(lhs);
        merge_sort(rhs);

        merge_pair(lhs, rhs)
    };

    data.clone_from_slice(&merged);

    // I didn't know you could do this, THIS IS HUGE!
    // Will not do stuff inside when running with `--release` flag
    if cfg!(debug_assertions) {
        print!(
            "\x1b[2K󰒓 byte[0,len/2,len-1] == {},{},{}\n\x1b[A\r",
            data[0],
            data[len / 2],
            data[len - 1],
        );
    }
}

pub fn run() {
    // worst case for bubble sort (reversed order)
    let mut data: Vec<i32> = (0..DATA_LEN).rev().collect::<Vec<i32>>();

    let start = Instant::now();
    merge_sort(&mut data);
    let elapsed = start.elapsed();
    println!();
    // println!("{data:?}");

    println!("Sorted {} items in {elapsed:?}", data.len());
}
