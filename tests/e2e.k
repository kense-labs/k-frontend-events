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
    print("E2E OK");
}
