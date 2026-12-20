# k-column-group

K0730 · 分组聚合 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

列式分组聚合(GROUP BY)内核，按分组桶 0..7 累加非空值，计算活跃组数与最大组总和，拒绝越界组键。

## 架构与安装

根门面 [`column_group.k`](column_group.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_group;`：

```sh
k add kense-labs/k-column-group --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_group.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：组键分布与空值位图组合共 36 组分组聚合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
