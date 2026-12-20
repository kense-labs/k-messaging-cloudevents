import std;
import messaging_cloudevents from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let cases = [
        "specversion=1.0\nid=1\nsource=/a\ntype=t",
        "specversion=1.0\nid=1\nsource=/a\ntype=t\ndata=ok",
        "specversion=2.0\nid=1\nsource=/a\ntype=t",
        "specversion=1.0\nsource=/a\ntype=t",
        "specversion=1.0\nid=1\ntype=t",
        "specversion=1.0\nid=1\nsource=/a",
        "badline",
        "",
    ];
    let exp_ok = [true, true, false, false, false, false, false, false];
    for i in 8 {
        let r = messaging_cloudevents::parse_event(cases[i]);
        let post = if exp_ok[i] {
            r.rc == 0 && r.attr_count >= 4 && r.has_data == (i == 1)
        } else {
            r.rc != 0 && r.attr_count == 0
        };
        law(i, exp_ok[i], r.ok, post);
    }
}
