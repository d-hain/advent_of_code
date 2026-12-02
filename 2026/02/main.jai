
main :: () {
    path := read_entire_file("./path.txt");
    _, path, _ = split_from_left(path, "\n");
    instructions := read_entire_file("./input.txt");
    _, instructions, _ = split_from_left(instructions, "\n");

    // part1(path, instructions);
    part2(path, instructions);
}

// Key: instruction
Instruction_Table :: Table(string, struct {amount_left: u64; possible_distance: s64; idx: s64;});

// Took 1h 28min
part2 :: (path: string, instructions_input: string) {
    // Convert to string array
    instructions: [..]string;
    for instructions_input {
        array_add(*instructions, copy_string(cast(string){1, *it}));
    }

    travelled_distance := 0;
    prev_idx := 0;
    while instructions.count > 0 {
        table: Instruction_Table;

        // Calculate possible distance per possible instruction
        for instruction: instructions {
            entry, _ := find_or_add(*table, copy_string(instruction));
            idx := find_index_from_left(path, instruction, start_index = prev_idx + 1);
            entry.idx = idx;
            distance := ifx idx % 6 == 0 then 6 else idx % 6;
            // dbg(instruction, distance, newline=true);

            entry.amount_left += 1;
            if distance > entry.possible_distance then entry.possible_distance = distance;
        }
        // dbg_table(table);

        highest_instruction, highest_distance, chosen_idx := find_highest_possible_distance(table);
        // dbg(prev_idx, "chosen:", highest_instruction, highest_distance, newline=true);
        // dbg(newline=true);
        found, remove_idx := array_find(instructions, highest_instruction);
        if !found then log("AAAAAAAAAAAAAA!!!");
        array_unordered_remove_by_index(*instructions, remove_idx);

        prev_idx = chosen_idx;
        travelled_distance = chosen_idx;
    }

    print("Travelled Distance: %\n", travelled_distance);
}

find_highest_possible_distance :: (table: Instruction_Table) -> instruction: string, highest_possible_distance: s64, chosen_idx: s64 {
    best_instruction: string;
    best_possible_distance := 0;
    chosen_idx := 0;

    for entry, instruction: table {
        if entry.possible_distance > best_possible_distance {
            best_possible_distance = entry.possible_distance;
            best_instruction = instruction;
            chosen_idx = entry.idx;
        }
    }

    return best_instruction, best_possible_distance, chosen_idx;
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
    for entry, instruction: table {
        print("%: {amount_left: %, possible_distance: %, idx: %}\n", instruction, entry.amount_left, entry.possible_distance, entry.idx);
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
