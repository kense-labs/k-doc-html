# 有限域契约验证

- 实现提交 `5fe7942d2c8845ca2e60db186dec4e83a14957c2`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为容错建立 HTML 元素父索引和原文范围，支持常见空元素和缺失闭合。最多 128 个元素，不实现浏览器修复算法、脚本和属性解码。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 120 个，为假的有 136 个。
- 输入边界为1 至 16 个嵌套标签与 0 至 15 的深度预算，失败保留原树。
- 契约文件 SHA-256 为 `03379c0df157d96f355697883ed7a85ccf6666841ba6df46dd06325cc0bd6d5d`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if depth >= limit || t.n == 128 { return false; }` 改为 `        if depth > limit || t.n == 128 { return false; }` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
