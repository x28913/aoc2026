const std = @import("std");
const Io = std.Io;

fn dist(input: []const u8) usize {
    const pattern = "roygbv".*;
    var distance: usize = 1;
    var idx: usize = 1;
    var prev_color: u8 = 0;

    for (input) |color| {
        if (pattern[idx] == prev_color) {
            idx = (idx + 1) % pattern.len;
            distance += 1;
        }
        while (pattern[idx] != color) : (idx = (idx + 1) % pattern.len) {
            distance += 1;
        }
        prev_color = color;
    }
    return distance;
}

pub fn main() !void {
    const input = std.mem.trim(u8, @embedFile("input.txt"), &std.ascii.whitespace);
    const distance = dist(input);
    std.debug.print("\nFinal distance ==> {d}\n", .{distance});
}

test "obbvb" {
    try std.testing.expectEqual(16, dist("obbvb"));
}

test "roygbv" {
    try std.testing.expectEqual(11, dist("roygbv"));
}

test "vbgyor" {
    try std.testing.expectEqual(30, dist("vbgyor"));
}

test "vvvvvv" {
    try std.testing.expectEqual(35, dist("vvvvvv"));
}

test "bvbbobyyvvr" {
    try std.testing.expectEqual(42, dist("bvbbobyyvvr"));
}
