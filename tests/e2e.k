import std;
import doc_html from "..";

fn main() {
    var t = doc_html::Tree { .. }; assert(doc_html::parse_html("<DIV title='>'><img><P>hi</div>", 8, t));
    assert(t.n == 3 && t.nodes[2].parent == 0 && t.nodes[0].name[..] == "div");
    assert(!doc_html::parse_html("<a", 3, t) && t.n == 3);
    print("E2E OK");
}
