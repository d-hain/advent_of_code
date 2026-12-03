main :: () {
    input := read_entire_file("./input.txt");
    _, left, _ := split_from_left(input, "\n");
    width := left.count;
    height := split(input, "\n").count - 1;

    // Load string into grid
    grid: [..][..]string; // y, x
    for y: 0..height-1 {
        line := array_add(*grid);

        for x: 0..width-1 {
            char := input[y*(height+1)+x];
            if char == "\n" continue;

            array_add(line, copy_string(cast(string){1, *char}));
        }
    }

    part1(grid, width, height);
    part2(grid, width, height);
}

// Took 52min
part2 :: (grid: [..][..]string, width: int, height: int) {
    square_count := 0;

    for y: 0..height-1 {
        for x: 0..width-1 {
            if grid[y][x] == "." continue;

            max_down := height - 1 - y;
            max_right := width - 1 - x;

            for offset: 1..max_down {
                from := ifx offset > max_right then offset - max_right else 0;
                to := ifx offset - 1 < x then offset - 1 else x;

                for offset_down: from..to {
                    offset_right := offset - offset_down;
                    assert(offset_right + offset_down == offset);

                    if grid[y+offset_down][x+offset_right] == "#"
                    && grid[y+offset_right][x-offset_down] == "#"
                    && grid[y+offset_right+offset_down][x-offset_down+offset_right] == "#" {
                        square_count += 1;
                    }
                }
            }
        }
    }

    print("Squares: %\n", square_count);
}

// Took 31min
part1 :: (grid: [..][..]string, width: int, height: int) {
    square_count := 0;

    for y: 0..height-1 {
        for x: 0..width-1 {
            if grid[y][x] == "." continue;

            offset := 1;
            while x+offset < height && y+offset < width {
                defer offset += 1;

                if grid[y][x+offset] == "#"
                && grid[y+offset][x] == "#"
                && grid[y+offset][x+offset] == "#" {
                    square_count += 1;
                }
            }
        }
    }

    print("Squares: %\n", square_count);
}

// Debug print like the Rust dbg! macro
dbg :: (what: .. Any, newline := true) {
    Basic :: #import "Basic";

    sb: Basic.String_Builder;
    for 1..what.count {
        Basic.append(*sb, "% ");
    }
    format_string := Basic.builder_to_string(*sb);

    if newline then Basic.print(Basic.tprint("%\n", format_string), ..what);
    else Basic.print(format_string, ..what);
}

#import "Basic";
#import "File";
#import "String";
