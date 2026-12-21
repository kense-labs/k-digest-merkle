namespace digest_merkle_core;

import std;

inline fn mix64(h: u64, b: u8) -> u64 {
    var x = h ^ b;
    x *= 1099511628211;
    x ^= x >> 33;
    return x;
}

inline fn hash_leaf(data: const u8[:]) -> u64 {
    var h: u64 = 14695981039346656037;
    h = mix64(h, 0x00); // domain separation for leaf
    for i in data.len {
        h = mix64(h, data[i]);
    }
    return h;
}

inline fn hash_node(left: u64, right: u64) -> u64 {
    var h: u64 = 14695981039346656037;
    h = mix64(h, 0x01); // domain separation for internal node
    for i in 8 {
        h = mix64(h, ((left >> (i * 8)) & 0xff) as! u8);
    }
    for i in 8 {
        h = mix64(h, ((right >> (i * 8)) & 0xff) as! u8);
    }
    return h;
}
