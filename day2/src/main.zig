const std = @import("std");
const Io = std.Io;

const pattern = "roygbv";

inline fn steps(prev: usize, pos: usize) usize {
    var s = (pos + pattern.len - prev) % pattern.len;
    if (s == 0) // same color
        s = pattern.len;
    return s;
}

inline fn posOf(color: u8) usize {
    return std.mem.findScalar(u8, pattern, color).?;
}

fn totalDist(input: []const u8) usize {
    var distance: usize = 0;
    var prev_pos: usize = 0;

    for (input) |color| {
        const p = posOf(color);
        distance += steps(prev_pos, p);
        prev_pos = p;
    }
    return distance;
}

fn reorder(input: []u8) void {
    var prev_pos: usize = 0;
    for (input, 0..) |fixed_color, fixed_idx| {
        std.debug.print("\ninput: {s}\n", .{input});
        const fixed_pos = posOf(fixed_color);
        const fixed_dist = steps(prev_pos, fixed_pos);

        var idx: usize = fixed_idx + 1;
        var found_idx: ?usize = null;
        var found_dist: usize = fixed_dist;
        while (idx < input.len) : (idx += 1) {
            const next_color = input[idx];
            const next_pos = posOf(next_color);
            const new_dist = steps(prev_pos, next_pos);

            std.debug.print("-- prev_pos = {d} '{c}'; next_pos = {d} '{c}'\n", .{ prev_pos, pattern[prev_pos], next_pos, pattern[next_pos] });
            if (new_dist > found_dist) {
                std.debug.print("-- '{c}' vs '{c}' ==> new_dist: {d} > found_dist: {d}\n", .{ fixed_color, next_color, new_dist, found_dist });
                found_idx = idx;
                found_dist = new_dist;
            }
        }
        if (found_idx) |found| {
            std.debug.print("Swapping '{c}' and '{c}'\n", .{ input[fixed_idx], input[found] });
            std.mem.swap(u8, &input[fixed_idx], &input[found]);
        }
        // If they were swapped -- fixed_pos is not the correct one to assign
        prev_pos = posOf(input[fixed_idx]);
    }
}

pub fn main() !void {
    const raw_input = comptime std.mem.trim(u8, @embedFile("input.txt"), &std.ascii.whitespace);
    var input: [raw_input.len]u8 = undefined;
    @memcpy(&input, raw_input);
    std.debug.print("input: '{s}'\n", .{input});
    std.debug.print("Initial distance ==> {d}\n", .{totalDist(&input)});
    reorder(&input);
    std.debug.print("Reodered from '{s}'\n", .{raw_input});
    std.debug.print("Reodered to   '{s}'\n", .{input});
    std.debug.print("Reodered distance ==> {d}\n", .{totalDist(&input)});
}

test "obbvb" {
    try std.testing.expectEqual(16, totalDist("obbvb"));
}

test "roygbv" {
    try std.testing.expectEqual(11, totalDist("roygbv"));
}

test "vbgyor" {
    try std.testing.expectEqual(30, totalDist("vbgyor"));
}

test "vvvvvv" {
    try std.testing.expectEqual(35, totalDist("vvvvvv"));
}

test "bvbbobyyvvr" {
    try std.testing.expectEqual(42, totalDist("bvbbobyyvvr"));
}
