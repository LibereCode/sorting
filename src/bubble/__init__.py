"""~speed~ time: (uv) ~36000 ms 🥶 (python) ~36900 ms"""

import time

DATA_LEN: int = 32_768
"""Length of data list."""


def bubble_sort(data: list[int]) -> None:
    """
    Will sort the list `data` with the shitty ass algorithm *bubble-sort*.

    During each iteration, swap with next item if that item is smaller.
    Will first iterate over all items,
    then it will only iterate until the last known unsorted.

    Either way: 🫧 sort
    """
    length: int = len(data)
    n: int = length
    new_n: int

    while n > 1:
        new_n = 1
        for i in range(n - 1):
            if data[i] > data[i + 1]:
                data[i], data[i + 1] = data[i + 1], data[i]
                new_n = i + 1

        n = new_n
        print(
            f"\033[A\r\x1b[2K󰒓 byte[0,len/2,len-1] == {data[0]},{data[length // 2]},{data[length - 1]}"
        )


def main() -> None:
    data: list[int] = list(range(DATA_LEN).__reversed__())
    """Reversed: worst case scenario for *bubble-sort*"""

    print()

    start = time.perf_counter()
    bubble_sort(data)
    elapsed_ms = (time.perf_counter() - start) * 1000.0

    # print(data)
    print(f"Sorted {DATA_LEN} items in {elapsed_ms:.2f} ms")
