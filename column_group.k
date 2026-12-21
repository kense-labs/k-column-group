namespace column_group;

import std;
import .internal.column_group_core;

struct GroupReport {
    ok:            bool = false,
    rc:            i64  = 0,
    groups:        i64  = 0,
    max_group_sum: i64  = 0,
}

inline fn group_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "group key outside 0..7 or invalid length";
}

inline fn aggregate(keys: const i64[:], vals: const i64[:], valid_mask: i64, n: i64) -> GroupReport {
    if n < 0 || n > 16 || n > keys.len || n > vals.len {
        return GroupReport { ok: false, rc: 1, groups: 0, max_group_sum: 0 };
    }
    var used: bool[8] = [false; 8];
    var sums: i64[8]  = [0; 8];
    for i in 0..n {
        let g = keys[i];
        if !column_group_core::valid_group(g) {
            return GroupReport { ok: false, rc: 1, groups: 0, max_group_sum: 0 };
        }
        if (valid_mask & (1 << i)) != 0 {
            used[(g) & 7] = true;
            sums[(g) & 7] += column_group_core::_k_at_i64(vals[..], i);
        }
    }
    var grp_cnt: i64 = 0;
    var best:    i64 = 0;
    for g in 0..8 {
        if used[(g) & 7] {
            grp_cnt += 1;
            if grp_cnt == 1 || sums[(g) & 7] > best { best = sums[(g) & 7]; }
        }
    }
    return GroupReport { ok: true, rc: 0, groups: grp_cnt, max_group_sum: best };
}
