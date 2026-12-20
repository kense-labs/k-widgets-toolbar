import std;
import widgets_toolbar from "..";

fn main() {
    let r = widgets_toolbar::group_actions(6, 30, 24, 120);
    assert(r.ok && r.visible == 3 && r.overflowed == 3);

    let e = widgets_toolbar::group_actions(4, 0, 20, 100);
    assert(!e.ok && e.rc == 1);
    assert(widgets_toolbar::toolbar_diagnostic(e.rc) == "invalid_toolbar_metrics");

    let fit = widgets_toolbar::group_actions(4, 30, 24, 120);
    assert(fit.ok && fit.visible == 4 && fit.overflowed == 0);
    print("E2E OK");
}
