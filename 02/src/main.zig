const std = @import("std");

fn priority(c: u8) u8 {
    return switch (c) {
        'r' => 6,
        'v' => 5,
        'b' => 4,
        'g' => 3,
        'y' => 2,
        'o' => 1,
        else => 0,
    };
}

fn lessThan(_: void, lhs: u8, rhs: u8) bool {
    return priority(lhs) > priority(rhs);
}

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;
    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(init.io, "input.txt", .{ .mode = .read_only });
    defer file.close(init.io);

    var io_buf: [4096]u8 = undefined;
    var file_reader = file.reader(init.io, &io_buf);
    const reader = &file_reader.interface;

    const contents = try reader.allocRemaining(allocator, .unlimited);
    defer allocator.free(contents);

    const instructions = std.mem.trimEnd(u8, contents, " \r\n\t");

    const default = "roygbv";

    var i: usize = 0;
    for (instructions) |instruction| {
        while (true) {
            i += 1;
            if (default[i % default.len] == instruction) {
                break;
            }
        }
    }
    std.debug.print("i: {}\n", .{i});

    // rearrange instructions
    var rearranged: std.ArrayList(u8) = .empty;
    defer rearranged.deinit(allocator);

    try rearranged.appendSlice(allocator, instructions);
    std.mem.sort(u8, rearranged.items, {}, lessThan);

    i = 0;
    for (rearranged.items) |instruction| {
        while (true) {
            i += 1;
            if (default[i % default.len] == instruction) {
                break;
            }
        }
    }
    std.debug.print("i: {}\n", .{i});
}
