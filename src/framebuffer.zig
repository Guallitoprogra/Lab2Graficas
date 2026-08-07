pub const width = 160;
pub const height = 120;

pub const Color = packed struct(u32) {
    b: u8,
    g: u8,
    r: u8,
    a: u8,
};

pub const black = Color{ .r = 18, .g = 12, .b = 32, .a = 255 };
pub const alive = Color{ .r = 255, .g = 230, .b = 91, .a = 255 };

pub const Framebuffer = struct {
    pixels: [width * height]Color,

    pub fn init(background: Color) Framebuffer {
        var fb: Framebuffer = undefined;
        fb.clear(background);
        return fb;
    }

    pub fn clear(self: *Framebuffer, color: Color) void {
        for (&self.pixels) |*pixel| {
            pixel.* = color;
        }
    }

    pub fn point(self: *Framebuffer, x: i32, y: i32, color: Color) void {
        if (x < 0 or y < 0) return;
        if (x >= width or y >= height) return;
        self.pixels[index(@intCast(x), @intCast(y))] = color;
    }

    pub fn getColor(self: *const Framebuffer, x: i32, y: i32) Color {
        if (x < 0 or y < 0) return black;
        if (x >= width or y >= height) return black;
        return self.pixels[index(@intCast(x), @intCast(y))];
    }
};

pub fn index(x: usize, y: usize) usize {
    return y * width + x;
}
