import std;
import column_group from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let vs: i64[2] = [3, 5];
    var idx: i64 = 0;
    for k0 in 0..2 {
        for bad_k in 0..2 {
            for vm in 0..4 {
                let ks: i64[2] = [if bad_k == 1 { 8 } else { k0 }, 1];
                let exp = bad_k == 0;
                var wg:   i64 = 0;
                var wmax: i64 = 0;
                if exp {
                    var s0: i64 = 0; var u0 = false;
                    var s1: i64 = 0; var u1 = false;
                    if (vm & 1) != 0 {
                        if k0 == 0 { s0 += 3; u0 = true; } else { s1 += 3; u1 = true; }
                    }
                    if (vm & 2) != 0 { s1 += 5; u1 = true; }
                    if u0 { wg += 1; wmax = s0; }
                    if u1 { wg += 1; if !u0 || s1 > wmax { wmax = s1; } }
                }
                let r = column_group::aggregate(ks[..], vs[..], vm, 2);
                let post = if exp { r.rc == 0 && r.groups == wg && r.max_group_sum == wmax } else { r.rc > 0 && r.groups == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
