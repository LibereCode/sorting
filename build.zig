//! See [docs](https://ziglang.org/learn/build-system/)

const std = @import("std");

const targets: []const []const u8 = &.{"bubble"}; // TODO: add: {, "sort"}

/// # Usage
/// ```sh
/// zig build run                   # debug (slow)
/// zig build run -Doptimize=fast   # optimized (fast)
/// ```
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    for (targets) |name| {
        const path = b.path(b.fmt("src/{s}/main.zig", .{name}));
        const exe = b.addExecutable(.{
            .name = name,
            .root_module = b.createModule(.{
                .root_source_file = path,
                .target = target,
                .optimize = optimize,
            }),
        });

        b.installArtifact(exe);
        const run_exe = b.addRunArtifact(exe);

        const run_step = b.step(name, b.fmt("{s}", .{name}));
        run_step.dependOn(&run_exe.step);
    }
}
