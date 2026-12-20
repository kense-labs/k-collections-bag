# k-collections-bag

K0087 · 计数集合 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于 K 标准字典的泛型计数集合，批量增加与扣减，计数归零删除键，遍历非零项。总数不超过 i64 正上限，非正数量、超量移除和溢出不改变原集合。假定键的哈希及相等语义稳定，不保证遍历顺序或并发安全。

## 架构与安装

公开接口与实现位于 [`collections_bag.k`](collections_bag.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_bag;`：

```sh
k add kense-labs/k-collections-bag --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_bag.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两键各自增加或取走一个的所有四步序列，逐步对照独立计数数组，检查操作结果、总量、查询和遍历。端到端另测常量哈希冲突、非正数量、批量扣减、总量上界和独立重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
