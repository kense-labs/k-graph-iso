import std;
import graph_iso from "..";

fn main() {
    // A: 0->1->2, B: 2->0->1 (isomorphic via p=[2,0,1])
    var a: bool[16] = [false; 16];
    var b: bool[16] = [false; 16];
    a[0 * 4 + 1] = true; a[1 * 4 + 2] = true;
    b[2 * 4 + 0] = true; b[0 * 4 + 1] = true;
    let r1 = graph_iso::isomorphic(a[..], 3, b[..], 3);
    assert(r1.ok && r1.is_iso);

    // C: 0->1, 0->2 (star out-degree 2, not isomorphic to path)
    var c: bool[16] = [false; 16];
    c[0 * 4 + 1] = true; c[0 * 4 + 2] = true;
    let r2 = graph_iso::isomorphic(a[..], 3, c[..], 3);
    assert(r2.ok && !r2.is_iso);

    let bad = graph_iso::isomorphic(a[..], 0, b[..], 3);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_iso::iso_diagnostic(bad.rc) == "unsupported graph size for exact isomorphism (1..3)");
    print("E2E OK");
}
