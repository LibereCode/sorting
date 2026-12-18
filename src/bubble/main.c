//! speed: ~166 ms | (unoptimized) ~890 ms
//! See: ../../Makefile

// clang-format off
//go:build ignore
// clang-format on

#include <bits/time.h>
#include <stdio.h>
#include <time.h>

#define DATA_LEN 0x8000

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Is `*(data + x)` faster than `data[x]` ?
///
/// Either way: 🫧 sort
void bubble_sort(int *data, int len) {
  int n = len;
  int new_n;
  while (n > 1) {
    new_n = 1;
    for (int i = 0; i < n - 1; i++) {
      // if (data[i] > data[i + 1]) {
      //   int tmp = data[i];
      //   data[i] = data[i + 1];
      //   data[i + 1] = tmp;
      //   new_n = i + 1;
      // }
      if (*(data + i) > *(data + i + 1)) {
        new_n = i + 1;
        int tmp = *(data + i);
        *(data + i) = *(data + i + 1);
        *(data + i + 1) = tmp;
        // *(data + i) = *(data + new_n); // BUG for some reason this
        // *(data + new_n) = tmp;         //     runs 10x slower
      }
    }
    n = new_n;
    // printf("\x1b[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\x1b[A\r", data[1],
    //        data[len / 2], data[len - 1]);
    printf("\x1b[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\x1b[A\r", *(data),
           *(data + len / 2), *(data + len - 1));
  }
  putchar('\n');
}

int main(void) {
  int data[DATA_LEN];
  for (int i = 0; i < DATA_LEN; i++)
    data[i] = DATA_LEN - 1 - i;

  struct timespec t_start, t_end;
  clock_gettime(CLOCK_MONOTONIC, &t_start);

  bubble_sort(data, DATA_LEN);

  clock_gettime(CLOCK_MONOTONIC, &t_end);
  double ms = (t_end.tv_sec - t_start.tv_sec) * 1000.0 +
              (t_end.tv_nsec - t_start.tv_nsec) / 1e6;

  // for (int i = 0; i < DATA_LEN; i++)
  //   printf("%d ", data[i]);
  // printf("\n");
  printf("Sorted %d items in %.2f ms\n", DATA_LEN, ms);
  return 0;
}
