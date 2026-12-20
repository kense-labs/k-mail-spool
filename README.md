# k-mail-spool

K0538 · 邮件排队退避 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

邮件队列退避调度：按指数退避排程临时失败邮件，永久错误或超过最大存活时间/次数则直接转入死信退信。

## 架构与安装

根门面 [`mail_spool.k`](mail_spool.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mail_spool;`：

```sh
k add kense-labs/k-mail-spool --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](mail_spool.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：临时/永久失败标志、当前重试次数、队列存活时长与最大寿命边界组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
