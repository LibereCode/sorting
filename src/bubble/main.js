/// speed: (bun) ~3040 ms | (node) ~4250 ms

const DATA_LENGTH = 0x8_000;

/// Will sort the list `data` with the shitty ass algorithm * bubble - sort *.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Either way: 🫧 sort
function bubble_sort(data) {
    const len = data.length;
    var n = len;
    var new_n;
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

const data = Array.from({ length: DATA_LENGTH }, (_, i) => DATA_LENGTH - 1 - i);

console.log("")

const start = performance.now();
bubble_sort(data); // replace with your sorting function
const elapsedMs = performance.now() - start;

console.log(`Sorted ${DATA_LENGTH} items in ${elapsedMs.toFixed(3)} ms`);
