# k-digest-merkle

K0316 · 摘要树校验 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

域分离二进制 Merkle 摘要树（叶子 0x00||data，内部节点 0x01||L||R）与根摘要计算，拒绝空叶集或超容，防止二次原像混淆。

## 架构与安装

根门面 [`digest_merkle.k`](digest_merkle.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_merkle;`：

```sh
k add kense-labs/k-digest-merkle --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_merkle.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖 0..8 个叶子节点、域分离防碰撞（单叶与双叶不混淆）及单字节篡改检测共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
