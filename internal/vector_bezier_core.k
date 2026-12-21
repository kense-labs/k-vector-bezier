namespace vector_bezier_core;

import std;

inline fn quad_bezier(p0: i64, p1: i64, p2: i64, t: i64) -> i64 {
    let u = 1000 - t;
    return (u * u * p0 + 2 * u * t * p1 + t * t * p2) / 1000000;
}
