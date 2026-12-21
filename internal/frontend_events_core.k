namespace frontend_events_core;

inline fn valid_event_kind(kind: i64) -> bool { return ((kind - 1) as! u64) < 8; }
