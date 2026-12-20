import std;
import messaging_cloudevents from "..";

fn main() {
    // 01: valid CloudEvents 1.0 with data attribute
    let ev = "specversion=1.0\nid=evt-1\nsource=/orders\ntype=order.paid\ndata={}";
    let r = messaging_cloudevents::parse_event(ev);
    assert(r.ok && r.attr_count == 5 && r.has_data);

    // 02: diagnostics for bad specversion, missing type, invalid uppercase attribute name
    let e1 = messaging_cloudevents::parse_event("specversion=0.3\nid=1\nsource=/s\ntype=t");
    assert(!e1.ok && e1.rc == 2 && messaging_cloudevents::cloudevents_diagnostic(e1.rc) == "unsupported_specversion");
    let e2 = messaging_cloudevents::parse_event("specversion=1.0\nid=1\nsource=/s");
    assert(!e2.ok && e2.rc == 3 && messaging_cloudevents::cloudevents_diagnostic(e2.rc) == "missing_required_context_attribute");
    let e3 = messaging_cloudevents::parse_event("SpecVersion=1.0\nid=1\nsource=/s\ntype=t");
    assert(!e3.ok && e3.rc == 1 && messaging_cloudevents::cloudevents_diagnostic(e3.rc) == "malformed_cloudevent_attribute");

    // 03: data-less valid event
    let r2 = messaging_cloudevents::parse_event("specversion=1.0\nid=2\nsource=/s\ntype=ping");
    assert(r2.ok && !r2.has_data && r2.attr_count == 4);
    // diagnostic coverage
    assert(messaging_cloudevents::cloudevents_diagnostic(0) == "ok");
    assert(messaging_cloudevents::cloudevents_diagnostic(1) == "malformed_cloudevent_attribute");
    assert(messaging_cloudevents::cloudevents_diagnostic(2) == "unsupported_specversion");
    assert(messaging_cloudevents::cloudevents_diagnostic(3) == "missing_required_context_attribute");
    assert(messaging_cloudevents::cloudevents_diagnostic(99) == "unknown_cloudevents_error");
    assert(messaging_cloudevents::cloudevents_diagnostic(-1) == "unknown_cloudevents_error");
    // edge coverage
    let e4 = messaging_cloudevents::parse_event("noequals\nspecversion=1.0");
    assert(!e4.ok && e4.rc == 1);
    print("E2E OK");
}
