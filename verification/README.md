# 有限域契约验证

- 实现提交 `67b55f019c3cfef95c2bdcef14c68df3127f73c2`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为基于 K 标准字典的泛型计数集合，批量增加与扣减，计数归零删除键，遍历非零项。总数不超过 i64 正上限，非正数量、超量移除和溢出不改变原集合。假定键的哈希及相等语义稳定，不保证遍历顺序或并发安全。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 186 个，为假的有 70 个。
- 输入边界为两键各自增加或取走一个的所有四步序列，逐步对照独立计数数组，检查操作结果、总量、查询和遍历。端到端另测常量哈希冲突、非正数量、批量扣减、总量上界和独立重放。
- 契约文件 SHA-256 为 `a7eb9c6b0a34aa8eb82eef36386c2c2472e8479fbc723907325932a3b3dff50f`。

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

在临时副本把 `amount > n` 改为 `amount >= n` 后，第 8 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
