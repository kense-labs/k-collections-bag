# 计数集合接口草案

建议导入名为 `collections_bag`。以下为讨论用伪签名，未承诺 K ABI。

```text
count_key(b, key) -> i64
contains(b, key) -> bool
unique_count(b) -> i64
is_empty(b) -> bool
add(b, key, amount) -> i64
take(b, key, amount) -> i64
remove_all(b, key) -> i64
clear(b)
each_count(b) { key, value => ... }
bag_diagnostic(rc) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为计数集合构造最小有效元素序列与操作，调用 count_key。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
