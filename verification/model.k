import std;
import math;
import science_quasi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for d in 0..6 {
        for n in -1..4 {
            let res = science_quasi::next_point(n, d);
            let exp = d >= 1 && d <= 4 && n >= 0;
            var post = !exp && res.rc == 1;
            if exp {
                post = res.rc == 0 && res.dims == d;
                for k in 0..d {
                    if res.coords[k] < 0.0 || res.coords[k] >= 1.0 { post = false; }
                }
                if n == 1 { post = post && abs(res.coords[0] - 0.5) < 1.0e-12; }
                if n == 2 { post = post && abs(res.coords[0] - 0.25) < 1.0e-12; }
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
