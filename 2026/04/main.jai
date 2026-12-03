main :: () {
    input := read_entire_file("./example.txt");

    for line: split(input, "\n") {
    }

    // print("Result: %\n", square_count);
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
