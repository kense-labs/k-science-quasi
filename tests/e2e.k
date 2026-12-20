import std;
import math;
import science_quasi from "..";

fn main() {
    let p1 = science_quasi::next_point(1, 2);
    assert(p1.ok && abs(p1.coords[0] - 0.5) < 1.0e-12 && abs(p1.coords[1] - (1.0 / 3.0)) < 1.0e-12);
    let p3 = science_quasi::next_point(3, 2);
    assert(p3.ok && abs(p3.coords[0] - 0.75) < 1.0e-12);

    let bad = science_quasi::next_point(-1, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(science_quasi::quasi_diagnostic(bad.rc) == "invalid dimension (1..4) or negative index");

    let p4 = science_quasi::next_point(2, 4);
    assert(p4.ok && p4.dims == 4 && abs(p4.coords[3] - (2.0 / 7.0)) < 1.0e-12);
    print("E2E OK");
}
