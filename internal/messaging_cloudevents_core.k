namespace messaging_cloudevents_core;
import std;

inline fn valid_ce_key(k: const u8[:]) -> bool {
    if k.len == 0 || k.len > 20 { return false; }
    for i in k.len {
        let c = k[i];
        let ok = (c >= 97 && c <= 122) || (c >= 48 && c <= 57);
        if !ok { return false; }
    }
    return true;
}
