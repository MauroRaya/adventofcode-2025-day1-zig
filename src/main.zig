const std = @import("std");
const fs = std.fs;
const io = std.io;
const mem = std.mem;
const fmt = std.fmt;
const debug = std.debug;
const print = debug.print;
const testing = std.testing;

pub fn rotate(input: i12, direction: u8, distance: i12) i12 {
    if (direction == 'L') {
        return @mod(input - distance, 100);
    } else if (direction == 'R') {
        return @mod(input + distance, 100);
    }
    return 0;
}

pub fn main() !void {
    const file: fs.File = try fs.cwd().openFile("rotations.txt", .{});
    defer file.close();

    var buf_reader = io.bufferedReader(file.reader());
    var in_stream = buf_reader.reader();

    var buf: [6]u8 = undefined;

    var input: i12 = 50;
    var password: u11 = 0;

    while (try in_stream.readUntilDelimiterOrEof(&buf, '\n')) |line| {
        const rotation: []const u8 = mem.trimRight(u8, line, "\n\r");

        const direction: u8 = rotation[0];
        const distance: i12 = try fmt.parseInt(i12, rotation[1..], 10);

        input = rotate(input, direction, distance);

        if (input == 0) password += 1;

        print("Rotation: {s}, Direction: {c}, Distance: {d}, New Input: {d}, Password Count: {d}\n", .{ rotation, direction, distance, input, password });
    }
}

test "rotate1RightWhenInput99Expect0" {
    const input = rotate(99, 'R', 1);
    try testing.expectEqual(0, input);
}

test "rotate1LeftWhenInput99Expect98" {
    const input = rotate(99, 'L', 1);
    try testing.expectEqual(98, input);
}

test "rotate1LeftWhenInput0Expect99" {
    const input = rotate(0, 'L', 1);
    try testing.expectEqual(99, input);
}

test "rotate1RightWhenInput0Expect1" {
    const input = rotate(0, 'R', 1);
    try testing.expectEqual(1, input);
}

test "rotate101LeftWhenInput0Expect99" {
    const input = rotate(0, 'L', 101);
    try testing.expectEqual(99, input);
}

test "rotate101RightWhenInput0Expect1" {
    const input = rotate(0, 'R', 101);
    try testing.expectEqual(1, input);
}

test "rotate501LeftWhenInput0Expect99" {
    const input = rotate(0, 'L', 501);
    try testing.expectEqual(99, input);
}

test "rotate501RightWhenInput0Expect1" {
    const input = rotate(0, 'R', 501);
    try testing.expectEqual(1, input);
}
