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

fn events_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "element_not_mounted"; }
    if rc == 2 { return "invalid_event_kind"; }
    if rc == 3 { return "listener_capacity_exceeded"; }
    return "unknown_error";
}

fn listen(el: EventTarget&, kind: i64) -> ListenResult {
    if !el.mounted {
        return ListenResult { ok: false, rc: 1, active: el.listeners, .. };
    }
    if !frontend_events_core::valid_event_kind(kind) {
        return ListenResult { ok: false, rc: 2, active: el.listeners, .. };
    }
    if el.listeners >= el.max_listeners {
        return ListenResult { ok: false, rc: 3, active: el.listeners, .. };
    }
    let h = el.next_id;
    el.next_id += 1;
    el.listeners += 1;
    return ListenResult { ok: true, rc: 0, handle: h, active: el.listeners };
}

fn unmount(el: EventTarget&) {
    el.mounted = false;
    el.listeners = 0;
}
