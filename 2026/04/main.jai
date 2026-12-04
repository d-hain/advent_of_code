main :: () {
    input := read_entire_file("./example.txt");
    _, input, _ = split_from_right(input, "\n");

    for barcode: split(input, "\n") {
        dbg(barcode, check_barcode(barcode, ["r", "g", "b"]));

        // Took 37min of nothingness in my brain
        // I cannot figure out a solution
    }

    // print("Result: %\n", square_count);
}

check_barcode :: (barcode: string, instructions: []u8) -> bool {
    idx := 0;
    for barcode {
        defer {
            if idx == instructions.count - 1 then idx = 0;
            else idx += 1;
        }

        if it == "?" continue;
        if it == instructions[idx] continue;

        return false;
    }
    return true;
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
