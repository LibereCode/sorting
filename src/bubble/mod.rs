//! speed: (--release) ~195 ms | (cargo flags): ~205 ms  | (debug) ~3230 ms
//! See: ../../Cargo.toml

use std::time::Instant;
const DATA_LEN: i32 = 0x10_000; // i32::from(i16::MAX)

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Either way: 🫧 sort
#[allow(clippy::manual_swap)] // much faster
pub fn bubble_sort(data: &mut [i32]) {
    let len = data.len();
    let mut n = len;
    let mut new_n: usize;
    while n > 1 {
        new_n = 1;
        for i in 0..(n - 1) {
            if data[i] > data[i + 1] {
                // data.swap(i, i + 1); // <- WARN really slow, but fixed with `--release` flag,
                //                         If i did this instead, time (debug): ~14430ms == ~14s
                let tmp = data[i];
                data[i] = data[i + 1];
                data[i + 1] = tmp;

                new_n = i + 1;
            }
        }
        n = new_n;
        if cfg!(debug_assertions) {
            print!(
                "\x1b[2K󰒓 byte[0,len/2,len-1] == {},{},{}\n\x1b[A\r",
                data[0],
                data[len / 2],
                data[len - 1],
            );
        }
    }
    println!();
}

pub fn run() {
    // worst case for bubble sort (reversed order)
    let mut data: Vec<i32> = (0..DATA_LEN).rev().collect();

    let start = Instant::now();
    bubble_sort(&mut data);
    let elapsed = start.elapsed();

    println!("Sorted {DATA_LEN} items in {elapsed:?}");
}
