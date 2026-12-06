const std = @import("std");
const Io = std.Io;

pub fn main() !void {
    var lines = std.mem.tokenizeScalar(u8, @embedFile("input.txt"), '\n');

    const Entry = packed struct { id: u16, count: u16 };
    var table: [1000]Entry = @splat(.{ .id = 0, .count = 0 });

    while (lines.next()) |line| {
        const n = try std.fmt.parseUnsigned(u16, line, 10);
        table[n].id = n;
        table[n].count += 1;
    }

    std.mem.sort(Entry, &table, {}, struct {
        fn lessThan(_: void, a: Entry, b: Entry) bool {
            return a.count < b.count;
        }
    }.lessThan);

    const index = std.mem.findNone(Entry, &table, &.{.{ .id = 0, .count = 0 }}) orelse 0;
    const entries = table[index..];

    for (entries) |e| {
        std.debug.print("{d} => {d}\n", .{ e.id, e.count });
    }
    std.debug.print("\n", .{});

    const a = @as(u32, entries[entries.len - 1].id);
    const b = @as(u32, entries[entries.len - 2].id);
    const c = @as(u32, entries[entries.len - 3].id);
    std.debug.print("Most used ==> {d} * {d} * {d} = {d}\n", .{ a, b, c, a * b * c });

    const d = @as(u32, entries[0].id);
    const e = @as(u32, entries[1].id);
    const f = @as(u32, entries[2].id);
    std.debug.print("Least used ==> {d} * {d} * {d} = {d}\n", .{ d, e, f, d * e * f });
}
