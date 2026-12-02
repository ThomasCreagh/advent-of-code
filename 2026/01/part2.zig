const std = @import("std");
const tokenizeScalar = std.mem.tokenizeScalar;
const tokenizeAny = std.mem.tokenizeAny;
const parseInt = std.fmt.parseInt;
const log = std.log;
const info = log.info;
const debug = log.debug;

const Allocator = std.mem.Allocator;

pub const std_options: std.Options = .{ .log_level = .info };

pub fn main() !void {
    const input = @embedFile("input");

    info("Answer: {d}", .{try solve(input)});
}

fn solve(input: []const u8) !usize {
    var lines = tokenizeScalar(u8, input, '\n');
    var counter: [1000]usize = @splat(0);

    while (lines.next()) |line| {
        const number = try parseInt(usize, line, 10);
        if (number > 999) {
            return error.CounterTooSmall;
        }
        counter[number] += 1;
    }

    const Final = struct { i: usize, count: usize };

    var top_3: [3]Final = undefined;

    top_3[0] = Final{ .count = 1000, .i = 0 };
    top_3[1] = Final{ .count = 1000, .i = 0 };
    top_3[2] = Final{ .count = 1000, .i = 0 };

    for (0..counter.len) |i| {
        if (counter[i] > 0 and counter[i] < top_3[2].count) {
            top_3[2] = Final{ .count = counter[i], .i = i };
        }
        if (top_3[2].count < top_3[1].count) {
            const t = top_3[1];
            top_3[1] = top_3[2];
            top_3[2] = t;
        }
        if (top_3[1].count < top_3[0].count) {
            const t = top_3[0];
            top_3[0] = top_3[1];
            top_3[1] = t;
        }
    }

    return top_3[0].i * top_3[1].i * top_3[2].i;
}
