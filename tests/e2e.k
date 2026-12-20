import std;
import mail_spool from "..";

fn main() {
    // 01: temporary error requeues with exponential backoff up to exact deadline
    let r1 = mail_spool::queue_mail(false, 0, 4, 100, 100, 300, 60);
    assert(r1.ok && r1.requeued && r1.next_try_sec == 160 && !r1.dead_letter);
    let r2 = mail_spool::queue_mail(false, 1, 4, 100, 280, 300, 60);
    assert(r2.ok && r2.next_try_sec == 400);

    // 02: diagnostics for permanent failure, lifetime exceeded, max attempts
    let e1 = mail_spool::queue_mail(true, 0, 4, 100, 100, 300, 60);
    assert(!e1.ok && e1.rc == 2 && e1.dead_letter && mail_spool::spool_diagnostic(e1.rc) == "permanent_failure_dead_letter");
    let e2 = mail_spool::queue_mail(false, 1, 4, 100, 281, 300, 60);
    assert(!e2.ok && e2.rc == 3 && e2.dead_letter && mail_spool::spool_diagnostic(e2.rc) == "spool_retries_or_lifetime_expired");
    let e3 = mail_spool::queue_mail(false, 3, 4, 100, 100, 300, 60);
    assert(!e3.ok && e3.rc == 3 && e3.dead_letter);

    // 03: isolated replay
    let r3 = mail_spool::queue_mail(false, 2, 4, 0, 100, 500, 50);
    assert(r3.ok && r3.next_try_sec == 300);
    print("E2E OK");
}
