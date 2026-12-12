# 有限域契约验证

- 实现提交 `6e54522f7777537ffbbdccce5ff0cd57e217e3df`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为基于 K 运行时的硬件线程数，按配额返回从 0 起的逻辑工作单元编号。最多 4096 个。编号不表示物理核、NUMA 或亲和性掩码。缺失计数和非法配额保留先前快照。
- [独立判据及枚举](model.k) 生成 361 个观察值，期望为真的有 289 个，为假的有 72 个。
- 输入边界为可用线程数和配额分别从 -1 到 17，共 361 项。独立枚举可见编号核对长度、顺序和异常输出保持。另在本机实测单线程限额与全量读取。
- 契约文件 SHA-256 为 `5d92d17cf0bb266a7be1415953c69aace77d5e7cdaf6f88f50d2e7413ea82861`。

## 结果

```text
states: 721 generated, 361 distinct, 0 left on queue, depth 2
actions (times enabled): Done=360 Evaluate=360
VERDICT: PASS
states: 723 generated, 362 distinct, 0 left on queue, depth 2
actions (times enabled): Done=361 Evaluate=361
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `visible: min(logical, quota)` 改为 `visible: max(logical, quota)` 后，第 41 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
