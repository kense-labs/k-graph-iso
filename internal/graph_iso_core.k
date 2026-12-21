namespace graph_iso_core;

import std;

inline fn check_perm(a: const bool[:], b: const bool[:], n: i64, p: const i64[:]) -> bool {
    for u in 0..n {
        for v in 0..n {
            let pu = p[u];
            let pv = p[v];
            if a[u * 4 + v] != b[pu * 4 + pv] { return false; }
        }
    }
    return true;
}
