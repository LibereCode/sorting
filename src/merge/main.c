//! speed: (print) ~43.67 ms | (silent) ~0.50ms | (unoptimized) ~??? ms
//! See: ../../Makefile
//! Much of the code is from
//! [wikipedia](https://en.wikipedia.org/wiki/Merge_sort#Bottom-up_implementation)

// clang-format off
//go:build ignore
// clang-format on

#include <bits/time.h>
#include <stdio.h>
#include <time.h>

#define DATA_LEN 0x8000

void copy_arr(int lhs[], int begin, int end, int rhs[]) {
  for (int k = begin; k < end; ++k) {
    rhs[k] = lhs[k];
  }
}

void merge_pair(int lhs[], int begin, int middle, int end, int rhs[]) {
  int i = begin;
  int j = middle;

  for (int k = begin; k < end; ++k) {
    if (i < middle && (j >= end || lhs[i] <= lhs[j])) {
      rhs[k] = lhs[i];
      i++;
    } else {
      rhs[k] = lhs[j];
      j++;
    }
  }
}

void split_merge(int lhs[], int begin, int end, int rhs[]) {
  if (end - begin <= 1) {
    return;
  }

  int middle = (begin + end) / 2;

  split_merge(rhs, begin, middle, lhs);
  split_merge(rhs, middle, end, lhs);

  merge_pair(rhs, begin, middle, end, lhs);

  printf("\x1b[2K󰒓 byte[0,len/2,len-1] == %d,%d,%d\n\x1b[A\r", *(lhs),
         *(lhs + (DATA_LEN - 1) / 2), *(lhs + DATA_LEN - 1));
}

/// Entry-point
void merge_sort(int lhs[], int rhs[], int n) {
  copy_arr(lhs, 0, n, rhs);
  split_merge(lhs, 0, n, rhs);
}

int main(void) {
  static int data_l[DATA_LEN];
  static int data_r[DATA_LEN];
  for (int i = 0; i < DATA_LEN; i++)
    data_l[i] = DATA_LEN - 1 - i;

  struct timespec t_start, t_end;
  clock_gettime(CLOCK_MONOTONIC, &t_start);

  merge_sort(data_l, data_r, DATA_LEN);

  clock_gettime(CLOCK_MONOTONIC, &t_end);
  double ms = (t_end.tv_sec - t_start.tv_sec) * 1000.0 +
              (t_end.tv_nsec - t_start.tv_nsec) / 1e6;

  putchar('\n');
  printf("Sorted %d items in %.2f ms\n", DATA_LEN, ms);
  return 0;
}
