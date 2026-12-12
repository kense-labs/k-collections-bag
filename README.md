# k-collections-bag

K0087 · 计数集合 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于 K 标准字典的泛型计数集合，批量增加与扣减，计数归零删除键，遍历非零项。总数不超过 i64 正上限，非正数量、超量移除和溢出不改变原集合。假定键的哈希及相等语义稳定，不保证遍历顺序或并发安全。

## 使用与验证

在消费项目运行 `k add kense-labs/k-collections-bag` 和 `k lock`，然后在源码中使用 `import collections_bag;`。

[实现](collections_bag.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两键各自增加或取走一个的所有四步序列，逐步对照独立计数数组，检查操作结果、总量、查询和遍历。端到端另测常量哈希冲突、非正数量、批量扣减、总量上界和独立重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
