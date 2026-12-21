namespace text_norm;

import std;
import .internal.data;

struct Decoder { seen: i64 = 0, start: i64 = 0, left: i64 = 0, low: u8 = 128, high: u8 = 191, failed: bool = false }
inline fn offset(d: Decoder&) -> i64 { return if d.failed || d.left > 0 { d.start } else { d.seen }; }
inline fn feed(d: Decoder&, s: const u8[:]) -> bool {
    if d.failed { return false; }
    for c in s {
        if d.left == 0 {
            d.start = d.seen;
            if c <= 127 {}
            else if c >= 194 && c <= 223 { d.left = 1; }
            else if c >= 224 && c <= 239 { d.left = 2; if c == 224 { d.low = 160; } if c == 237 { d.high = 159; } }
            else if c >= 240 && c <= 244 { d.left = 3; if c == 240 { d.low = 144; } if c == 244 { d.high = 143; } }
            else { d.failed = true; return false; }
        } else {
            if c < d.low || c > d.high { d.failed = true; return false; }
            d.left -= 1; d.low = 128; d.high = 191;
        }
        d.seen += 1;
    }
    return true;
}
inline fn finish(d: Decoder&) -> bool { if d.left != 0 { d.failed = true; } return !d.failed; }
inline fn valid(s: const u8[:]) -> bool { var d = Decoder { .. }; return feed(d, s) && finish(d); }

inline fn invalid_offset(s: const u8[:]) -> i64 {
    var d = Decoder { .. }; if feed(d, s) && finish(d) { return -1; } return offset(d);
}

recursive fn expand(cp: i64, x: i64[>..]&) {
    let n = cp - 44032;
    if n >= 0 && n < 11172 { x.push(4352 + n / 588); x.push(4449 + (n / 28) % 21); if n % 28 > 0 { x.push(4519 + n % 28); } return; }
    let d = data::decomp(cp); if d == 0 { x.push(cp); return; }
    expand(d >> 21, x); if (d & 2097151) != 0 { expand(d & 2097151, x); }
}
inline fn compose(a: i64, b: i64) -> i64 {
    if a >= 4352 && a < 4371 && b >= 4449 && b < 4470 { return 44032 + ((a - 4352) * 21 + b - 4449) * 28; }
    if a >= 44032 && a < 55204 && (a - 44032) % 28 == 0 && b >= 4520 && b < 4547 { return a + b - 4519; }
    return data::pair(a * 2097152 + b);
}
inline fn normalize_nfc(s: const u8[:], out: u8[>..]&) -> i64 {
    let bad = invalid_offset(s); if bad >= 0 { return bad; }
    var x: i64[>..] = []; each_utf8(s) { cp => expand(cp, x); }
    for i in x.len { let c = data::ccc(x[i]); if c == 0 { continue; } var j = i;
        while j > 0 && j < x.len && data::ccc(x[j - 1]) > c { let t = x[j]; x[j] = x[j - 1]; x[j - 1] = t; j -= 1; } }
    var n = 0; var start = -1; var last = 0;
    for i in x.len { let cp = x[i]; let cl = data::ccc(cp);
        let st = start;
        if st >= 0 && st < x.len && (last == 0 || last < cl) { let z = compose(x[st], cp); if z != 0 { x[st] = z; continue; } }
        if cl == 0 { start = n; } last = cl;
        let nn = n; if nn >= 0 && nn < x.len { x[nn] = cp; } n += 1; }
    let lim = if n < x.len { n } else { x.len };
    for i in lim { push_utf8(out, x[i]); } return -1;
}
