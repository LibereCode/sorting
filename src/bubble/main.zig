//! speed: (--Doptimize=fast) ~147 ms | (debug) ~2320 ms
//! See <../../build.zig>
const std = @import("std");

/// Will sort the list `data` with the shitty ass algorithm *bubble-sort*.
///
/// During each iteration, swap with next item if that item is smaller.
/// Will first iterate over all items,
/// then it will only iterate until the last known unsorted.
///
/// Either way: 🫧 sort
fn bubble_sort(data: []i32) void {
    const len: usize = data.len;
    var n: usize = len;
    while (n > 1) {
        var new_n: usize = 1;
        for (0..(n - 1)) |i| {
            if (data[i] > data[i + 1]) {
                new_n = i + 1;
                const tmp = data[i];
                data[i] = data[new_n];
                data[new_n] = tmp;
            }
        }
        n = new_n;
        std.debug.print("\x1b[2K󰒓 byte[0,len/2,len-1] == {d},{d},{d}\n\x1b[A\r", .{
            data[0],
            data[data.len / 2],
            data[len - 1],
        });
    }
    std.debug.print("\n", .{});
}

const DATA_LEN: usize = 0x8_000; // == 32768

pub fn main(init: std.process.Init) !void {
    var data: [DATA_LEN]i32 = undefined; // .{0} * DATA_LEN;
    for (&data, 0..) |*slot, i| {
        slot.* = @intCast(DATA_LEN - 1 - i);
    }

    const start = std.Io.Clock.awake.now(init.io);
    bubble_sort(&data);
    const elapsed_ns = start.durationTo(std.Io.Clock.awake.now(init.io)).nanoseconds;

    std.debug.print("Sorted {d} items in {d} ms\n", .{ DATA_LEN, @divTrunc(elapsed_ns, 1_000_000) });
}
