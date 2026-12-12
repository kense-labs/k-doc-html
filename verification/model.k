import std;
import doc_html from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var t = doc_html::Tree { .. }; var s = str(""); let n = i % 16 + 1;
        for j in n { s.append("<a>"); } let ok = doc_html::parse_html(s, i / 16, t);
        law(i, n <= i / 16, ok, if ok { t.n == n && t.nodes[n - 1].parent == n - 2 && t.nodes[0].end == s.len } else { t.n == 0 }); }
}
