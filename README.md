# k-wasm-validate

K1045 · 模块类型检查 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WASM 指令栈类型检查器，按操作码校验操作数栈深度与 i32/i64 值类型匹配。

## 架构与安装

根门面 [`wasm_validate.k`](wasm_validate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_validate;`：

```sh
k add kense-labs/k-wasm-validate --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_validate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 步指令流（const_i32/const_i64/add_i32/add_i64）共 48 组栈类型校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
