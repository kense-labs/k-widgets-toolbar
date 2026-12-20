import std;
import widgets_toolbar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt_i in 0..4 {
        for iw_i in 0..2 {
            for aw_i in 0..4 {
                let cnt = if cnt_i == 0 { 0 } else if cnt_i == 1 { 2 } else if cnt_i == 2 { 5 } else { 8 };
                let iw = if iw_i == 0 { 0 } else { 20 };
                let aw = if aw_i == 0 { 0 } else if aw_i == 1 { 30 } else if aw_i == 2 { 80 } else { 200 };
                let exp = iw > 0 && aw > 0;
                let r = widgets_toolbar::group_actions(cnt, iw, 20, aw);
                let post = if exp {
                    let ev = if cnt * iw <= aw { cnt } else { (if aw > 20 { aw - 20 } else { 0 }) / iw };
                    r.rc == 0 && r.visible == ev && r.overflowed == cnt - ev && r.visible + r.overflowed == cnt
                } else {
                    r.rc == 1 && r.visible == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
