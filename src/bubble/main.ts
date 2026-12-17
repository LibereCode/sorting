/// speed: (bun) ~2900 ms | (node) ~3900 ms

const ts_DATA_LENGTH: number = 0x8_000;

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Either way: 🫧 sort
function ts_bubble_sort(data: number[]) {
    const len = data.length;
    var n: number = len;
    var new_n: number;
    while (n > 1) {
        new_n = 1;
        for (let i = 0; i < (len - 1); i++) {
            if (data[i] > data[i + 1]) {
                [data[i], data[i + 1]] = [data[i + 1], data[i]];
                new_n = i + 1;
            }
        }
        n = new_n;
        console.log(`\x1b[A\r\x1b[2K󰒓 byte[0,len/2,len-1] == ${data[0]},${data[Math.floor(len / 2)]},${data[len - 1]}`)
    }
}

const ts_data: number[] = Array.from({ length: ts_DATA_LENGTH }, (_, i) => ts_DATA_LENGTH - 1 - i);

console.log("")

const ts_start = performance.now();
ts_bubble_sort(ts_data); // replace with your sorting function
const ts_elapsedMs = performance.now() - ts_start;

console.log(`Sorted ${ts_DATA_LENGTH} items in ${ts_elapsedMs.toFixed(3)} ms`);
