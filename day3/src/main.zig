const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    const raw_input = comptime std.mem.trim(u8, @embedFile("input.txt"), &std.ascii.whitespace);
    print("input: {s}\n", .{raw_input});
}
