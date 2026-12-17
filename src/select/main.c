//! speed: ~166 ms | (unoptimized) ~890 ms
//! See: ../../Makefile

// clang-format off
//go:build ignore
// clang-format on

#include <bits/time.h>
#include <stdio.h>
#include <time.h>

#define DATA_LEN 0x8000

/// Will sort the list `data` with another shitty ass algorithm *select-sort*.
///
/// During each iteration, check if the current item is smaller than the
/// `*(data + n)`, and if so will update n to current index. Will decrease the
/// inner start-index by one of each outer iteration.
///
/// All cases are worst case, but at least it has few swaps
/// (and therefor faster than bubble-sort's worst case)
void bubble_sort(int *data, int len) {
  for (int i = 0; i < len - 1; i++) {
    int n = 1;
    for (int j = i; j < len - 1; j++) {
      if (*(data + j) > *(data + n)) {
        n = j;
      }
    }
    int tmp = *(data + i);
    *(data + i) = *(data + n);
    *(data + n) = tmp;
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
