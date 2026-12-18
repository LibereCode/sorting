//! speed: (--release) ~195 ms | (cargo flags): ~205 ms  | (debug) ~3230 ms
//! See: <../../Cargo.toml>
//! [wikipedia](https://en.wikipedia.org/wiki/Merge_sort)

use std::{mem::take, time::Instant};

const DATA_LEN: i32 = 0x2_000;

fn split_data(mut data: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    let len = data.len();
    for i in 0..len {
        let i_len = data[i].len();
        let out = data[i].split_off(i_len / 2);
        data.push(out);
    }
    data
}
fn split_all(mut data: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    let mut len = data[0].len();
    while len != 1 {
        data = split_data(data);
        len = data[0].len();
    }
    data
}

fn merge_two(lhs: Vec<i32>, rhs: Vec<i32>) -> Vec<i32> {
    let mut out = Vec::new();
    let (mut i, mut j) = (0usize, 0usize);
    while i < lhs.len() && j < rhs.len() {
        if lhs[i] <= rhs[j] {
            out.push(lhs[i]);
            i += 1;
        } else {
            out.push(rhs[i]);
            j += 1;
        }
    }
    out.extend_from_slice(&lhs[i..]);
    out.extend_from_slice(&rhs[j..]);
    out
}
/// BUG: Does not sort correctly, and I don't really understand.
/// Fix that.
fn merge_all(mut data: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    while data.len() > 1 {
        let mut merged = Vec::with_capacity(data.len().div_ceil(2));
        let mut iter = data.into_iter(); // consumes data, yields owned Vec<i32>
        while let Some(l) = iter.next() {
            match iter.next() {
                Some(r) => merged.push(merge_two(l, r)),
                None => merged.push(l), // odd one out
            }
        }
        data = merged;
        print!(
            "\x1b[2K󰒓 byte[0,len/2,len-1] == {}, {}, {}\n\x1b[A\r",
            data[0][0],
            data[0][data[0].len() / 2],
            data[0][data[0].len() - 1],
        );
    }
    println!();
    data
}

// fn merge_all(mut data: )

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Either way: 🫧 sort
#[allow(clippy::manual_swap)] // much faster
pub fn merge_sort(data: &mut [i32]) {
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
        print!(
            "\x1b[2K󰒓 byte[0,len/2,len-1] == {},{},{}\n\x1b[A\r",
            data[0],
            data[len / 2],
            data[len - 1],
        );
    }
    println!();
}

pub fn run() {
    // worst case for bubble sort (reversed order)
    let mut data = (0..DATA_LEN).rev().collect::<Vec<i32>>().repeat(10);

    let start = Instant::now();

    // merge_sort(&mut data);
    let mut v_data = vec![data];
    v_data = split_all(v_data);
    v_data = merge_all(split_all(v_data));

    let elapsed = start.elapsed();
    println!("{v_data:?}");

    println!("Sorted {} items in {elapsed:?}", v_data.len());
}
