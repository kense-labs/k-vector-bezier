import std;
import vector_bezier from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts: i64[8] = [-100, 0, 250, 500, 750, 1000, 1100, 1500];
    for ti in 0..8 {
        for y1_i in 0..2 {
            let t = ts[ti];
            let y1: i64 = if y1_i == 0 { 0 } else { 100 };
            var b = vector_bezier::QuadBezier { x0: 0, y0: 0, x1: 50, y1: y1, x2: 100, y2: 0, t_milli: t };
            let res = vector_bezier::sample_curve(b);
            let exp = t >= 0 && t <= 1000;
            let post = if exp {
                res.rc == 0 && res.x >= 0 && res.x <= 100 && res.y >= 0 && res.y <= y1
            } else {
                res.rc > 0 && res.x == 0 && res.y == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
