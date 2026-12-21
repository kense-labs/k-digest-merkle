namespace digest_merkle;

import std;
import .internal.digest_merkle_core;

struct MerkleTree {
    leaves:     u64[16] = [0; 16],
    leaf_count: i64     = 0,
}

inline fn merkle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty_tree";
}

inline fn push_leaf(tree: MerkleTree&, data: const u8[:]) -> bool {
    if tree.leaf_count >= 16 {
        return false;
    }
    tree.leaves[(tree.leaf_count) & 15] = digest_merkle_core::hash_leaf(data);
    tree.leaf_count += 1;
    return true;
}

inline fn root_digest(tree: MerkleTree&, out_root: u64&) -> i64 {
    out_root = 0;
    if tree.leaf_count == 0 {
        return 1;
    }
    var level: u64[16] = tree.leaves;
    var n = tree.leaf_count;
    while n > 1 {
        var next_n: i64 = 0;
        var i:      i64 = 0;
        while i < n {
            let l = level[(i) & 15];
            let r = if i + 1 < n { level[(i + 1) & 15] } else { l };
            level[(next_n) & 15] = digest_merkle_core::hash_node(l, r);
            next_n += 1;
            i += 2;
        }
        n = next_n;
    }
    out_root = level[0];
    return 0;
}
