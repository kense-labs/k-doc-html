namespace doc_html;

import std;

struct Node { name: u8[..63] = "", parent: i64 = -1, start: i64 = 0, end: i64 = 0 }
struct Tree { nodes: Node[128] = [Node { .. }; 128], n: i64 = 0 }
inline fn html_diagnostic(pos: i64) -> u8[>..] { return str("tag at ", pos); }
fn parse_html(s: const u8[:], limit: i64, out: Tree&) -> bool {
    var t = Tree { .. }; var stack: i64[128] = [0; 128]; var depth = 0; var i = 0;
    while i < s.len {
        if s[i] != '<' { i += 1; continue; }
        let start = i; i += 1; var quote: u8 = 0;
        while i < s.len { let c = s[i]; if quote != 0 { if c == quote { quote = 0; } }
            else if c == 34 || c == 39 { quote = c; } else if c == '>' { break; } i += 1; }
        if i == s.len { return false; }
        let raw = trim(s[start + 1..i]); i += 1;
        if raw.len == 0 || raw[0] == '!' { continue; }
        let close = raw[0] == '/'; var j = if close { 1 } else { 0 }; var name = str("");
        while j < raw.len && !contains(" /\n\r\t", raw[j]) {
            let c = raw[j]; name.push(if c >= 65 && c <= 90 { c + 32 } else { c }); j += 1; }
        if name.len == 0 || name.len > 63 { return false; }
        if close { var k = depth; while k > 0 { k -= 1; if t.nodes[stack[k]].name[..] == name[..] {
            while depth > k { depth -= 1; t.nodes[stack[depth]].end = i; } break; } } continue; }
        if depth >= limit || t.n == 128 { return false; }
        let index = t.n; t.n += 1;
        t.nodes[index] = Node { name[..], if depth == 0 { -1 } else { stack[depth - 1] }, start, i };
        var empty = ends_with(raw, "/"); for v in ["br", "hr", "img", "input", "meta", "link", "area", "base", "col", "embed", "param", "source", "track", "wbr"] { if name[..] == v { empty = true; } }
        if !empty { stack[depth] = index; depth += 1; }
    }
    for j in depth { t.nodes[stack[j]].end = s.len; }
    out = t; return true;
}
