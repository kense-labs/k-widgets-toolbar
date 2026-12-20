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
    assert(widgets_toolbar::toolbar_diagnostic(0) == "ok");
    assert(widgets_toolbar::toolbar_diagnostic(1) == "invalid_toolbar_metrics");
    assert(widgets_toolbar::toolbar_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
