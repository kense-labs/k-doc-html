# k-doc-html

K 语言的容错文档树库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

容错建立 HTML 元素父索引和原文范围，支持常见空元素和缺失闭合。最多 128 个元素，不实现浏览器修复算法、脚本和属性解码。

## 使用

```k
import doc_html from "kense-labs/k-doc-html@main";
```

[实际接口](doc_html.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为1 至 16 个嵌套标签与 0 至 15 的深度预算，失败保留原树。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
