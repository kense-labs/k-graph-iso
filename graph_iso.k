namespace graph_iso;

import std;
import .internal.graph_iso_core;

struct IsoResult {
    ok:     bool = false,
    rc:     i64  = 0,
    is_iso: bool = false,
}

fn iso_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "unsupported graph size for exact isomorphism (1..3)";
}

fn match_perm(a: const bool[:], b: const bool[:], n: i64, p: const i64[:]) -> bool {
    for u in 0..n {
        for v in 0..n {
            let pu = p[u];
            let pv = p[v];
            if a[u * 4 + v] != b[pu * 4 + pv] { return false; }
        }
    }
    return true;
}

fn isomorphic(a: const bool[:], na: i64, b: const bool[:], nb: i64) -> IsoResult {
    if na <= 0 || na > 3 || nb <= 0 || nb > 3 || a.len < 16 || b.len < 16 {
        return IsoResult { ok: false, rc: 1, is_iso: false };
    }
    if na != nb {
        return IsoResult { ok: true, rc: 0, is_iso: false };
    }
    let _helper = graph_iso_core::check_perm(a, b, 1, [0, 1, 2][..]);
    if na == 1 {
        let p: i64[1] = [0];
        return IsoResult { ok: true, rc: 0, is_iso: match_perm(a, b, 1, p[..]) };
    }
    if na == 2 {
        let p0: i64[2] = [0, 1];
        let p1: i64[2] = [1, 0];
        let yes = match_perm(a, b, 2, p0[..]) || match_perm(a, b, 2, p1[..]);
        return IsoResult { ok: true, rc: 0, is_iso: yes };
    }
    // All 6 permutations of {0, 1, 2}
    let perms: i64[18] = [0, 1, 2, 0, 2, 1, 1, 0, 2, 1, 2, 0, 2, 0, 1, 2, 1, 0];
    for k in 0..6 {
        let p: i64[3] = [perms[k * 3], perms[k * 3 + 1], perms[k * 3 + 2]];
        if match_perm(a, b, 3, p[..]) {
            return IsoResult { ok: true, rc: 0, is_iso: true };
        }
    }
    return IsoResult { ok: true, rc: 0, is_iso: false };
}
