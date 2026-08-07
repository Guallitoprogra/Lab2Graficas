const fb = @import("framebuffer.zig");

pub const Game = struct {
    framebuffer: fb.Framebuffer,
    next: fb.Framebuffer,
    generation: usize,

    pub fn init() Game {
        return .{
            .framebuffer = fb.Framebuffer.init(fb.black),
            .next = fb.Framebuffer.init(fb.black),
            .generation = 0,
        };
    }

    pub fn seed(self: *Game) void {
        self.framebuffer.clear(fb.black);

        addBlock(self, 8, 8);
        addBeehive(self, 28, 10);
        addLoaf(self, 50, 8);
        addBoat(self, 72, 12);
        addTub(self, 94, 9);

        addBlinker(self, 15, 35);
        addToad(self, 35, 32);
        addBeacon(self, 60, 35);
        addPulsar(self, 88, 25);
        addPentaDecathlon(self, 132, 20);

        addGlider(self, 12, 74);
        addGlider(self, 38, 84);
        addGlider(self, 120, 80);
        addLightweightSpaceship(self, 70, 76);
        addMiddleweightSpaceship(self, 104, 88);
        addGosperGliderGun(self, 5, 96);
        addAcorn(self, 52, 58);
        addAcorn(self, 104, 52);
        addRPentomino(self, 78, 56);
        addRPentomino(self, 145, 38);

        addGualitoSignal(self, 18, 58);
        addGualitoSignal(self, 128, 58);
    }

    pub fn update(self: *Game) void {
        var y: i32 = 0;
        while (y < fb.height) : (y += 1) {
            var x: i32 = 0;
            while (x < fb.width) : (x += 1) {
                const neighbors = self.countNeighbors(x, y);
                const is_alive = aliveAt(&self.framebuffer, x, y);

                const should_live = if (is_alive)
                    neighbors == 2 or neighbors == 3
                else
                    neighbors == 3;

                const color = if (should_live) fb.alive else fb.black;
                self.next.point(x, y, color);
            }
        }

        const old = self.framebuffer;
        self.framebuffer = self.next;
        self.next = old;
        self.generation += 1;
    }

    fn countNeighbors(self: *const Game, x: i32, y: i32) u8 {
        var total: u8 = 0;

        var dy: i32 = -1;
        while (dy <= 1) : (dy += 1) {
            var dx: i32 = -1;
            while (dx <= 1) : (dx += 1) {
                if (dx == 0 and dy == 0) continue;

                const wrapped_x = wrap(x + dx, fb.width);
                const wrapped_y = wrap(y + dy, fb.height);
                if (aliveAt(&self.framebuffer, wrapped_x, wrapped_y)) {
                    total += 1;
                }
            }
        }

        return total;
    }
};

fn aliveAt(framebuffer: *const fb.Framebuffer, x: i32, y: i32) bool {
    const color = framebuffer.getColor(x, y);
    return color.r > 100 and color.g > 100;
}

fn wrap(value: i32, comptime limit: i32) i32 {
    if (value < 0) return limit - 1;
    if (value >= limit) return 0;
    return value;
}

fn set(game: *Game, x: i32, y: i32) void {
    game.framebuffer.point(x, y, fb.alive);
}

fn stamp(game: *Game, start_x: i32, start_y: i32, points: []const [2]i32) void {
    for (points) |point| {
        set(game, start_x + point[0], start_y + point[1]);
    }
}

fn addBlock(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 0, 0 }, .{ 1, 0 }, .{ 0, 1 }, .{ 1, 1 } });
}

fn addBeehive(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 2, 0 }, .{ 0, 1 }, .{ 3, 1 }, .{ 1, 2 }, .{ 2, 2 } });
}

fn addLoaf(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 2, 0 }, .{ 0, 1 }, .{ 3, 1 }, .{ 1, 2 }, .{ 3, 2 }, .{ 2, 3 } });
}

fn addBoat(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 0, 0 }, .{ 1, 0 }, .{ 0, 1 }, .{ 2, 1 }, .{ 1, 2 } });
}

fn addTub(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 0, 1 }, .{ 2, 1 }, .{ 1, 2 } });
}

fn addBlinker(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 0, 1 }, .{ 1, 1 }, .{ 2, 1 } });
}

fn addToad(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 2, 0 }, .{ 3, 0 }, .{ 0, 1 }, .{ 1, 1 }, .{ 2, 1 } });
}

fn addBeacon(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 0, 0 }, .{ 1, 0 }, .{ 0, 1 }, .{ 3, 2 }, .{ 2, 3 }, .{ 3, 3 } });
}

fn addGlider(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 2, 1 }, .{ 0, 2 }, .{ 1, 2 }, .{ 2, 2 } });
}

fn addLightweightSpaceship(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 4, 0 }, .{ 0, 1 }, .{ 0, 2 }, .{ 4, 2 }, .{ 0, 3 }, .{ 1, 3 }, .{ 2, 3 }, .{ 3, 3 } });
}

fn addMiddleweightSpaceship(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 2, 0 }, .{ 3, 0 }, .{ 4, 0 }, .{ 5, 0 }, .{ 1, 1 }, .{ 5, 1 }, .{ 5, 2 }, .{ 1, 3 }, .{ 4, 3 }, .{ 0, 4 }, .{ 2, 4 } });
}

fn addPulsar(game: *Game, x: i32, y: i32) void {
    const points = [_][2]i32{
        .{ 2, 0 }, .{ 3, 0 }, .{ 4, 0 }, .{ 8, 0 }, .{ 9, 0 }, .{ 10, 0 },
        .{ 0, 2 }, .{ 5, 2 }, .{ 7, 2 }, .{ 12, 2 }, .{ 0, 3 }, .{ 5, 3 }, .{ 7, 3 }, .{ 12, 3 },
        .{ 0, 4 }, .{ 5, 4 }, .{ 7, 4 }, .{ 12, 4 }, .{ 2, 5 }, .{ 3, 5 }, .{ 4, 5 }, .{ 8, 5 },
        .{ 9, 5 }, .{ 10, 5 }, .{ 2, 7 }, .{ 3, 7 }, .{ 4, 7 }, .{ 8, 7 }, .{ 9, 7 }, .{ 10, 7 },
        .{ 0, 8 }, .{ 5, 8 }, .{ 7, 8 }, .{ 12, 8 }, .{ 0, 9 }, .{ 5, 9 }, .{ 7, 9 }, .{ 12, 9 },
        .{ 0, 10 }, .{ 5, 10 }, .{ 7, 10 }, .{ 12, 10 }, .{ 2, 12 }, .{ 3, 12 }, .{ 4, 12 },
        .{ 8, 12 }, .{ 9, 12 }, .{ 10, 12 },
    };
    stamp(game, x, y, &points);
}

fn addPentaDecathlon(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{
        .{ 1, 0 }, .{ 1, 1 }, .{ 0, 2 }, .{ 2, 2 }, .{ 1, 3 },
        .{ 1, 4 }, .{ 1, 5 }, .{ 1, 6 }, .{ 0, 7 }, .{ 2, 7 },
        .{ 1, 8 }, .{ 1, 9 },
    });
}

fn addRPentomino(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 2, 0 }, .{ 0, 1 }, .{ 1, 1 }, .{ 1, 2 } });
}

fn addAcorn(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{ .{ 1, 0 }, .{ 3, 1 }, .{ 0, 2 }, .{ 1, 2 }, .{ 4, 2 }, .{ 5, 2 }, .{ 6, 2 } });
}

fn addGosperGliderGun(game: *Game, x: i32, y: i32) void {
    stamp(game, x, y, &.{
        .{ 24, 0 }, .{ 22, 1 }, .{ 24, 1 }, .{ 12, 2 }, .{ 13, 2 }, .{ 20, 2 },
        .{ 21, 2 }, .{ 34, 2 }, .{ 35, 2 }, .{ 11, 3 }, .{ 15, 3 }, .{ 20, 3 },
        .{ 21, 3 }, .{ 34, 3 }, .{ 35, 3 }, .{ 0, 4 }, .{ 1, 4 }, .{ 10, 4 },
        .{ 16, 4 }, .{ 20, 4 }, .{ 21, 4 }, .{ 0, 5 }, .{ 1, 5 }, .{ 10, 5 },
        .{ 14, 5 }, .{ 16, 5 }, .{ 17, 5 }, .{ 22, 5 }, .{ 24, 5 }, .{ 10, 6 },
        .{ 16, 6 }, .{ 24, 6 }, .{ 11, 7 }, .{ 15, 7 }, .{ 12, 8 }, .{ 13, 8 },
    });
}

fn addGualitoSignal(game: *Game, x: i32, y: i32) void {
    addGlider(game, x, y);
    addBlinker(game, x + 7, y + 1);
    addBoat(game, x + 12, y + 4);
    addBeehive(game, x + 4, y + 8);
}
