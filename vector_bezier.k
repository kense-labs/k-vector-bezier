namespace vector_bezier;

import std;
import .internal.vector_bezier_core;

struct QuadBezier {
    x0:      i64 = 0,
    y0:      i64 = 0,
    x1:      i64 = 50,
    y1:      i64 = 100,
    x2:      i64 = 100,
    y2:      i64 = 0,
    t_milli: i64 = 500,
}

struct CurvePoint {
    ok: bool = false,
    rc: i64  = 0,
    x:  i64  = 0,
    y:  i64  = 0,
}

inline fn bezier_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "parameter_t_out_of_range"; }
    return "unknown_error";
}

inline fn sample_curve(req: QuadBezier&) -> CurvePoint {
    if req.t_milli < 0 || req.t_milli > 1000 {
        return CurvePoint { ok: false, rc: 1, .. };
    }
    return CurvePoint {
        ok: true,
        rc: 0,
        x:  vector_bezier_core::quad_bezier(req.x0, req.x1, req.x2, req.t_milli),
        y:  vector_bezier_core::quad_bezier(req.y0, req.y1, req.y2, req.t_milli),
    };
}
