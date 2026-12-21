namespace frontend_events;

import std;
import .internal.frontend_events_core;

struct EventTarget {
    mounted:       bool = true,
    listeners:     i64  = 0,
    max_listeners: i64  = 4,
    next_id:       i64  = 1,
}

struct ListenResult {
    ok:     bool = false,
    rc:     i64  = 0,
    handle: i64  = 0,
    active: i64  = 0,
}

inline fn events_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "element_not_mounted"; }
    if rc == 2 { return "invalid_event_kind"; }
    if rc == 3 { return "listener_capacity_exceeded"; }
    return "unknown_error";
}

inline fn listen(el: EventTarget&, kind: i64) -> ListenResult {
    if !el.mounted {
        return ListenResult { ok: false, rc: 1, active: el.listeners, .. };
    }
    let ok_kind = frontend_events_core::valid_event_kind(kind);
    let has_cap = el.listeners < el.max_listeners;
    let ok = ok_kind && has_cap;
    let h = if ok { el.next_id } else { 0 };
    let step = if ok { 1 } else { 0 };
    el.next_id += step;
    el.listeners += step;
    let rc = if ok { 0 } else if !ok_kind { 2 } else { 3 };
    return ListenResult { ok: ok, rc: rc, handle: h, active: el.listeners };
}

inline fn unmount(el: EventTarget&) {
    el.mounted = false;
    el.listeners = 0;
}
