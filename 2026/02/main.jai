
main :: () {
    path := read_entire_file("./path.txt");
    _, path, _ = split_from_left(path, "\n");
    instructions := read_entire_file("./input.txt");
    _, instructions, _ = split_from_left(instructions, "\n");

    part1(path, instructions);
}

// Took 1h 20min
part1 :: (path: string, instructions: string) {
    distance := 0;
    prev_idx := 0;
    for char: instructions {
        instruction := cast(string){1, *char};

        idx := find_index_from_left(path, instruction, start_index = prev_idx + 1);
        defer prev_idx = idx;

        // dbg(cast(string){1, *path[idx]}, idx);
        if it_index == instructions.count - 1 then distance = idx;
    }

    print("Distance Travelled: %\n", distance);
}

// That's how I did it
generate_path_txt :: () {
    for 0..1000000 {
        print("roygbv");
    }
    print("\n");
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
