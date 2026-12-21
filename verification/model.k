import std;
import collections_bag from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for mask in 256 {
        var bag = collections_bag::Bag<i64> { .. }; var ref: i64[2] = [0, 0]; var ok = true; var want = false; var actual = false;
        for i in 4 {
            let op = (mask >> (i * 2)) & 3; let key = op % 2; want = op < 2 || ref[key] > 0;
            if op < 2 { ref[key] += 1; actual = collections_bag::add(bag, key, 1) == 0; }
            else { if want { ref[key] -= 1; } actual = collections_bag::take(bag, key, 1) == 0; }
            let uniq = (if ref[0] > 0 { 1 } else { 0 }) + (if ref[1] > 0 { 1 } else { 0 });
            if want != actual || bag.total != ref[0] + ref[1] || collections_bag::unique_count(bag) != uniq || collections_bag::is_empty(bag) != (ref[0] + ref[1] == 0) { ok = false; }
            for j in 2 { if collections_bag::count_key(bag, j) != ref[j] || collections_bag::contains(bag, j) != (ref[j] > 0) { ok = false; } }
            var seen: i64[2] = [0, 0]; collections_bag::each_count(bag) { k, v => if v <= 0 { ok = false; } seen[k] += v; };
            if seen[0] != ref[0] || seen[1] != ref[1] { ok = false; }
        }
        if collections_bag::remove_all(bag, 0) != ref[0] || collections_bag::contains(bag, 0) { ok = false; }
        collections_bag::clear(bag);
        if !collections_bag::is_empty(bag) || collections_bag::unique_count(bag) != 0 { ok = false; }
        law(mask, want, actual, ok);
    }
}
