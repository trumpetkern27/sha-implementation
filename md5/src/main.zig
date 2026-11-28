const std = @import("std");
const Io = std.Io;

pub fn main(init: std.process.Init) !void {
	var stdout_buf: [1024]u8 = undefined;
	var stdout_writer = std.Io.File.stdout().writer(init.io, &stdout_buf);
	const stdout = &stdout_writer.interface;

	// bc virtually everything can cause an error...
	// the alternative won't compile bc ther |err| ends up being a union of an error and void, which apparently print doesn't like
	const istty = try std.Io.File.stdin().isTty(init.io);
	if (!istty) {
		var stdin_buf: [1024]u8 = undefined;
		var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buf);
		const stdin = &stdin_reader.interface;
		const line = try stdin.takeDelimiterExclusive('\n');
		try stdout.print("{s}\n", .{line});
	} else {
		try stdout.print("{s}\n", .{"womp womp"});
	}

	defer stdout.flush() catch {};
}
