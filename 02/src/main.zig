const std = @import("std");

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

    // furthest from r => r (6), v (5), b (4), g (3), y (2), o (1)
    for (instructions) |instruction| {
        if (instruction == 'r') {
            try rearranged.append(allocator, instruction);
        }
    }
    for (instructions) |instruction| {
        if (instruction == 'v') {
            try rearranged.append(allocator, instruction);
        }
    }
    for (instructions) |instruction| {
        if (instruction == 'b') {
            try rearranged.append(allocator, instruction);
        }
    }
    for (instructions) |instruction| {
        if (instruction == 'g') {
            try rearranged.append(allocator, instruction);
        }
    }
    for (instructions) |instruction| {
        if (instruction == 'y') {
            try rearranged.append(allocator, instruction);
        }
    }
    for (instructions) |instruction| {
        if (instruction == 'o') {
            try rearranged.append(allocator, instruction);
        }
    }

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
