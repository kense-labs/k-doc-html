import std;
import doc_html from "..";

fn main() {
    var t = doc_html::Tree { .. }; assert(doc_html::parse_html("<DIV title='>'><img><P>hi</div>", 8, t));
    assert(t.n == 3 && t.nodes[2].parent == 0 && t.nodes[0].name[..] == "div");
    assert(!doc_html::parse_html("<a", 3, t) && t.n == 3);
    assert(doc_html::is_void_tag("img") && doc_html::is_void_tag("br") && !doc_html::is_void_tag("div"));
    assert(doc_html::find_by_tag(t, "p") == 2 && doc_html::find_by_tag(t, "span") == -1);
    assert(doc_html::child_count(t, 0) == 2 && doc_html::depth_of(t, 2) == 1 && doc_html::depth_of(t, 0) == 0);
    print("E2E OK");
}
