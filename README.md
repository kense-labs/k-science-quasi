# k-science-quasi

K1632 · 低差异序列 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多维 Halton / Van der Corput 低差异序列点生成器（素数基 2,3,5,7），校验维数与序号并保证点落于 [0,1)^d。

## 架构与安装

根门面 [`science_quasi.k`](science_quasi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_quasi;`：

```sh
k add kense-labs/k-science-quasi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_quasi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：维数 0..5 与序列序号 0..5 共 30 组状态，对照独立基-2 反转参考值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
