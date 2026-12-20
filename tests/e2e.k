import std;
import column_group from "..";

fn main() {
    let ks: i64[3] = [1, 1, 2];
    let vs: i64[3] = [10, 20, 50];
    // row 2 is NULL
    let r = column_group::aggregate(ks[..], vs[..], 3, 3);
    assert(r.ok && r.groups == 1 && r.max_group_sum == 30);

    let bad_k: i64[1] = [9];
    let bad = column_group::aggregate(bad_k[..], vs[..], 1, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(column_group::group_diagnostic(bad.rc) == "group key outside 0..7 or invalid length");
    // edge coverage
    let inv = column_group::aggregate(ks[..], vs[..], 3, -1);
    assert(!inv.ok && inv.rc == 1);
    print("E2E OK");
}
