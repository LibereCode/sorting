// speed: 263 ms
package main

import (
	"fmt"
	"time"
)

// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
//
// During each iteration, swap with next item if that item is smaller.
// Will first iterate over all items,
// then it will only iterate until the last known unsorted.
//
// Either way: 🫧 sort
func bubbleSort(data []int32) {
	length := len(data)
	n := length
	var new_n int
	for n > 1 {
		new_n = 1
		for i := range n - 1 {
			if data[i] > data[i+1] {
				data[i], data[i+1] = data[i+1], data[i]
				new_n = i + 1
			}
		}
		n = new_n
		fmt.Printf("\x1b[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\x1b[A\r", data[0],
			data[length/2], data[length-1])
	}
	println()
}

const DATA_LEN int = 0x8000

func main() {
	data := make([]int32, DATA_LEN)
	for i := range DATA_LEN {
		data[i] = int32(DATA_LEN - 1 - i)
	}

	start := time.Now()
	bubbleSort(data)
	elapsed := time.Since(start)

	fmt.Printf("Sorted %d items in %v\n", DATA_LEN, elapsed)
}
