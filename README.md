# k-os-cpu

K1062 · 处理器拓扑 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

基于 K 运行时的硬件线程数，按配额返回从 0 起的逻辑工作单元编号。最多 4096 个。编号不表示物理核、NUMA 或亲和性掩码。缺失计数和非法配额保留先前快照。

## 使用与验证

在消费项目运行 `k add kense-labs/k-os-cpu` 和 `k lock`，然后在源码中使用 `import os_cpu;`。

[实现](os_cpu.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

可用线程数和配额分别从 -1 到 17，共 361 项。独立枚举可见编号核对长度、顺序和异常输出保持。另在本机实测单线程限额与全量读取。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
