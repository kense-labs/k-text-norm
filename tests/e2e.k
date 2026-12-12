import os;
import std;
import text_norm from "..";

fn decode(seq: const u8[:]) -> u8[>..] {
    var out: u8[>..] = [];
    for s in split(trim(seq), ' ') { if s.len == 0 { continue; } let cp, ok = parse_int(s, 16); assert(ok); push_utf8(out, cp); }
    return out;
}
fn main() {
    var raw: u8[>..] = []; assert(read_file("tests/NormalizationTest.txt", raw)); var cases = 0;
    for line in split(raw, '\n') {
        if line.len == 0 || line[0] == '#' || line[0] == '@' { continue; }
        let fields = split(line, ';'); if fields.len < 5 { continue; }
        for j in 5 { let a = decode(fields[j]); let want = decode(fields[if j <= 2 { 1 } else { 3 }]); var actual: u8[>..] = []; assert(text_norm::normalize_nfc(a, actual) == -1 && actual == want); }
        cases += 1; }
    print("Normalization cases ", cases); assert(cases > 19000);

    var b: u8[>..] = []; assert(text_norm::normalize_nfc("é가", b) == -1 && b == "é가"); let x: u8[1] = [255]; assert(text_norm::normalize_nfc(x[..], b) == 0 && b == "é가");
    print("E2E OK");
}
