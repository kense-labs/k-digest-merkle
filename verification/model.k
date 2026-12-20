import std;
import digest_merkle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt in 0..6 {
        for tamper in 2 {
            for repeat_chk in 2 {
                var t1 = digest_merkle::MerkleTree { .. };
                var t2 = digest_merkle::MerkleTree { .. };
                for j in cnt {
                    var s = str("leaf");
                    s.push((48 + j) as! u8);
                    assert(digest_merkle::push_leaf(t1, s[..]));
                    if tamper == 1 && j == cnt - 1 {
                        s.push(33);
                    }
                    assert(digest_merkle::push_leaf(t2, s[..]));
                }
                var r1: u64 = 0;
                var r2: u64 = 0;
                let rc1 = digest_merkle::root_digest(t1, r1);
                let rc2 = digest_merkle::root_digest(t2, r2);
                let expected = cnt > 0;
                let actual = rc1 == 0;
                let post = if expected {
                    rc2 == 0 && r1 != 0 && (if tamper == 1 { r1 != r2 } else { r1 == r2 })
                } else {
                    r1 == 0 && rc1 != 0
                };
                let _ = repeat_chk;
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
