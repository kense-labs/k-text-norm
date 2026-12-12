# k-text-norm

K 语言的规范化库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Unicode 16 NFC 正规化，含组合类排序、Hangul 和组合排除规则。非法 UTF-8 返回位置且不写入。

## 使用

```k
import text_norm from "kense-labs/k-text-norm@main";
```

[实际接口](text_norm.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为四个拉丁基字母与四种音标的笛卡尔积，检查音标合成及幂等。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
