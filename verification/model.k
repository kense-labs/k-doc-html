import std;
import doc_html from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var t = doc_html::Tree { .. }; var s = str(""); let n = i % 16 + 1;
        for j in n { s.append("<a>"); } let ok = doc_html::parse_html(s, i / 16, t);
        law(i, n <= i / 16, ok, if ok { t.n == n && t.nodes[n - 1].parent == n - 2 && t.nodes[0].end == s.len } else { t.n == 0 }); }
    var t2 = doc_html::Tree { .. };
    let ok2 = doc_html::parse_html("<DIV><img><P>hi</div>", 8, t2);
    law(256, true, ok2, doc_html::find_by_tag(t2, "p") == 2 && doc_html::child_count(t2, 0) == 2 && doc_html::depth_of(t2, 2) == 1 && doc_html::is_void_tag("img"));
}
