namespace mail_spool_core;
import std;

inline fn calc_delay(base_sec: i64, attempts: i64, max_delay: i64) -> i64 {
    var d = base_sec;
    var k = attempts;
    while k > 0 && d < max_delay {
        d *= 2;
        if d > max_delay { d = max_delay; }
        k -= 1;
    }
    if d > max_delay { d = max_delay; }
    return d;
}
