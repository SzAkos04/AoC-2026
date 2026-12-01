const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;
    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(init.io, "input.txt", .{ .mode = .read_only });
    defer file.close(init.io);

    var buf: [1024]u8 = undefined;

    var file_reader = file.reader(init.io, &buf);
    const reader = &file_reader.interface;

    var arr: std.ArrayList(u8) = .empty;
    defer arr.deinit(allocator);

    while (try reader.takeDelimiter('\n')) |line| {
        std.debug.print("{s}\n", .{line});
    }
}
