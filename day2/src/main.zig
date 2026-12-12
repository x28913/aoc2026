const std = @import("std");

const pattern = "roygbv";

inline fn d(prev: usize, pos: usize) usize {
    return (pos + pattern.len - prev - 1) % pattern.len + 1;
}

inline fn posOf(color: u8) usize {
    return std.mem.findScalar(u8, pattern, color).?;
}

fn totalDist(input: []const u8) usize {
    var distance: usize = 0;
    var prev_pos: usize = 0;

    for (input) |color| {
        const p = posOf(color);
        distance += d(prev_pos, p);
        prev_pos = p;
    }
    return distance;
}

fn reorder(input: []u8) void {
    var prev_pos: usize = 0;
    for (input, 0..) |anchor_color, anchor_idx| {
        const anchor_pos = posOf(anchor_color);
        const anchor_dist = d(prev_pos, anchor_pos);

        var i: usize = anchor_idx + 1;
        var best_idx: ?usize = null;
        var best_dist: usize = anchor_dist;
        while (i < input.len) : (i += 1) {
            const next_color = input[i];
            const next_pos = posOf(next_color);
            const new_dist = d(prev_pos, next_pos);

            if (new_dist > best_dist) {
                best_idx = i;
                best_dist = new_dist;
            }
        }
        if (best_idx) |found| {
            std.mem.swap(u8, &input[anchor_idx], &input[found]);
        }
        prev_pos = posOf(input[anchor_idx]);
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
