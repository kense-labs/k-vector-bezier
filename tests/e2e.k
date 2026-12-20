import std;
import vector_bezier from "..";

fn main() {
    var b = vector_bezier::QuadBezier { x0: 0, y0: 0, x1: 50, y1: 100, x2: 100, y2: 0, t_milli: 500 };
    let r = vector_bezier::sample_curve(b);
    assert(r.ok && r.x == 50 && r.y == 50);

    var bad = vector_bezier::QuadBezier { x0: 0, y0: 0, x1: 50, y1: 100, x2: 100, y2: 0, t_milli: 1100 };
    let e = vector_bezier::sample_curve(bad);
    assert(!e.ok && e.rc == 1);
    assert(vector_bezier::bezier_diagnostic(e.rc) == "parameter_t_out_of_range");

    var end_p = vector_bezier::QuadBezier { x0: 0, y0: 0, x1: 50, y1: 100, x2: 100, y2: 0, t_milli: 1000 };
    let r2 = vector_bezier::sample_curve(end_p);
    assert(r2.ok && r2.x == 100 && r2.y == 0);
    assert(vector_bezier::bezier_diagnostic(0) == "ok");
    assert(vector_bezier::bezier_diagnostic(1) == "parameter_t_out_of_range");
    assert(vector_bezier::bezier_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
