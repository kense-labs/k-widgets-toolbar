namespace widgets_toolbar;

import std;
import .internal.widgets_toolbar_core;

struct ToolbarLayout {
    ok:         bool = false,
    rc:         i64  = 0,
    visible:    i64  = 0,
    overflowed: i64  = 0,
}

inline fn toolbar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_toolbar_metrics"; }
    return "unknown_error";
}

inline fn group_actions(action_count: i64, item_w: i64, overflow_btn_w: i64, avail_w: i64) -> ToolbarLayout {
    if action_count < 0 || item_w <= 0 || overflow_btn_w < 0 || avail_w <= 0 {
        return ToolbarLayout { ok: false, rc: 1, .. };
    }
    let total_need = action_count * item_w;
    if total_need <= avail_w {
        return ToolbarLayout { ok: true, rc: 0, visible: action_count, overflowed: 0 };
    }
    let usable = widgets_toolbar_core::clamp_zero(avail_w - overflow_btn_w);
    let vis = usable / item_w;
    let clamped_vis = if vis < action_count { vis } else { action_count };
    return ToolbarLayout { ok: true, rc: 0, visible: clamped_vis, overflowed: action_count - clamped_vis };
}
