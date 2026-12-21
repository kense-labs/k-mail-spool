namespace mail_spool;
import std;
import .internal.mail_spool_core;

struct SpoolDecision {
    ok:           bool = false,
    rc:           i64  = 0,
    requeued:     bool = false,
    next_try_sec: i64  = 0,
    dead_letter:  bool = false,
}

inline fn spool_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_spool_parameters"; }
    if rc == 2 { return "permanent_failure_dead_letter"; }
    if rc == 3 { return "spool_retries_or_lifetime_expired"; }
    return "unknown_spool_error";
}

inline fn queue_mail(
    permanent_err:  bool,
    attempts:       i64,
    max_attempts:   i64,
    enqueued_at:    i64,
    now_sec:        i64,
    max_age_sec:    i64,
    base_delay_sec: i64,
) -> SpoolDecision {
    if max_attempts < 1 || max_age_sec < 1 || base_delay_sec < 1 || attempts < 0 || now_sec < enqueued_at {
        return SpoolDecision { ok: false, rc: 1, .. };
    }
    if permanent_err {
        return SpoolDecision { ok: false, rc: 2, requeued: false, dead_letter: true, .. };
    }
    if attempts + 1 >= max_attempts {
        return SpoolDecision { ok: false, rc: 3, requeued: false, dead_letter: true, .. };
    }
    let delay = mail_spool_core::calc_delay(base_delay_sec, attempts, 3600);
    let next_at = now_sec + delay;
    let max_deadline = enqueued_at + max_age_sec;
    if next_at > max_deadline {
        return SpoolDecision { ok: false, rc: 3, requeued: false, dead_letter: true, .. };
    }
    return SpoolDecision { ok: true, rc: 0, requeued: true, next_try_sec: next_at, dead_letter: false };
}
