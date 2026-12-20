import std;
import mail_spool from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nows = [100, 200, 240, 241];
    for perm in 2 {
        for att in 3 {
            for ni in 4 {
                let r = mail_spool::queue_mail(perm == 1, att, 3, 100, nows[ni], 200, 60);
                let delay = if att == 0 { 60 } else { 120 };
                let exp = perm == 0 && att < 2 && (nows[ni] + delay <= 300);
                let post = if exp {
                    r.rc == 0 && r.requeued && !r.dead_letter && r.next_try_sec == nows[ni] + delay
                } else {
                    r.rc != 0 && !r.requeued && r.dead_letter
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
