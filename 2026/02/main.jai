
main :: () {
    path := read_entire_file("./path.txt");
    _, path, _ = split_from_left(path, "\n");
    instructions := read_entire_file("./input.txt");
    _, instructions, _ = split_from_left(instructions, "\n");

    part1(path, instructions);
    part2(path, instructions);
}

// Key: instruction -> idx
Instruction_Table :: Table(string, s64);

// Took 1h 28min
part2 :: (path: string, instructions_input: string) {
    // Convert to string array
    instructions: [..]string;
    for instructions_input {
        array_add(*instructions, copy_string(cast(string){1, *it}));
    }

    prev_idx := 0;
    while instructions.count > 0 {
        table: Instruction_Table;

        // Get the index for each remaining instruction
        for instruction: instructions {
            entry, _ := find_or_add(*table, copy_string(instruction));
            idx := find_index_from_left(path, instruction, start_index = prev_idx + 1);
            entry.* = idx;
        }

        highest_instruction, highest_idx := find_highest_idx(table);
        found, remove_idx := array_find(instructions, highest_instruction);
        if !found then log("AAAAAAAAAAAAAA!!!");
        array_unordered_remove_by_index(*instructions, remove_idx);

        prev_idx = highest_idx;
    }

    print("Travelled Distance: %\n", prev_idx);
}

find_highest_idx :: (table: Instruction_Table) -> instruction: string, highest_idx: s64 {
    best_instruction: string;
    highest_idx := 0;

    for idx, instruction: table {
        if idx > highest_idx {
            best_instruction = instruction;
            highest_idx = idx;
        }
    }

    return best_instruction, highest_idx;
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

dbg_table :: (table: Instruction_Table) {
    for idx, instruction: table {
        print("%: idx: %\n", instruction, idx);
    }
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
#import "Hash_Table";
