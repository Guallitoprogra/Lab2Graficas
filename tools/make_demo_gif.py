from PIL import Image

WIDTH = 160
HEIGHT = 120
SCALE = 5
FRAMES = 90

DEAD = (18, 12, 32)
ALIVE = (255, 230, 91)


def empty_board():
    return [[False for _ in range(WIDTH)] for _ in range(HEIGHT)]


def stamp(board, x, y, points):
    for px, py in points:
        board[(y + py) % HEIGHT][(x + px) % WIDTH] = True


def seed(board):
    block = [(0, 0), (1, 0), (0, 1), (1, 1)]
    beehive = [(1, 0), (2, 0), (0, 1), (3, 1), (1, 2), (2, 2)]
    loaf = [(1, 0), (2, 0), (0, 1), (3, 1), (1, 2), (3, 2), (2, 3)]
    boat = [(0, 0), (1, 0), (0, 1), (2, 1), (1, 2)]
    tub = [(1, 0), (0, 1), (2, 1), (1, 2)]
    blinker = [(0, 1), (1, 1), (2, 1)]
    toad = [(1, 0), (2, 0), (3, 0), (0, 1), (1, 1), (2, 1)]
    beacon = [(0, 0), (1, 0), (0, 1), (3, 2), (2, 3), (3, 3)]
    glider = [(1, 0), (2, 1), (0, 2), (1, 2), (2, 2)]
    lwss = [(1, 0), (4, 0), (0, 1), (0, 2), (4, 2), (0, 3), (1, 3), (2, 3), (3, 3)]
    acorn = [(1, 0), (3, 1), (0, 2), (1, 2), (4, 2), (5, 2), (6, 2)]
    r_pentomino = [(1, 0), (2, 0), (0, 1), (1, 1), (1, 2)]

    pulsar = [
        (2, 0), (3, 0), (4, 0), (8, 0), (9, 0), (10, 0),
        (0, 2), (5, 2), (7, 2), (12, 2), (0, 3), (5, 3), (7, 3), (12, 3),
        (0, 4), (5, 4), (7, 4), (12, 4), (2, 5), (3, 5), (4, 5), (8, 5), (9, 5), (10, 5),
        (2, 7), (3, 7), (4, 7), (8, 7), (9, 7), (10, 7), (0, 8), (5, 8), (7, 8), (12, 8),
        (0, 9), (5, 9), (7, 9), (12, 9), (0, 10), (5, 10), (7, 10), (12, 10),
        (2, 12), (3, 12), (4, 12), (8, 12), (9, 12), (10, 12),
    ]

    penta = [(1, 0), (1, 1), (0, 2), (2, 2), (1, 3), (1, 4), (1, 5), (1, 6), (0, 7), (2, 7), (1, 8), (1, 9)]
    gosper = [
        (24, 0), (22, 1), (24, 1), (12, 2), (13, 2), (20, 2), (21, 2), (34, 2), (35, 2),
        (11, 3), (15, 3), (20, 3), (21, 3), (34, 3), (35, 3), (0, 4), (1, 4), (10, 4),
        (16, 4), (20, 4), (21, 4), (0, 5), (1, 5), (10, 5), (14, 5), (16, 5), (17, 5),
        (22, 5), (24, 5), (10, 6), (16, 6), (24, 6), (11, 7), (15, 7), (12, 8), (13, 8),
    ]

    for x, y, shape in [
        (8, 8, block), (28, 10, beehive), (50, 8, loaf), (72, 12, boat), (94, 9, tub),
        (15, 35, blinker), (35, 32, toad), (60, 35, beacon), (88, 25, pulsar), (132, 20, penta),
        (12, 74, glider), (38, 84, glider), (120, 80, glider), (70, 76, lwss),
        (5, 96, gosper), (52, 58, acorn), (104, 52, acorn), (78, 56, r_pentomino), (145, 38, r_pentomino),
        (18, 58, glider), (25, 59, blinker), (30, 62, boat), (22, 66, beehive),
        (128, 58, glider), (135, 59, blinker), (140, 62, boat), (132, 66, beehive),
    ]:
        stamp(board, x, y, shape)


def step(board):
    result = empty_board()
    for y in range(HEIGHT):
        for x in range(WIDTH):
            neighbors = 0
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    if dx == 0 and dy == 0:
                        continue
                    if board[(y + dy) % HEIGHT][(x + dx) % WIDTH]:
                        neighbors += 1

            if board[y][x]:
                result[y][x] = neighbors in (2, 3)
            else:
                result[y][x] = neighbors == 3
    return result


def render(board):
    image = Image.new("RGB", (WIDTH, HEIGHT), DEAD)
    pixels = image.load()
    for y in range(HEIGHT):
        for x in range(WIDTH):
            if board[y][x]:
                pixels[x, y] = ALIVE
    return image.resize((WIDTH * SCALE, HEIGHT * SCALE), Image.Resampling.NEAREST)


def main():
    board = empty_board()
    seed(board)
    frames = []
    for _ in range(FRAMES):
        frames.append(render(board))
        board = step(board)

    frames[0].save(
        "demo.gif",
        save_all=True,
        append_images=frames[1:],
        duration=80,
        loop=0,
        optimize=False,
    )


if __name__ == "__main__":
    main()
