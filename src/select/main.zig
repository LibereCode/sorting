//! speed: (--Doptimize=fast) ~185 ms | (debug) ~1420 ms
//! See <../../build.zig>
const std = @import("std");

/// Will sort the list `data` with another shitty ass algorithm *select-sort*.
///
/// During each iteration, check if the current item is smaller than the `data[n]`,
/// and if so will update n to current index.
/// Will decrease the inner start-index by one of each outer iteration.
///
/// All cases are worst case, but at least it has few swaps
/// (and therefor faster than bubble-sort's worst case)
fn select_sort(data: []i32) void {
    const len: usize = data.len;
    for (0..(len - 1)) |i| {
        var n: usize = len - 1;
        for (0..(len - 1)) |j| {
            if (data[j] > data[n]) {
                n = j;
            }
        }
        const tmp = data[i];
        data[i] = data[n];
        data[n] = tmp;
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
    select_sort(&data);
    const elapsed_ns = start.durationTo(std.Io.Clock.awake.now(init.io)).nanoseconds;

    std.debug.print("Sorted {d} items in {d} ms\n", .{ DATA_LEN, @divTrunc(elapsed_ns, 1_000_000) });
}
