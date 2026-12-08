const std = @import("std");
const Io = std.Io;

fn dist(input: []const u8) usize {
    const pattern = "roygbv";
    var distance: usize = 0;
    var prev_pos: usize = 0;

    for (input) |color| {
        const pos = std.mem.findScalar(u8, pattern, color).?;
        var steps = (pos + pattern.len - prev_pos) % pattern.len;
        if (steps == 0) // same color
            steps = pattern.len;
        distance += steps;
        prev_pos = pos;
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
