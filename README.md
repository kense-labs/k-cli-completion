# k-cli-completion

K 语言的命令补全库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按字节前缀补全，保留含空格的候选项，去重并以 NUL 分隔。没有 shell 脚本生成。

## 使用

```k
import cli_completion from "kense-labs/k-cli-completion@main";
```

[实际接口](cli_completion.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为8 种前缀与 0 至 3 个候选项预算。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
