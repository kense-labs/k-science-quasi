# 有限域契约验证

- 实现提交 `a71e5ecdee1a092e5c7b3e45f056d96366025058`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多维 Halton / Van der Corput 低差异序列点生成器（素数基 2,3,5,7），校验维数与序号并保证点落于 [0,1)^d。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 16 个，为假的有 14 个。
- 输入边界为维数 0..5 与序列序号 0..5 共 30 组状态，对照独立基-2 反转参考值。
- 契约文件 SHA-256 为 `4b6ab6d15a3ee97d3e1ee272066af04a840aec68f5aff0343dd83b2b72a09898`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if dims < 1 || dims > 4 || index < 0 {` 改为 `    if dims < 1 || dims >= 4 || index < 0 {` 后，第 21 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
