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
    for (table) |e| {
        if (e.id == 0) continue;
        std.debug.print("{d} => {d}\n", .{ e.id, e.count });
    }
    std.debug.print("\n", .{});
    const a = @as(u32, table[table.len - 1].id);
    const b = @as(u32, table[table.len - 2].id);
    const c = @as(u32, table[table.len - 3].id);
    std.debug.print("Result ==> {d}\n", .{a * b * c});
}
