namespace doc_html;

import std;

struct Node { name: u8[..63] = "", parent: i64 = -1, start: i64 = 0, end: i64 = 0 }
struct Tree { nodes: Node[128] = [Node { .. }; 128], n: i64 = 0 }

inline fn html_diagnostic(pos: i64) -> u8[>..] { return str("tag at ", pos); }

inline fn is_void_tag(name: const u8[:]) -> bool {
    let n = name.len;
    if n < 2 || n > 6 { return false; }
    let c0 = name[0];
    if n == 2 { return (c0 == 'b' && name[1] == 'r') || (c0 == 'h' && name[1] == 'r'); }
    if n == 3 { return name == "img" || name == "col" || name == "wbr"; }
    if n == 4 { return name == "meta" || name == "link" || name == "area" || name == "base"; }
    if n == 5 { return name == "input" || name == "embed" || name == "param" || name == "track"; }
    return name == "source";
}

fn parse_html(s: const u8[:], limit: i64, out: Tree&) -> bool {
    var t = Tree { .. }; var stack: i64[128] = [0; 128]; var depth = 0; var i = 0;
    let sn = s.len;
    var nbuf: u8[64] = [0; 64];
    while i < sn {
        if s[i] != '<' { i += 1; continue; }
        let start = i; i += 1; var quote: u8 = 0;
        while i < sn {
            let c = s[i];
            if quote != 0 { if c == quote { quote = 0; } }
            else if c == 34 || c == 39 { quote = c; }
            else if c == '>' { break; }
            i += 1;
        }
        if i == sn { return false; }
        let raw = trim(s[start + 1..i]); i += 1;
        if raw.len == 0 || raw[0] == '!' { continue; }
        let close = raw[0] == '/';
        var j: i64 = if close { 1 } else { 0 };
        var nlen: i64 = 0;
        while j < raw.len {
            let c = raw[j];
            if c == ' ' || c == '/' || c == '\n' || c == '\r' || c == '\t' { break; }
            if nlen >= 63 { return false; }
            nbuf[nlen] = if c >= 65 && c <= 90 { c + 32 } else { c };
            nlen += 1;
            j += 1;
        }
        if nlen == 0 { return false; }
        let name = nbuf[..nlen];
        if close {
            var k = depth;
            while k > 0 {
                k -= 1;
                if t.nodes[stack[k]].name[..] == name {
                    while depth > k { depth -= 1; t.nodes[stack[depth]].end = i; }
                    break;
                }
            }
            continue;
        }
        if depth >= limit || t.n == 128 { return false; }
        let index = t.n; t.n += 1;
        t.nodes[index] = Node { name, if depth == 0 { -1 } else { stack[depth - 1] }, start, i };
        let empty = raw[raw.len - 1] == '/' || is_void_tag(name);
        if !empty { stack[depth] = index; depth += 1; }
    }
    for j in depth { t.nodes[stack[j]].end = sn; }
    out = t; return true;
}

fn find_by_tag(t: const Tree&, tag: const u8[:], start: i64 = 0) -> i64 {
    var i = if start < 0 { 0 } else { start };
    while i < t.n {
        if t.nodes[i].name[..] == tag { return i; }
        i += 1;
    }
    return -1;
}

fn child_count(t: const Tree&, parent_idx: i64) -> i64 {
    var count: i64 = 0;
    for i in 0..t.n {
        if t.nodes[i].parent == parent_idx { count += 1; }
    }
    return count;
}

fn depth_of(t: const Tree&, idx: i64) -> i64 {
    if idx < 0 || idx >= t.n { return -1; }
    var d: i64 = 0;
    var cur = t.nodes[idx].parent;
    while cur >= 0 && cur < t.n && d < 128 {
        d += 1;
        cur = t.nodes[cur].parent;
    }
    return d;
}
