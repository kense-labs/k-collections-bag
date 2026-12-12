import std;
import collections_bag from "..";
struct Key { id: i64 }
fn hash(k: Key) -> u64 { return 1; }
fn main() {
    var b = collections_bag::Bag<Key> { .. }; let a = Key { id: 1 }; let c = Key { id: 2 };
    assert(collections_bag::count_key(b, a) == 0 && collections_bag::add(b, a, 2) == 0 && collections_bag::add(b, c, 3) == 0);
    assert(collections_bag::add(b, a, 1) == 0 && collections_bag::take(b, a, 3) == 0 && b.total == 3 && collections_bag::count_key(b, c) == 3);
    assert(collections_bag::bag_diagnostic(collections_bag::take(b, c, 4)) == "insufficient count" && b.total == 3);
    var other = collections_bag::Bag<Key> { .. }; assert(collections_bag::add(other, c, 3) == 0 && collections_bag::count_key(other, c) == 3);
    assert(collections_bag::add(other, a, 9223372036854775804) == 0 && collections_bag::add(other, c, 1) == 2 && collections_bag::count_key(other, c) == 3 && b.total == 3);
    assert(collections_bag::add(b, a, 0) == 1 && collections_bag::take(b, c, -1) == 1 && b.total == 3);
    var n = 0; collections_bag::each_count(b) { key, value => n += key.id * value; }; assert(n == 6);
    print("E2E OK");
}
