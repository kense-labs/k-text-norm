# k-text-norm

K0023 · 规范化 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unicode 16 NFC 正规化，含组合类排序、Hangul 和组合排除规则。非法 UTF-8 返回位置且不写入。

## 架构与安装

根门面 [`text_norm.k`](text_norm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_norm;`：

```sh
k add kense-labs/k-text-norm --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_norm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四个拉丁基字母与四种音标的笛卡尔积，检查音标合成及幂等。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
