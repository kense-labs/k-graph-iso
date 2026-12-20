# k-graph-iso

K0776 · 子图同构 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有限图精确同构判定器，在 3 节点以内穷举全部双射置换检验 A[u][v]==B[p(u)][p(v)]，拒绝维数不匹配。

## 架构与安装

根门面 [`graph_iso.k`](graph_iso.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import graph_iso;`：

```sh
k add kense-labs/k-graph-iso --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](graph_iso.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 节点有向图同构/非同构对与维度不匹配共 24 组图同构验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
