import std;
import text_norm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 16 { let s = "aexq"; var x = str(s[i / 4..i / 4 + 1]); push_utf8(x, 768 + i % 4); var y: u8[>..] = []; var z: u8[>..] = []; text_norm::normalize_nfc(x, y); text_norm::normalize_nfc(y, z);
        law(i, i < 8, x != y, y == z); }
}
