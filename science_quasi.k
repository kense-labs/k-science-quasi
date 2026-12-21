namespace science_quasi;

import std;
import .internal.science_quasi_core;

struct QuasiPoint {
    ok:     bool   = false,
    rc:     i64    = 0,
    dims:   i64    = 0,
    coords: f64[4] = [0.0; 4],
}

inline fn quasi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid dimension (1..4) or negative index";
}

inline fn next_point(index: i64, dims: i64) -> QuasiPoint {
    if dims < 1 || dims > 4 || index < 0 {
        return QuasiPoint { ok: false, rc: 1, .. };
    }
    let bases = [2, 3, 5, 7];
    var out = QuasiPoint { ok: true, rc: 0, dims: dims, .. };
    for d in 0..dims {
        out.coords[d] = science_quasi_core::radical_inverse(index, bases[d]);
    }
    return out;
}
