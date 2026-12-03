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
