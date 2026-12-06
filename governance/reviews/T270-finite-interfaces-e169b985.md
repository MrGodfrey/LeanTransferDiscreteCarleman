# T270 有限指标接口复核

本次复核的证明提交为 `e169b98556bf35387a52dcd2268c553d622d2897`，父提交为 `617dbd4cc8a13b9a5026644b51088d721b9bddf6`。冻结的投稿包为 `9275c2f7072f6acf0e42333f07030bda83d40619`。原仓保留原有公开声明名、类型、可命名参数与隐式模式，18 个半空间指标定理另提供 `Finite` 入口。张量测试的逐指标界适用于任意指标族。原有 19 个入口均直接调用对应的一般版本。[逐项机器回执](T270-finite-interfaces-e169b985.json) · [原仓双向桥](../../tools/CheckFiniteInterfaces.lean) · [固定投稿包](../../submission/formal-papers-2026/README.md)

独立复核在 2026-12-06T09:44:12.750295+00:00 将全部 1,157 个实现文件的 Git blob 及 4,628 个编译部件的哈希绑定到这次提交。1,139 个模块的四个编译部件与父版本一致。复核逐项检验其余 18 个模块中的原有具名声明，覆盖全仓 5,937 个原具名声明。全部旧公开类型、可命名参数、绑定方式及旧计算定义体均通过等价核查。四个私有辅助引理可特化回原接口。

原仓逐项检查了 19 对完整命题。半空间结果的两个方向分别使用由有限性得到的枚举和由任意枚举得到的有限性。网格单元上的求和与计算仍使用原枚举。张量测试的反向将旧定理用于单点指标族，再按指标选择所需边界。六个具有两个宇宙参数的接口分别在 `(0, 1)` 和 `(1, 0)` 上与旧签名重放通过。120 个论文映射声明的逐项公理依赖保持一致。

从登记的 4,857 个声明的内核类型和证明或定义体追踪修改，50 个声明直接或间接依赖变更。本轮为其所属的 30 个工作项和下列 8 个论文结果更新验证版本。保留论文原有 26 项映射和范围。

| 登记编号 | 原稿结果 | 使用相关实现的映射声明数 |
|---|---|---:|
| P011 | Proposition 6.1 | 1 |
| P014 | Theorem 7.2 | 2 |
| P015 | Theorem 7.3 | 2 |
| P017 | Theorem 7.5 | 1 |
| P018 | Corollary 7.6 | 1 |
| P021 | Corollary 7.9 | 3 |
| P023 | Corollary A.2 | 1 |
| P024 | Proposition A.3 | 4 |

在原仓根执行以下命令。固定版本为 Lean 4.36.0、Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。证明提交后两条命令均退出 0，完整构建 8,840 项通过。CI 脚本还核对真实依赖提交、运行双向接口证明，并对 11,303 个原仓声明递归检查公理。所得公理只有 `propext`、`Classical.choice`、`Quot.sound`。

```sh
lake build
bash tools/lean_ci.sh
```

受检输入清单 SHA-256 为 `f7e6c4fdfc2b5cfeabbb5b703ae9a3835ee6e3d5e4cecdda9885f6680187e814`，原始公理日志 `.ci/axioms.txt` 的 SHA-256 为 `d19875f577eb6c27be2c6e004fcad7958c9e5e151798469e91643a41782ea375`。输入清单逐文件写入“SHA-256、两个空格、仓内路径、换行”。其输入按 Python `Path` 排序，包括 `Carleman/**/*.lean`、`Carleman.lean`、`lean-toolchain`、`lakefile.toml`、`lake-manifest.json`、`tools/CheckAxioms.lean`、`tools/CheckFiniteInterfaces.lean`、`tools/lean_ci.sh`、`tools/validate_lean_project.py`。已与证明提交中的全部 1,165 个相应 blob 核对。
