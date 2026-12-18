# bubble sort

## main.c diff

Diff of [main.c](./main.c) and assembly from both
the [fast](./main.c.fast.s) and [slow](./main.c.slow.s) versions.

### fast

```c bubble.c fast snippet
if (*(data + i) > *(data + i + 1)) {
  new_n = i + 1;
  int tmp = *(data + i);
  *(data + i) = *(data + i + 1);     // M
  *(data + i + 1) = tmp;             // M
}
```

```asm fast.s
# -- snip --
                             # D
movl %ecx, -4(%rbx,%rax,4)   # M 48.
movl %eax, %r13d             #   49.
                             # D
movl %edx, (%rbx,%rax,4)     # M 50.
# -- snip --
```

### slow

```c bubble.c slow snippet
if (*(data + i) > *(data + i + 1)) {
  new_n = i + 1;
  int tmp = *(data + i);
  *(data + i) = *(data + new_n); // BUG for some reason this
  *(data + new_n) = tmp;         //     runs 10x slower
}
```

```asm slow.s
# -- snip --
movd %edx, %xmm0             # A 48.
movd %ecx, %xmm1             # M 49.
movl %eax, %r13d             #   50.
punpckldq %xmm1, %xmm0       # A 51.
movq %xmm0, -4(%rbx,%rax,4)  # M 52.
# -- snip --
```
