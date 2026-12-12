namespace cli_completion;

import std;

fn complete(options: const u8[:][:], prefix: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    if limit < 0 || contains(prefix, 0) { return false; }
    var b = str(""); var n = 0;
    for i in options.len { let s = options[i]; if contains(s, 0) || s.len == 0 { return false; }
        if !starts_with(s, prefix) { continue; } var dup = false;
        for j in i { if options[j] == s { dup = true; break; } } if dup { continue; }
        if n >= limit { return false; } b.append(s); b.push(0); n += 1; }
    out.append(b); return true;
}
