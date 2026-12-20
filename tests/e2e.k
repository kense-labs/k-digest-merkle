import std;
import digest_merkle from "..";

fn main() {
    var t = digest_merkle::MerkleTree { .. };
    var empty_r: u64 = 0;
    assert(digest_merkle::root_digest(t, empty_r) == 1 && digest_merkle::merkle_diagnostic(1) == "empty_tree");

    assert(digest_merkle::push_leaf(t, "tx1"));
    assert(digest_merkle::push_leaf(t, "tx2"));
    assert(digest_merkle::push_leaf(t, "tx3"));
    var r1: u64 = 0;
    assert(digest_merkle::root_digest(t, r1) == 0 && r1 != 0);

    var t2 = digest_merkle::MerkleTree { .. };
    assert(digest_merkle::push_leaf(t2, "tx1"));
    assert(digest_merkle::push_leaf(t2, "tx2"));
    assert(digest_merkle::push_leaf(t2, "tx4"));
    var r2: u64 = 0;
    assert(digest_merkle::root_digest(t2, r2) == 0 && r2 != r1);

    // Capacity limit at 16 leaves
    var full = digest_merkle::MerkleTree { .. };
    for i in 16 { assert(digest_merkle::push_leaf(full, "leaf")); }
    assert(!digest_merkle::push_leaf(full, "overflow"));
    print("E2E OK");
}
