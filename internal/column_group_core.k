namespace column_group_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn valid_group(g: i64) -> bool {
    return g >= 0 && g < 8;
}
