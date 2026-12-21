namespace collections_bag;
import std;
import dictionary;
struct Bag<K> { total: i64 = 0, entries: dictionary<K, i64> = dictionary<K, i64> {} }
inline fn bag_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "nonpositive quantity"; } if rc == 2 { return "overflow"; } return "insufficient count"; }
inline fn count_key<K>(b: Bag<K>&, key: K) -> i64 { let n = b.entries.get(key); if n { return n; } return 0; }
inline fn contains<K>(b: Bag<K>&, key: K) -> bool { return count_key(b, key) > 0; }
inline fn unique_count<K>(b: Bag<K>&) -> i64 { return b.entries.count; }
inline fn is_empty<K>(b: Bag<K>&) -> bool { return b.total == 0; }
inline fn add<K>(b: Bag<K>&, key: K, amount: i64) -> i64 {
    if amount <= 0 { return 1; } if amount > 9223372036854775807 - b.total { return 2; }
    let n = count_key(b, key); b.entries.insert(key, n + amount); b.total += amount; return 0;
}
inline fn take<K>(b: Bag<K>&, key: K, amount: i64) -> i64 {
    if amount <= 0 { return 1; } let n = count_key(b, key); if amount > n { return 3; }
    if n == amount { b.entries.remove(key); } else { b.entries.insert(key, n - amount); }
    b.total -= amount; return 0;
}
inline fn remove_all<K>(b: Bag<K>&, key: K) -> i64 {
    let n = count_key(b, key);
    if n > 0 { b.entries.remove(key); b.total -= n; }
    return n;
}
inline fn clear<K>(b: Bag<K>&) { b.total = 0; b.entries = dictionary<K, i64> {}; }
inline fn each_count<K, F>(b: Bag<K>&) { b.entries.each() { key, value => F(key, value); }; }
