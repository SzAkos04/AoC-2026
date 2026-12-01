const std = @import("std");

const Entry = struct {
    num: i32,
    count: i32,

    fn sort_desc(_: void, a: Entry, b: Entry) bool {
        return a.count > b.count; // no need for tiebreaker
    }
};

pub fn main(init: std.process.Init) !void {
    const allocator = std.heap.page_allocator;
    const cwd = std.Io.Dir.cwd();

    // open file
    const file = try cwd.openFile(init.io, "input.txt", .{ .mode = .read_only });
    defer file.close(init.io);

    var buf: [1024]u8 = undefined;
    var file_reader = file.reader(init.io, &buf);
    const reader = &file_reader.interface;

    var map: std.AutoHashMap(i32, i32) = .init(allocator);
    defer map.deinit();

    while (try reader.takeDelimiter('\n')) |line| {
        // parse string into i32
        const n = try std.fmt.parseInt(i32, line, 10);
        if (map.contains(n)) {
            try map.put(n, map.get(n).? + 1);
        } else {
            try map.put(n, 1);
        }
    }

    var list: std.ArrayList(Entry) = .empty;
    defer list.deinit(allocator);

    var it = map.iterator();
    while (it.next()) |element| {
        try list.append(allocator, .{
            .num = element.key_ptr.*,
            .count = element.value_ptr.*,
        });
    }

    std.mem.sort(Entry, list.items, {}, Entry.sort_desc);

    var s1: i32 = 1;
    for (list.items[0..3]) |item| {
        s1 *= item.num;
        std.debug.print("({}; {})\n", .{ item.num, item.count });
    }
    std.debug.print("s1 = {}\n", .{s1});

    var s2: i32 = 1;
    const len = list.items.len;
    var i: usize = len - 3;
    while (i < len) : (i += 1) {
        const item = list.items[i];
        s2 *= item.num;
        std.debug.print("({}; {})\n", .{ item.num, item.count });
    }
    std.debug.print("s2 = {}\n", .{s2});
}
