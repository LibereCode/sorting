//!TODO: speed: (--release) ~??? ms | (cargo flags): ~??? ms  | (debug) ~??? ms
//! See: ../../Cargo.toml

use std::time::Instant;

const DATA_LEN: i32 = 0x8_000; // i32::from(i16::MAX)

/// Will sort the list `data` with another shitty ass algorithm *select-sort*.
///
/// During each iteration, check if the current item is smaller than the `data[n]`,
/// and if so will update n to current index.
/// Will decrease the inner start-index by one of each outer iteration.
///
/// All cases are worst case, but at least it has few swaps
/// (and therefor faster than bubble-sort's worst case)
pub fn select_sort(data: &mut [i32]) {
    let len = data.len();
    for i in 0..len {
        let mut n = len - 1;
        for j in i..len {
            if data[j] < data[n] {
                n = j;
            }
        }
        data.swap(i, n);
        // let tmp = data[i];
        // data[i] = data[n];
        // data[n] = tmp;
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
    let mut data: Vec<i32> = (0..DATA_LEN).rev().collect();

    let start = Instant::now();
    select_sort(&mut data);
    let elapsed = start.elapsed();

    println!("Sorted {DATA_LEN} items in {elapsed:?}");
}
