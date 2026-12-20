import std;
import graph_iso from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    // Compare A (0->1, 0->2: out-star) against 6 variants of B
    var a: bool[16] = [false; 16];
    a[0 * 4 + 1] = true; a[0 * 4 + 2] = true;
    for kind in 0..6 {
        for valid in 0..2 {
            var b: bool[16] = [false; 16];
            var w_iso = false;
            if kind == 0 { b[0 * 4 + 1] = true; b[0 * 4 + 2] = true; w_iso = true; } // same
            else if kind == 1 { b[2 * 4 + 0] = true; b[2 * 4 + 1] = true; w_iso = true; } // relabeled out-star
            else if kind == 2 { b[1 * 4 + 0] = true; b[2 * 4 + 0] = true; w_iso = false; } // in-star (reversing edges!)
            else if kind == 3 { b[0 * 4 + 1] = true; b[1 * 4 + 2] = true; w_iso = false; } // path
            else if kind == 4 { b[0 * 4 + 1] = true; w_iso = false; } // 1 edge
            else { b[1 * 4 + 0] = true; b[1 * 4 + 2] = true; w_iso = true; } // out-star from 1
            let na = if valid == 1 { 3 } else { 0 };
            let exp = valid == 1;
            let r = graph_iso::isomorphic(a[..], na, b[..], 3);
            let post = if exp { r.rc == 0 && r.is_iso == w_iso } else { r.rc > 0 && !r.is_iso };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
