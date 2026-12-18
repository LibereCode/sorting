# comparing sorting algorithms

<!-- rumdl-disable MD013 -->

Or better put "Comparing languages' implementation of different sorting algorithms"

Some dude on the youtube-comment-section claimed that ts/js bubble-sort were
faster than one written in c/c++.
He was/is wrong.

## Stats

### Info

I include a timer within the script,
so stuff like build-system will not bloat the time.
I do this for every language.
Example, could look like:

```rust
/* -- snip -- */
let start = Instant::now();
bubble_sort(&mut data); // <-- only this is included in the timer
let elapsed = start.elapsed();
/* -- snip -- */
```

$ Data length == `i16::MAX` == 2^15 == 0x8000 == 32768 $

### Bubble-sort

| lang                 | cli cmd                            | time (ms) old | time (ms)[^1] | vs c  |
| :------------------- | :--------------------------------- | :------------ | ------------- | ----- |
| ⚡ zig (fast)       | `zig build bubble -Doptimize=fast` | _N/A_         | 147 ms        | 0.886 |
| ⚡ zig (dev)        | `zig build bubble`                 | _N/A_         | 2820 ms       |       |
| 🔧 c `*(data+i)`    | `make c_bubble`                    | 0.2 ms [^2]   | 166 ms        | 1.000 |
| 🔧 c `data[i]`      | `make c_bubble`[^3]                | 254 ms        | 170 ms        |       |
| 🔧 c -O0            | `make c_bubble_slow`               | 670 ms        | 890 ms        |       |
| 🦀 rust release     | `cargo run --bin bubble --release` | 230 ms        | 195 ms        | 1.175 |
| 🦀 rust cargo flags | `cargo run --bin bubble`           | 755 ms        | 205 ms        |       |
| 🦀 rust (dev)       | `cargo run --bin bubble`[^4]       | 16500 ms      | 3230 ms       |       |
| 🐹 go               | `go run ./src/bubble`              | _N/A_         | 263 ms        | 1.584 |
| 🔷 ts 🥯 bun       | `bun run src/bubble/main.ts`       | 1880 ms [^5]  | 2900 ms       | 17.50 |
| 🟨 js 🥯 bun       | `bun run src/bubble/main.js`       | 1850 ms [^5]  | 3040 ms       | 18.31 |
| 🔷 ts 🟢 node      | `node src/bubble/main.ts`          | 4379 ms       | 3900 ms       | 23.49 |
| 🟨 js 🟢 node      | `node src/bubble/main.js`          | 4380 ms       | 4250 ms       | 25.60 |
| 🌚 lua              | `lua src/bubble/main.lua`          | 10930 ms      | 8040 ms       | 48.43 |
| 🐍 python uv        | `uv run bubble`                    | 44131 ms      | 36000 ms      | 217.9 |
| 🐍 python           | `python -m src.bubble`             | 44500 ms      | 36900 ms      | 222.3 |

### Select-sort

> [!TODO]
> Implement for all languages (not that hard, just copy and tweak).
>
> - [x] [c](./src/bubble/main.c)
> - [ ] go
> - [ ] js
> - [x] [lua](./src/bubble/main.lua)
> - [x] [rust](./src/bubble/mod.rs)
> - [ ] ts
> - [x] [zig](./src/bubble/main.zig)
>
> Then write a table like I did for [bubble-sort](#bubble-sort)

### Merge-sort

MUCH faster

| lang                 | cli cmd                           | time (ms)[^1] | vs c  |
| :------------------- | :-------------------------------- | ------------- | ----- |
| 🔧 c silent         | `make c_merge`                    | 0.50 ms       | 1.000 |
| 🔧 c print          | `make c_merge`                    | 43.67 ms      | 87.34 |
| 🦀 rust release     | `cargo run --bin merge --release` | 0.472 ms      | 0.944 |
| 🦀 rust cargo flags | `cargo run --bin merge`           | 49.55 ms      | 99.1  |

> [!TODO]
> Implement for all languages (not that hard, just copy and tweak).
>
> - [x] [c](./src/merge/main.c)
> - [ ] go
> - [ ] js
> - [/] [lua](./src/merge/main.lua)
> - [x] [rust](./src/merge/mod.rs)
> - [ ] ts
> - [ ] [zig](./src/merge/main.zig)
>
> Then write a table like I did for [bubble-sort](#bubble-sort)

## TODO

See [sorting algo wikipedia](https://en.wikipedia.org/wiki/Sorting_algorithm#Comparison_of_algorithms)

Planned sorting implementations (and their min|avg|max time complexity):

- [x] Bubble sort .....$ O(n) ......| O(n²) ......| O(n²) .....$
- [/] Selection sort ..$ O(n²) .....| O(n²) ......| O(n²) .....$
- [ ] Insertion sort ..$ O(n) ......| O(n²) ......| O(n²) .....$
- [/] Merge sort ......$ O(n log n) | O(n log n) .| O(n log n) $
- [ ] Quicksort .......$ O(n log n) | O(n log n) .| O(n²) .....$
- [ ] Heapsort ........$ O(n log n) | O(n log n) .| O(n log n) $
- [ ] Radix ...........$ O(n log n) | O(n log n) .| O(n log n) $

**n** = number of items; **k** = key range or base; **d** = number of digit passes.

## LICENSE

Copyleft (🄯) 2026 LibereCode. All Rights Reserved.
Licensed under the **EUPL-1.2**. See [the LICENSE](./LICENSE) for details.

## Feet

[^1]: Old version used a worse algorithm, but didn't print each (while-loop) iteration.

[^2]: Not actually that fast, just optimize away the entire sort.

[^3]: Need to edit <./src/bubble_sort.c>

[^4]: README.md#stats Need to edit <./Cargo.toml>

[^5]: Bun maybe cheated a little before?
