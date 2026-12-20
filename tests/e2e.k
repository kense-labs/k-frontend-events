import std;
import frontend_events from "..";

fn main() {
    var el = frontend_events::EventTarget { mounted: true, listeners: 0, max_listeners: 2, next_id: 1 };
    let r = frontend_events::listen(el, 1);
    assert(r.ok && r.handle == 1 && el.listeners == 1);

    frontend_events::unmount(el);
    assert(el.listeners == 0);
    let e = frontend_events::listen(el, 1);
    assert(!e.ok && e.rc == 1 && el.listeners == 0);
    assert(frontend_events::events_diagnostic(e.rc) == "element_not_mounted");
    assert(frontend_events::events_diagnostic(0) == "ok");
    assert(frontend_events::events_diagnostic(1) == "element_not_mounted");
    assert(frontend_events::events_diagnostic(2) == "invalid_event_kind");
    assert(frontend_events::events_diagnostic(3) == "listener_capacity_exceeded");
    assert(frontend_events::events_diagnostic(99) == "unknown_error");
    var cov_el = frontend_events::EventTarget { mounted: true, listeners: 0, max_listeners: 1, next_id: 1 };
    let cov_badk = frontend_events::listen(cov_el, 99);
    assert(!cov_badk.ok && cov_badk.rc == 2);
    let cov_ok1 = frontend_events::listen(cov_el, 2);
    assert(cov_ok1.ok);
    let cov_full = frontend_events::listen(cov_el, 3);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
