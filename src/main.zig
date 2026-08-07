const std = @import("std");
const life = @import("life.zig");
const win = @import("window.zig");

pub fn main() !void {
    var game = life.Game.init();
    game.seed();

    try win.run(&game);
}
