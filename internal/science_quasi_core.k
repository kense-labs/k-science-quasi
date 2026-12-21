namespace science_quasi_core;

import std;

inline fn radical_inverse(index: i64, base: i64) -> f64 {
    var n = index;
    var f = 1.0;
    var r = 0.0;
    while n > 0 {
        f = f / (base * 1.0);
        r += f * ((n % base) * 1.0);
        n = n / base;
    }
    return r;
}
