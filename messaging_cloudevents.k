namespace messaging_cloudevents;
import std;
import .internal.messaging_cloudevents_core;

struct CloudEvent {
    ok:         bool = false,
    rc:         i64  = 0,
    attr_count: i64  = 0,
    has_data:   bool = false,
}

inline fn cloudevents_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "malformed_cloudevent_attribute"; }
    if rc == 2 { return "unsupported_specversion"; }
    if rc == 3 { return "missing_required_context_attribute"; }
    return "unknown_cloudevents_error";
}

// Lines: "key=val\n"
inline fn parse_event(doc: const u8[:]) -> CloudEvent {
    var ver_ok = false;
    var has_ver = false;
    var has_id = false;
    var has_src = false;
    var has_type = false;
    var has_data = false;
    var acnt: i64 = 0;

    var start: i64 = 0;
    for i in 0..doc.len + 1 {
        if i == doc.len || doc[i] == 10 {
            if i > start {
                let line = doc[start..i];
                var eq: i64 = -1;
                for j in line.len { if line[j] == 61 { eq = j; break; } }
                if eq <= 0 || eq + 1 >= line.len {
                    return CloudEvent { ok: false, rc: 1, .. };
                }
                let k = line[..eq];
                let v = line[eq + 1..];
                if !messaging_cloudevents_core::valid_ce_key(k) {
                    return CloudEvent { ok: false, rc: 1, .. };
                }
                if k == "specversion" { has_ver = true; ver_ok = v == "1.0"; }
                else if k == "id" { has_id = true; }
                else if k == "source" { has_src = true; }
                else if k == "type" { has_type = true; }
                else if k == "data" { has_data = true; }
                acnt += 1;
            }
            start = i + 1;
        }
    }
    if !has_ver || !ver_ok {
        return CloudEvent { ok: false, rc: 2, .. };
    }
    if !has_id || !has_src || !has_type {
        return CloudEvent { ok: false, rc: 3, .. };
    }
    return CloudEvent { ok: true, rc: 0, attr_count: acnt, has_data: has_data };
}
