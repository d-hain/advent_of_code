Id_Count :: struct {
    id: int;
    count: u64;
}
compare_id :: (a: Id_Count, b: Id_Count) -> bool {
    return a.id == b.id;
}

main :: () {
    input := read_entire_file("./input.txt");

    print("Part 1: ");
    part(input);

    print("Part 2: ");
    part(input, least_common = true);
}

// Part 1 took 56 min 💀
// Part 2 took 2 min
part :: (input: string, least_common := false) {
    id_counts: [..]Id_Count;
    for * line: split(input, "\n") {
        id, ok := parse_int(line);
        if !ok continue;

        found, idx := array_find(id_counts, {id=id}, compare_id);
        if !found then array_add(*id_counts, {id, 1});
        else id_counts[idx].count += 1;
    }

    sorter :: (a: Id_Count, b: Id_Count) -> int {
        if a.count < b.count return  1;
        if a.count > b.count return -1;
        return 0;
    }
    id_counts_sorted := quick_sort(id_counts, sorter);

    most_common_ids: [3]Id_Count;
    if !least_common {
        most_common_ids = [
            id_counts_sorted[0],
            id_counts_sorted[1],
            id_counts_sorted[2],
        ];
    } else {
        most_common_ids = [
            id_counts_sorted[id_counts_sorted.count-1],
            id_counts_sorted[id_counts_sorted.count-2],
            id_counts_sorted[id_counts_sorted.count-3],
        ];
    }

    result := 1;
    for most_common_ids  result *= it.id;
    print("Result: %\n", result);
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
#import "Sort";
