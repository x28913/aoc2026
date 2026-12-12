const std = @import("std");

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
        const fixed_pos = posOf(fixed_color);
        const fixed_dist = steps(prev_pos, fixed_pos);

        var idx: usize = fixed_idx + 1;
        var found_idx: ?usize = null;
        var found_dist: usize = fixed_dist;
        while (idx < input.len) : (idx += 1) {
            const next_color = input[idx];
            const next_pos = posOf(next_color);
            const new_dist = steps(prev_pos, next_pos);

            if (new_dist > found_dist) {
                found_idx = idx;
                found_dist = new_dist;
            }
        }
        if (found_idx) |found| {
            std.mem.swap(u8, &input[fixed_idx], &input[found]);
        }
        prev_pos = posOf(input[fixed_idx]);
    }
}

pub fn main() !void {
    const raw_input = comptime std.mem.trim(u8, @embedFile("input.txt"), &std.ascii.whitespace);
    var input: [raw_input.len]u8 = undefined;
    @memcpy(&input, raw_input);
    std.debug.print("Initial distance ==> {d}\n", .{totalDist(&input)});
    reorder(&input);
    std.debug.print("Reodered distance ==> {d}\n", .{totalDist(&input)});
}
