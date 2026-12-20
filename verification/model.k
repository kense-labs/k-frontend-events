import std;
import frontend_events from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mt in 0..2 {
        for cur in 0..3 {
            for k_i in 0..4 {
                let kind = if k_i == 0 { 0 } else if k_i == 1 { 1 } else if k_i == 2 { 8 } else { 9 };
                var el = frontend_events::EventTarget { mounted: mt == 1, listeners: cur, max_listeners: 2, next_id: 1 };
                let exp = mt == 1 && kind >= 1 && kind <= 8 && cur < 2;
                let r = frontend_events::listen(el, kind);
                let post = if exp {
                    r.rc == 0 && r.handle == 1 && el.listeners == cur + 1
                } else {
                    r.rc > 0 && r.handle == 0 && el.listeners == cur
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
