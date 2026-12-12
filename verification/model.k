import std;
import cli_completion from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let keys = ["", "a", "ab", "b", "z", "ba", "abc", "aa"]; let counts = [3, 2, 1, 1, 0, 1, 0, 0];
    for i in 32 { var out: u8[>..] = []; let j = i % 8; let ok = cli_completion::complete(["a", "ab", "ba", "ab"], keys[j], i / 8, out);
        var n = 0; for c in out { if c == 0 { n += 1; } }
        law(i, counts[j] <= i / 8, ok, if ok { n == counts[j] } else { out.len == 0 }); }
}
