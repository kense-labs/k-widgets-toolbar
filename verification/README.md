# 有限域契约验证

- 实现提交 `12edd78bc930ab835d400a5efc21be4c980d8e58`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为工具栏动作分组与溢出折叠计算器，按可用宽度计算可见按钮数量并将超出项折叠至溢出菜单。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 12 个，为假的有 20 个。
- 输入边界为动作总数、按钮宽度、可用宽度与溢出按钮保留宽共 48 组工具栏布局验证。
- 契约文件 SHA-256 为 `c8b31a4a1cf10874638e7c05bd4de9f8e1eb8dbda19a5558250376efe169512b`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if total_need <= avail_w {` 改为 `    if true {` 后，第 13 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
