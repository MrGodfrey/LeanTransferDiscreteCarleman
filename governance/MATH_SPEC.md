# 数学规格与桥接接口

依据 `paper/main.tex` / `paper/paper.pdf`（原 PDF 44 页，哈希见 `paper/SOURCE_MANIFEST.md`）。允许保留原始版本与清晰差异的论文修正、等价重述和证明路线调整，并同步本规格与覆盖映射；实质弱化最终结论或增加限制按 PROJECT_OPERATIONS 交用户决定。以下是实现规格与核对点，不是对全文数学正确性的重新审定。

## 原文目标

Theorem 2.1（`thm:main`，PDF p.10）保留 (A1)–(A4)、(N1)–(N5)、`eq:weightcoverage`、`eq:error-scales`、`eq:transfer-defects`、`eq:transfer-state-defect`。结论为 `eq:finalCE` 的载荷版本与由右逆推出的 `eq:rawCE` 残差版本。对所有允许的周期离散状态和两种方向成立，不能增添低频/频率截断或固定网格的限制。

固定结构数据及假设界以后，先选统一常数和阈值，再对所有允许的 T、h、δt、权函数与状态成立。统一性包括 T（TeX 330、387 行），不能为每个 T 任意另选常数；显式允许的参数依赖单独记录。

`X_h` 有限维；载荷空间 `𝔉_h` 仅要求原文范数空间条件，控制空间 `U_h` 不必有限维。`eq:massinterface`、`eq:transfer-compositions` 定义 R、J、Q=RJ、G=JR；不假定 Q 为投影或 G 为恒等。各映射独立于时间（pp.8–9，TeX 392–406）。

周期差分为 `D_+ zⁿ=(zⁿ-zⁿ⁻¹)/δt`，`D_- zⁿ=(zⁿ-zⁿ⁺¹)/δt`，伴随为 `D_+* = D_-`（p.10，TeX 495–500）。不能把 D_- 写成相反符号。共享模块统一 N>0、δt>0、T=Nδt、周期索引和加权 ℓ² 定义。

C001 共享接口位于 `Carleman/Periodic/TimeGrid.lean` 与 `SummationByParts.lean`：`TimeGrid` 存储 `N>0`、`δt>0`，`period=N*δt`，`Index=Fin N`，全部状态为 `Index → H`；`next/prev` 是互逆的模 N 移位。原文 TeX 477 使用 N≥2，本辅助恒等式对所有 N>0 成立。`dPlus/dMinus` 用实数逆的数乘表达向量除以 δt，`pairing=δt*∑ inner ℝ`。`pairing_dPlus/pairing_dMinus` 对任意实内积空间成立，因而包含原文的有限维实 X_h 及实 Hilbert 空间，无完备性或有限维限制。T001 当时仅建立时间步长加权配对；空间权 σ、相应加权范数与延拓已由 T002–T004 的后续共享模块接续。该辅助结果不清偿 B1–B5，不计 Section 5 或 Theorem 2.1 完成。

Corollary 2.2（`cor:general-scales`、`eq:scalerule`，p.11）中 α_x、α_t 的 minimum **略去分母为零的比值**。用非零条件筛选的有限集合或等价分支表达；不能沿用 Lean 实数除零等于零的默认值。Corollary 2.3（`cor:scales`）保留热算子参数与 4/5、2/5 指数。

## M2：有限、明确的桥接前提包

M2 连接真实空间、算子、权函数和范数，覆盖 Section 5 的 `eq:transfer-load` 至 `eq:transfer-absorption`（pp.19–20）。暂用前提逐项登记，后续证明后才消去：

| 接口 | 所需数学内容 | 后续来源 |
| --- | --- | --- |
| B1 冻结连续辅助解 | 对辅助载荷有满足周期端点的解 U，具备应用 (A4) 和误差估计的正规性，常数统一 | Lemma 3.4 `lem:frozen`；Lemma 3.1 `lem:graph` |
| B2 离散对应 | T002 已证明所选 transfer load 的存在唯一离散解就是 z：`existsUnique_auxiliary_dPlus/dMinus`；只用原文 R 单射、A_h 非负、μ_n>0、普通函数相容 JL=Γ 和状态方程；不假定 Γ 线性 | `Carleman/Transfer/Load.lean`；这不替代任意连续载荷的 B1 |
| B3 权与延拓比较 | 节点权、连续权、分片延拓和冻结移位的统一比较，足以连接真实载荷、状态、观测和误差范数 | Lemma 3.2 `lem:cell`、`eq:cellbounds`、`eq:cellwise-extension` |
| B4 权族误差估计 | 所需每个权的统一能量/L² 误差，ε_E=a_E+η_A+√δt、ε_0=a_0+a_E²+η_A+δt | Theorem 3.5 `thm:timeerror`、Lemma 4.1 `lem:spatialEuler`、Theorem 4.2 `thm:combined` |
| B5 统一吸收 | 比较与误差组合产生统一 C；先固定 C 再取 c_* 使 C c_*≤1/2，并推出两种残差版本 | Section 5 `eq:transfer-comparison`、`eq:transfer-absorption` 及共享实数吸收引理 |

B4 的能量权为正指数时 `q^((c_j-2(m-j))/2) θ`，否则 θ；L² 权包括 `q^(c0/2)θ`、`q^(o/2)θ`、`q^(2m)θ`，须由 `eq:weightcoverage` 覆盖。冻结移位和误差项不能另用未经匹配的抽象标量代替。

该表是需要逐项关闭的接口清单，不要求把 B5 整个结论直接当作假设。已在 M2 证明的接口从额外前提中移除；真正暂用的条款完整登记在 `extra_hypotheses`，写明量词/常数和预期消去目标。B2 可用等价证明架构，不机械复制原文唯一性步骤。单独实数吸收引理只算 AUXILIARY；直接假设最终离散估计不算 M2。

## 分层成果与模块复用

- 条件性 Section 5：`scope=CONDITIONAL`，逐项列出上述尚未证明的桥接条款；即使核对完成也不计入原文目标完成。
- 原始 Theorem 2.1：`scope=PAPER`，只保留原文前提，消去新增桥接前提；(A1)–(A4)、(N1)–(N5) 不属于额外前提。
- 具体应用：验证热方程/格式满足抽象前提。Proposition A.3 是应用层依赖，并非抽象 Theorem 2.1 要无条件证明 (A4)。

共享周期序列、加权范数、R/J/Q/G 和误差接口放在独立 Lean 模块；改变接口时同 PR 更新调用者与规格。首轮先完成书面规格、基础对象和小证明，完整主定理类型随接口建立逐步落实。

Section 3 保留 L² 的 δt 阶和能量 √δt 阶；Section 4 保留 a_E+η_A 与 a_0+a_E²+η_A。后续覆盖全部结果见 `PAPER_COVERAGE.md`；附录的证明位置映射到对应结果，避免重复计数。

## T002：重构代数与辅助载荷的实现边界

- `TimeGrid.map` 复用 mathlib `LinearMap.compLeft`；`dPlus_map/dMinus_map` 对任何实向量空间、任意节点状态成立，直接使用 T001 的 `TimeGrid/dPlus/dMinus`。
- `Reconstruction V X` 以 `V : Submodule ℝ H` 表示线性 conforming 子空间，`R : X →ₗ[ℝ] V`、`J : H →ₗ[ℝ] X` 及原文 `mass_adjoint` 为数据。`RH`、`QH` 仅显式加入 V→H 嵌入，保留 `Q=RJ : H→V`、`G=J(RH) : X→X`。V 的能量范数/拓扑未在此层声明，后续不得拿其 H 诱导范数冒充能量范数。
- `Reconstruction.ofLinearMap` 在原文有限维 X、Hilbert H 下，仅从 R 构造 mathlib 的实际有界伴随 J；`existsUnique_mass_adjoint` 证明原文质量伴随存在唯一。H 和 V 均未限有限维，未加入 R 正交性。一般代数接口保留较弱假设，构造入口负责提供其质量等式。
- `inner_G`、`G_symmetric/G_nonneg/G_positive`、`inner_QH`、`QH_symmetric/QH_nonneg`、`J_unique` 及组合等式由质量伴随推得。`G_positive` 单独使用 (N1) 的 R 单射；未假设 Q 投影、G 恒等，未加入有限维、完备或频率限制。
- `LoadInterface` 的 Γ、lift 和 right inverse 均为普通函数：TeX 392 仅称 load map，N2（TeX 437–443）只给出相容、右逆和范数界，未假定它们线性。本层不要求载荷类型具有代数结构；原文实范数载荷空间的假设留给分析层。`transferLoad` 是真实 H 值节点载荷 `L f + μ RH z`，μ 可逐节点变化。能量恒等式给出两种差分的非负配对，进而证明移位离散唯一性和选定载荷的 `∃! u_h, ...`，直接关闭 B2 的该用途。
- `extensionPlus/Minus` 用原有 Fin N 节点的整数转换及 ceil/floor 实现论文 `(t_{n-1},t_n]` / `[t_n,t_{n+1})`；单元取值与 0/T 端点已证明。
- `residualPlus/Minus_eq` 在 `D : Submodule ℝ H` 的域上取 `A : D →ₗ[ℝ] H`，对给定 H 值时间导数 `dU`，从冻结方程推出 `ε dU + A U = bar(L f) - bar(μ)(U-R bar(z))`。filter 版本保留几乎处处等式，未改成处处 PDE 假设。dU 与真实 Sobolev 弱导数的识别、连续解存在/正则性以及原文 μ=(Lq)^(2m) 的权族分析仍属 B1/B3/B4。当前 `U : ℝ→D(A)` 是代数用代表：B1 必须提供或转移几乎处处 D(A) 值代表，并保持真实 H 值 Sobolev 弱导数及端点迹；不能据此假设原 Sobolev 解每个时刻都属于 D(A)。

C002 是重构代数接口，C003 是上述载荷/残差消去及所选载荷的离散对应，二者均为 AUXILIARY。它们不等于完整 Section 5：T003 已完成并验收条件性 M2，B5 在该真实范数框架内关闭；B1/B3/B4 仍是原始定理的剩余义务；T004 后原文覆盖计数为 1/26（Lemma 3.2）。

## T003 的条件性接口与未清偿清单

`Carleman.conditional_transfer_uniform` 在 `TransferBridges` 前提下给出载荷与右逆残差两版。
先固定阶数/指数 `a` 和共同界 `K≥1`，再选
`C₀=2K+4K²+4K³`、`C=C₀(1+2(m+3)K⁴)`、`c_*=1/(2C)`；最终两版共用 `4CK`。
随后才量化任意 `TimeGrid`、时间权、重构/载荷/观测映射及所有状态。常数公式不含 T、δt、h、qmax、方向或状态。
这只证明条件性 Section 5，不给原始 Theorem 2.1 增加前提或标记原文完成。

### 真实对象与原文对应

- `TimeGrid.weightedSq p z = δt ∑ₙ(pₙ(zₙ))²`；`weightedNorm_sq` 证明平方根对应。
  `powerSq q b p z` 是同一有限和插入 `qₙ^b`，`powerSq_eq_weightedSq` 证明它恰为
  `qₙ^(b/2) • zₙ` 的加权平方范数，未引入替代能量标量。
- `timeSq` 是 `(0,T)` 上实际 Lebesgue/Bochner 积分 `∫q(t)^b p_t(u(t))²`。
  所有解释为 L² 范数的轨迹、误差、图范数项在桥接包中显式要求积分有限。
- `TransferGeometry` 的 state/load/control/space 是具有确定性的实半范数族，故逐时是真范数；
  observation/derivative/gradient 为允许核的半范数族。它们分别承载论文的离散加权范数、
  `‖θv‖_H`、`‖θv‖_{ω₀}`、`‖θ𝒟_jv‖`、`‖θD^kv‖`；`gradient_zero` 和
  `observation_le` 明确零阶/限制关系。T003 当时未构造 Ω 上的 Sobolev 空间、
  具体微分表达式或乘法算子 `exp(qρ)`；T004 已构造真实 L² 权乘法及区域观测，详见下节。
  Sobolev/微分表达式及整份桥接包的实例化仍是原始定理接入义务。此范数接口不以“名称”推断任何解析估计。
- `nodeEnergy` 正是 X 加权零阶项加上重构 R 后的各阶表达式；`loadSq`、`observationSq`
  使用实际 f、B* z。B* 为提供的线性观测映射，应用时取原文控制算子的伴随，不要求控制空间有限维。
- `frozenShift = (L qₙ)^(2m)`，连续延拓复用原来的 ceil/floor 两种半开单元。
  `error = domainValue(U) − R(z̄)` 取值 V；H 值代表与原始 U 几乎处处相等。

### 尚未证明的前提（完整有限包）

1. **B1 / `TransferBridges.solutions` 的存在部分**：每个方向、每个满足原状态方程的 (z,f)，
   对辅助载荷提供 `PeriodicWeakTrajectory` 和 frozen 方程。H 是完备实内积空间；value 和 derivative
   在 H 中属于 L²，value 在 `[0,T]` 连续，0/T 迹相等；对每个支撑紧含 `(0,T)` 的光滑实测试函数，
   `∫φ' U = −∫φ U'`，因此导数不是任意命名函数。仅要求 value 几乎处处属于 D(A)，
   并要求 A 作用于域代表后属于 H 值 L²。域代表在异常集填零；已证明其 H 值 a.e. 相等、L² 和弱导数转移。
   端点迹始终属于原连续 H 代表，**没有假设或声称其每个时刻在 D(A)**。
   `ComparisonBridge.frozen` 保持 a.e. 方程。存在与图估计待 Lemmas 3.1/3.4。
2. **B3 / `ComparisonBridge`**：节点 X 零阶范数到连续重构范数、逐 j 节点导数项到其实际分片延拓积分、
   延拓 lift 的载荷界、连续重构观测到 B* z 的界，以及这些项/连续解/误差/残差的加权积分有限性。
   `ErrorBridge.shift` 另列冻结 μ 的实际乘积误差到 `q^(2m)θe` 的界。
   T003 当时尚待从 N1/N2/N5 与 Lemma 3.2 导出共同 K；T004 已证明时间及移位部分并提供字段构造器，剩余空间实例详见下节；未把 `eq:transfer-comparison` 当作前提。
3. **B4-order / `ErrorBridge.order`**：对真实 e 和每个 j，`‖q^(c_j/2)θ𝒟_j e‖²`
   受相应完整 `graphSq` 控制。此处原文使用“阶数至多 j、系数有界”；T003 当时尚待实例化；T005 已在真实弱 Sobolev 实例中证明该阶数条款，详见后节。
4. **B4 / `ErrorBridge.energy,l2,finite_energy,finite_l2`**：在已推导的辅助离散方程下，
   能量族取 `σ_j=q^(max(0,c_j−2(m−j))/2)θ`，L² 族逐一取
   `q^(c₀/2)θ`、`q^(o/2)θ`、`q^(2m)θ`，误差严格使用
   `ε_E=a_E+η_A+√δt` 与 `ε₀=a₀+a_E²+η_A+δt`。
   图范数为 k=0,…,m 的真实积分平方和。所有所用项要求有限。
   权覆盖定理已证明，并在这三个估计调用中传递覆盖证明；误差估计本身待 Theorem 4.2。

`ComparisonBridge.carleman` 是原文 (A4) 对所选真实弱解的实例；重构和 lift 的逐节点平方界、
右逆 ΓI=id 及其逐节点界来自原文 N1/N2，不是新的数学定理或未经证明的公理。
共同 K 必须在整个允许参数族上固定；目前未从 A1–A4/N1–N5 和 δ_x/δ_time/η_* 条件构造上述包，
也未证明这些阈值存在。这一构造是 M3/M4→原始 Theorem 2.1 的明确剩余义务。

### 已消去的桥接条款

- **B2**：`Orientation.state_solves_shifted` 直接重用已合并的双方向载荷等式，
  在 ErrorBridge 两种误差证明中实际供给辅助离散方程，不重复假设唯一性/状态对应。
- **B5**：`ComparisonBridge.comparison` 推出真实范数比较；`ErrorBridge.total_bound` 汇总准确权族；
  `LoadInterface.transferLoad_powerSq_le` 由 N1/N2、真实 μ 和同一 q 的节点值推导载荷与状态损失。
  `conditional_transfer_defect/load` 推出原文 Λ_f/Λ_z 及吸收，`TransferBridges.residual_estimate`
  使用普通函数右逆得到全状态残差版，`conditional_transfer_uniform` 证明常数先于所有时间网格选择。
  d_* 的最大值、b_*、负指数的 max{1,·}、Γ 的普通函数类型及两方向符号均未改变。

## T004：原文 Lemma 3.2 与具体 L² 单元比较

原稿未修改（`paper/main.tex` SHA256 仍为 `492d3a5ece01681b2440b1481e75937a1daa7214d0e582901566b1a144555cef`）。
C020/P005 的 Lemma 3.2 全七项已由父监督者独立验收；C021 为已核对的辅助成果。PR7 合并 main `3dff0be3a1eaecbbfeb153e55219b9019bd1549b`，同 SHA main CI39033650091 实际通过，原文计数 1/26。

### 权类、量词和全部单元结论

`TimeWeightRegularity w g β` 记录闭区间 `[0,T]` 内真实 `HasDerivWithinAt q q'`、
`|q'|≤βq²` 和 `q(0)=q(T)`。`ofContDiffOn` 从原文 `C²([0,T])` 的一阶导数界构造它；
原文 q_c≥1、q'' 界、首二阶导数端点匹配和 δt≤1 对本引理不是必需，未增加全实轴 C¹ 条件。
给定原文的周期延拓时，`CellEstimates.global_cell_bounds` 使用 `Function.Periodic q T`
将结论搬到所有实数时间。此周期性来自原文的延拓约定，不能从只有端点相等的任意 TimeWeight 擅自推断。
`Orientation.extension_periodic` 已证明任意节点序列的 ceil/floor 延拓在整条实轴上周期。

固定 m≥1、β>0、τ_*≥0 和空间界 R≥0，先选
`δ=1/(1+2β+4β(τ_*+R))`，再选
`C=max 3 (max (2β) (max (8β(τ_*+R)) (max (32β(τ_*+R)) (2(2m)2^(2m−1)β))))`。
`cell_estimates_uniform` 随后才量化任意 q、T=Nδt、N>0、δt 和相应正则性数据。
`CellEstimates` 包含：

1. 任意两个相距至多 δt 的闭区间时间点之间 q 和 σ 的双向比较，因而覆盖每个单元的两个端点；
2. 两种实际冻结延拓的 q 相对误差 `Cδt q_n` 和 σ 相对误差 `Cδt q_n²`；
3. 对所有 L≥1，实际 `bar μ` 与 `(Lq(t))^(2m)` 的差为 `CL^(2m)δt q(t)^(2m+1)`；
4. 原方向 `H_n=(σ_n/σ_(n−1)−1)/δt` 的点态界及 `weight_quotient_essSup` 的真正 essential-supremum 界；
5. 所有循环节点（包括末节点到 0）的 `|μ_(n+1)−μ_n|≤CL^(2m)δt q_n^(2m+1)`。

`allowedWeight τ r t=q(t)^τ exp(r q(t))`；取 r=ρ(x) 和 r=−ρ(x) 分别覆盖 θ 与 θ⁻¹。
`SpatialProfile.neg` 使用相同 R，`multiplier_neg_value` 明确给出 θ⁻¹，而不是默认 σ 只有一种符号。
C 和 δ 不依赖 T、L、qmax、网格、方向或状态；空间依赖仅通过固定的 R，指数依赖是固定结构数据。

### 实际空间、时间和节点范数

- `BoundedMultiplier.map` 作用于 mathlib 的 a.e. 等价类 `Lp E 2 ν`，证明乘法后 MemLp、线性和范数界；
  从不宣称任意代表的逐点等式。`seminorm_sq_integral` 是实际 `∫|σ|²‖u‖²`；密度可积已证明。
  ρ 有界可测构造 `SpatialProfile.multiplier`；空间正权 a.e. 非零给出确定性。
  原文光滑有界空间 profile 可使用其有界可测数据；Sobolev 微分算子本身没有因此自动构造。
- `observation_sq_integral` 在同一 L² 空间中用区域 indicator 实现 `∫_ω |σ|²‖u‖²`，
  并证明观测半范数 ≤ 全空间范数。它不把观测换成不相关的标量。
- `integral_extensionPlus/Minus` 对现有 ceil/floor 延拓证明精确 `∫_0^T bar f=δt∑f_n`，
  正向末单元使用周期重编号；`integrable_frozen_density` 和 `timeSq_frozen_eq_powerSq` 同时证明有限性及冻结平方范数恒等式。
- `powerSq_timeSq_comparison` 在实际时间积分与节点有限和之间给出双向平方常数 9，并从可测性、
  单元比较和冻结密度有限性推出连续侧有限性；不再把这项可积性当作假设。
  只要求空间测度 SFinite（覆盖原文 Lebesgue 限制测度），不要求状态低频或控制空间有限维。

### 指数对应与接回 B3

平方密度 `q^a ‖q^τ θ u‖²` 精确等于 `‖q^(τ+a/2)θu‖²`。
原文能量使用 a=c₀,c_j，观测使用 a=o，lift 使用 a=0；冻结移位损失 a=4m。
图范数中的 a=`2(m−k)+b`（b 为已有能量族指数）也沿同一公式。
原文 `eq:weightcoverage` 用于 B4 的权族仍保持 T003 的 d_*/2、c₀/2、o/2、2m，未改动。

**这里不要求原文 τ_* 额外覆盖 c_j/2 或全部图范数指数。**
`powerSq_timeSq_uniform_bounded_exponents` 对固定 |τ|≤τ_*、|a|≤A 先取单元分析阈值
`cellThreshold β (τ_*+A/2) R`，随后量化全部 T/q/网格/方向/状态。
A 可在有限的上述指数集合上先取共同上界。扩大的是本单元计算的固定指数界，
不是 (N1)–(N5) 或局部化假设必须成立的权族；不暗中强化原文 `eq:weightcoverage`。

`Transfer/ConcreteNorms.lean` 直接给出原 `ComparisonBridge` 四种字段的构造：

| 声明 | 仍需提供的真实空间数据 | 推出的字段 |
| --- | --- | --- |
| `node_derivative_of_L2` | 具体线性场 J 与 p.derivative 的 L² 等式 | `node_derivative`（9）及 `finite_reconstructionD` |
| `node_state_of_L2` | 空间范数实例、N1 型逐节点重构下界 C | `node_state`（9C） |
| `lifted_load_of_L2` | 空间范数实例、N2 型逐节点 lift 界 C | `lifted_load`（9C），lift 仍为普通函数 |
| `observed_reconstruction_of_L2` | 观测场（可取区域截断）、N5 型逐节点观测界 C | `observed_reconstruction`（9C） |

`powerSq_timeSq_comparison_comp` 同时提供这些线性场的时间有限性；普通载荷先取真实序列 `lift(f_n)` 即可。
`frozenShift_timeSq_le` 对实际 `frozenShift=(Lq_n)^(2m)` 证明
`‖bar μ u‖²_(time,σ) ≤ (2L)^(4m) ‖q^(2m)σu‖²_(time)`，并从右侧有限性推出左侧有限性。
该常数只含先固定的 m,L，供共同 K 吸收；从而该实例的 `ErrorBridge.shift` 无须重复假设。

### T004 阶段后的未清偿边界（后续更新见 T005）

- B1：周期连续辅助解的存在、真实 H 值弱导数/图估计仍待 Lemmas 3.1/3.4；本阶段未把 a.e. D(A) 正规性加强为每时刻 D(A)。
- B2：保持已合并证明与实际调用；不重复假设。
- B3：时间单元、空间权乘法、真实观测截断和冻结移位上述部分已证明。对于任意抽象 TransferGeometry，
  仍必须给出实际空间/Sobolev 场、p.space/p.derivative/p.observation 的等式以及原文数值空间比较。
  未自动给所有抽象半范数族填充 ComparisonBridge，也未构造整份 TransferBridges。
- B4：连续/离散正则性、时间与空间误差估计及微分表达式的阶数界仍未证明；连续解/误差的所需加权有限性仍随这些估计处理。
- B5：保持已验收的条件性组合和吸收。本轮没有声称原始 Theorem 2.1 完成，原文 Lemma 3.2 已独立验收，计数 1/26。

## T005：权导数、真实弱 Sobolev 场与规范 transfer 几何

本阶段 C022 为 AUXILIARY，72 个新定理、110 个显式声明；原文完成数保持 1/26。
原文依据为 TeX 294–320、374、681–746、1348–1373，另核对 TeX 2675 的 `𝒟₁=∇`。
逐声明及全部边界见 `governance/reviews/T005.md`。

### 权导数与真实空间乘法

- `allowedWeight_spatial_derivatives_uniform` 使用实际 `iteratedFDerivWithin`：对固定紧集 S、
  `ContDiffOn n rho S` 及 `UniqueDiffOn ℝ S`，先取 C>0，再对所有 q≥1、任意实 tau、
  |eta|=1、j≤n、x∈S，证明 `‖D^j(q^tau exp(q eta rho))‖ ≤ C q^j q^tau exp(q eta rho)`。
  这里 D^j 为 Fréchet 多线性算子的算子范数。固定 rho 的有限阶界由紧性推导，
  不直接假设权导数结论。正反权及其倒数均覆盖，常数独立 T/qmax/tau/网格。
- `SpatialProfile.ofContinuousOn` 从固定紧域上的连续 rho 和 ν a.e. 支持于该域构造
  真正的 L² 权乘法；乘法函数与上式精确相同，不要求 rho 域外有界。
- `hasDerivWithinAt_logWeight/allowedWeight` 及 `derivWithin_logWeight_bound` 使用闭时间区间的
  实际导数。`SpatialProfile.logDerivative` 是 `∂t log sigma` 的真正 L² 乘法算子，
  `logDerivative_shift_le` 给出 `‖(∂t log sigma)v‖ ≤ β(|tau|+R)/L^(2m) ‖mu v‖`。
- `shift_derivative_ratio` 对实际 `mu=(Lq)^(2m)` 证明
  `|mu'|/mu² ≤ 2m beta / (L^(2m) qc^(2m−1))`，保留原 qc 依赖。
  原文 C²/q'' 假设对这些一阶时间结论不必使用，未增加时间每点 D(A) 假设。

这些是 Lemma 3.1 的依赖。原文 Lipschitz 域及 `C∞(closure Ω)` 的具体表示与上述 within
导数输入、Fréchet 张量与坐标高阶导数集合的表示、空间弱乘积法则/共轭图范数、
参数椭圆图估计、周期能量恒等式和存在论尚未全部建立，不能将 Lemma 3.1 标完成。

### 真正的弱 Sobolev 实现

`SpatialTest S` 包括所有全空间 C∞、紧支撑且支撑包含于 S 的实测试函数。
其本身及真实 Fréchet 方向导数均已证明属于 L²。
`IsWeakSpatialDerivative` 的 L² 内积式与实际积分式
`∫ (∂e phi)u = −∫ phi v` 等价。对开域及 a.e. 域内支持的测度证明弱导数唯一性；
`ν=volume.restrict Ω` 已实际复用构建，无新增的测试函数成员性前提。

`DerivativeFiber d k = EuclideanSpace ℝ (Sym (Fin d) k)`，每个多重指标出现一次。
`WeakSobolevJet` 由 0..m 阶真实 L² 集合和相邻阶弱导数关系构成线性空间；
零阶映射的单射性来自逐阶弱导数唯一性。
`sobolevSubspace` 是它在 H=L² 中的线性像；`sobolevJetEquiv` 和 `sobolevDerivative`
恢复唯一导数集合。零阶类及加权范数与原 H 类精确相等，无额外范数等价常数。
这不声称该子空间在 H 拓扑中闭或完备，也不把其 H 诱导范数冒充 H^m 能量拓扑。

`OperatorMultiplier` 用实际有界可测点态线性系数作用于向量值 L² 场。
标量 `ofCoefficients` 与向量 `ofVectorCoefficients` 从普通有界系数构造它，
后者的作用精确为 `sum_i v_i • a_i(x)`。`DifferentialExpression` 只求和 k≤j 的系数项，
其阶数由定义保证。`VectorCoefficient/vectorExpression` 保留梯度等向量值表达式。
最终 `sobolevGeometry` 允许每个 j 有不同实内积输出空间 Z_j；未限制所有 𝒟_j 为标量。

### B4-order 与 B3 的实际构造

`weighted_density_le` 由真实 L² 三角不等式、Cauchy–Schwarz 和 q≥1 推出有限阶表达式界。
`CarlemanExponents.order_exponent_le` 对所有 k≤j 证明
`c_j ≤ 2(m−k)+max(0,c_j−2(m−j))`（Lean j 编号为 j−1），保留原 clipped 能量权。
`sobolevGeometry_order` 直接得到原 `ErrorBridge.order` 的界，取
`K=1+sum_j sum_k coefficientBound(j,k)^2`；K 只依赖固定空间系数和阶数，
与 T/h/dt/q/qmax/方向/状态无关。右侧图项的可积性保持为 B4 `finite_energy` 的既有义务。
本积分比较不单凭非负积分不等式声称左侧可积；真实解/误差的时间加权有限性仍待解析正则性。

`sobolevGeometry` 在任意 conforming V≤sobolevSubspace 上构造 H、观测、每阶规范弱导数和
各 𝒟_j 的真实范数，离散 state/load/control 仍取原数值范数数据。
`conformingDerivative_weak/conformingExpression_ae` 明确真实弱导数和点态表达式，
无需再假设这些字段仅凭名称代表微分。
`sobolevGeometry_comparisons` 在单一
`dt*qmax² ≤ cellThreshold(beta, c0/2+o/2+sum_j c_j/2, rho.bound)` 下，同时给出
节点重构导数比较及其有限性、状态比较、普通 lift 的载荷比较和实际区域观测比较。
相应常数为 9、9C_N1、9C_N2、9C_N5，单元分析阈值先于 T/网格/权/状态，
且不扩大原 N1–N5 的允许权假设。所有周期离散状态和两种 Orientation 均保留。

### 阶段后尚未清偿

- B1：连续周期 shifted/frozen 解存在、真实 H 值 Sobolev 弱导数及图估计仍待；原 a.e. D(A)
  代表和 H 端点迹完全沿用 T003，未强化为每时刻 D(A)。
- B2、B5：已证明并复用，不重新假设。
- B3：T005 的规范 Sobolev 实例已导出各比较字段。实际数值空间必须满足原 N1/N2/N5
  的统一节点界；连续解/误差/残差的可积性、所有允许参数下的整份 ComparisonBridge/
  TransferBridges 尚待构造。任意自由给出的抽象 TransferGeometry 不自动满足这些识别。
- B4-order：在上述真实 Sobolev 实例中由有界系数阶数定理导出，不再是独立估计前提。
  通用条件性定理的 ErrorBridge.order 字段仍保留以兼容其它实现；调用该实例时由本定理填充。
- B4：Euler 适定与正则性、连续/离散时间空间误差、energy/l2/finite_energy/finite_l2、
  权族所需有限性及原阈值的统一选择仍待 Lemmas 3.1/3.3/3.4、Theorem 3.5、Section 4。
  不从本阶段辅助结果推断这些存在或误差估计。

## T006：真正图空间、时空加权有限性及桥接包实例

C023 为 AUXILIARY；12 个模块、73 个定理、92 个显式声明。原稿未修改，原文覆盖仍为 1/26。
完整逐声明边界见 `governance/reviews/T006.md`。本节更新 T005 中的未清偿项。

### 图空间与时间可测性

`weakJetSubmodule_isClosed` 将所有弱导数测试恒等式写成连续 L² 配对的闭等式，
证明有限乘积图范数中的 `WeakSobolevJet` 完备；同时证明此范数与各阶 L² 范数和等价。
不把其 H 线性像的 H 诱导范数当成 Sobolev 能量范数。
`truncate` 精确保留低阶场和零阶 H 类；`elliptic_bound_lower_order` 从原 A1 的 2m 阶界
推出 transfer 所需 m 阶界，无需另加低阶椭圆假设。原文通常 Sobolev 范数控制此有限乘积范数。

`memLp_domainSobolevJet_of_operator` 在 range(A) 上构造至真实图空间的有界逆，利用嵌入传递
强可测性，再用 A1 控制积分。因此 B1 已有的 `A U ∈ L²` 推出规范 jet 属于 Bochner L²。
不假设 A 满射、闭性或每时刻 D(A) 正规性。`PeriodicWeakTrajectory` 的 a.e. 域代表、H 弱导数和周期迹不变。
任意有限节点 jet 的两方向分片延拓属于 L²；相减得到实际 `U−R bar(z)` 的图空间 L²。

`continuous_expCLM` 证明 r→exp(rρ) 空间乘法在算子范数中连续，从而真实时变 L² 轨迹
乘 σ 后强可测。`memLp_map`、`timeSquareIntegrable_of_memLp` 及表达式/导数场定理先证明
平方可积性，再使用积分；`timeSq_eq_norm_toLp_sq`、`timeNorm_eq_norm_toLp` 识别为真正
L²(0,T;L²(Ω)) 类的范数。没有从 totalized 积分比较倒推可积性。
qmax 和任意冻结序列幅值只用于有限性，不用作统一估计常数。

### 实际 ComparisonBridge / ErrorBridge

`sobolevGeometry_comparisonBridge` 现在构造整份真实 B3 桥接包，包括全部 12 项有限性字段。
输入为原 A1(2m)、真实 B1 frozen 解、原 A4 以及 N1/N2/N5 的逐节点界；
单一时间阈值沿用 T005，K 统一控制 9、9C_N1、9C_N2、9C_N5。
观测仍为同一空间的区域截断，微分表达式仍有依赖 j 的向量输出，lift/Γ 仍为普通函数。
所有方向、所有离散状态都包括，未把最终离散 Carleman 估计作为输入。

`sobolevGeometry_errorBridge` 构造 ErrorBridge 的 order、shift、finite_l2、finite_energy。
它从原 A1(2m) 和 B1 正则性推出所有实际误差的加权有限性，继而调用已证明的有界系数阶数界
和冻结 μ 比较。只留下能量、L² 两项实质误差估计；使用原真实误差、原 ε_E/ε₀、
能量指数 max(0,c_j−2(m−j))，以及 c₀/o/4m 三个 L² 指数。
误差估计仍以实际辅助离散方程为条件，后续 ErrorBridge.total_bound 用已证明 B2 供给该条件。
K 同时支配 `differentialFamilyBound` 与 `(2L)^(4m)`；这些常数只依赖先固定的结构数据。
应用原 `conditional_transfer_uniform` 时共同 K 仍须在所有 T/网格/权/方向/状态之前选择。

### Lemma 3.1 的新增依赖

`coordinateDerivative_cons` 将 Fréchet 张量坐标评估识别为真正重复坐标导数；
`coordinateVector_represents` 保证每个多重指标一次。
`allowedWeight_coordinate_derivatives_uniform` 将既有张量界转为真实 Euclidean 坐标集合界，
仅增加固定维数/阶数因子，C 先于 q/τ/正反符号/阶数选择。
原 Lipschitz 域与 C∞(closure Ω) 到 compact/UniqueDiffOn 输入的接入尚未证明。

`IsWeakSpatialDerivative.mul` 通过真正紧支撑光滑测试函数证明弱空间乘积法则。
权只需在开域内光滑；测试支撑在域内保证乘积全局光滑。
`weak_derivative_weighted` 专用于原指数乘法，得到 d(σu)=σdu+q(dρ)σu，
固定 profile 的方向导数界明确作为输入；负 profile/负指数适用于逆权。
本阶段只完成一阶空间弱公式，未声称完成所有高阶弱 Leibniz 或时间弱共轭公式。

`logDerivative_spacetime_le` 证明实际 Bochner L² 扰动界
`‖(∂t log σ)u‖ ≤ β(|τ|+R)/L^(2m) ‖μu‖`，m≥1、L>0。
导数先在 (0,T) a.e. 识别为真正 deriv q，再证明强可测、平方可积后比较范数。
常数独立 T/qmax/mesh；这已超出固定时刻界，但不声称产品测度 L² 的等距同构已构造。

### 本阶段后的精确剩余义务

- B1：原 Lemmas 3.1/3.4 的连续周期 shifted/frozen 解存在、参数椭圆图估计、周期能量恒等式；
  高阶弱乘积/共轭与时间弱乘积、算子域闭性及稠密核/逼近识别仍待。
- B2/B5：已证明且继续复用，不重新假设。
- B3：在规范 Sobolev 实例、原 A1/A4 与 N1/N2/N5 和已存在 B1 解下整份构造完成；
  不再单独假设有限性。具体数值方案仍须满足原统一节点界，原抽象自由 TransferGeometry 不自动拥有这些识别。
- B4：order、shift、finite_energy、finite_l2 在此实例中均已消去；剩下真实能量与 L² 误差估计，
  包括 Euler 适定/时间与空间误差、原权族覆盖与统一阈值的完整应用。
- 完整 `TransferBridges` 仍需 B1 每个载荷的存在量词和 B4 两项估计，不能从本构造推断原始 Theorem 2.1。

## T007：原 form 的关联算子与周期 Euler 适定

C024 为 AUXILIARY：12 模块、66 定理、104 显式声明，完整逐项清单见 `reviews/T007.md`。
本阶段改变证明路线，直接在有限个原无限维能量空间的 Hilbert 直积上用 Lax–Milgram；
不需要先构造无界谱分解或预设周期解。原稿及最终结论未改，原文计数仍 1/26。

`SobolevHilbert` 的范数平方恰为每阶实际弱导数 L² 范数平方和，且与既有弱 jet 图拓扑
连续线性等价。`conformingHilbert` 的零阶嵌入范围严格等于原 V；原 V 在 Sobolev 拓扑闭
给出能量空间完备，原 H 稠密性给出稠密嵌入。没有将 V 的 H 诱导范数冒充能量范数。
`conformingCoerciveForm` 接入原连续有界对称 coercive form；`IsAssociated` 是原 A 的完整
变分域/作用定义。`domain_eq` 和 `operator_eq` 证明既有 D/A 与构造完全一致。

由 A1 推出每个 r≥0 的 (A+r) 逆、真正 H×H 图闭性及 D 在 H 稠密。
`existsUnique_periodicEuler` / `conformingEuler_existsUnique` 对任意非负节点 μ、任意实际 H
节点载荷、所有网格和两个方向证明整个周期 Euler 存在唯一；无空间有限维或低频限制。

`euler_energy_identity` 证明原周期能量恒等式的 form 写法：A 半阶能量项写为
Σa(Δu,Δu)=dt²Σa(Du,Du)，按原 A1 等于对应 A^(1/2) 能量，不额外构造分数幂算子。
移位缺陷为 −Σ(μ(τ⁻¹i)−μ(i))‖uᵢ‖²，τ 分别为 prev/next。
直接反向使用已证单元分析得两方向同常数的 μ=(Lq)²ᵐ 增量界，并消去半吸收前提。
令 S=2·(2m)·2^(2m−1)·β，L≥max(1,2S)，dt·qmax²≤cellThreshold(β,0,0)，
`euler_unweighted_graph` 得到真实 dt 加权离散范数
‖D±u‖+‖Au‖+‖μu‖≤3‖D±u+Au+μu‖。
`periodicEuler_wellposed` 同时给出实际唯一解与 prescribed 载荷范数界。
这些阈值/常数先于 T、网格、权、方向、载荷、状态；qmax 没有进入图估计常数。
原 A1 椭圆界进一步给出实际每阶未缩放弱导数序列的 L² 范数和界。

### 更新后的未清偿义务

- B1：连续周期 shifted/frozen 解存在、真正 H 时间弱导数与周期迹构造、连续周期能量、
  参数 Sobolev 图估计仍待。关联算子的图闭性和定义域稠密已证明，光滑稠密核未证明。
  `PeriodicWeakTrajectory` 的 a.e. 域代表没有改成每时刻域正规性。
- Lemma 3.1 / 3.3：原 Lipschitz 域上的参数插值与 smooth-closure 接入、高阶弱乘积/共轭、
  时间弱乘积及允许权族统一加权估计仍待。上述未缩放导数界不含 (Lq)^(2m−j)，
  不声称完成 eq:euler-unweighted-graph 或完整加权 Lemma 3.3。
- B2/B5 已证明；B3 在规范 Sobolev 实例和已存在 B1 下沿用 T006 完整构造。
- B4：Euler 存在和未加权算子估计已导出；原实际能量/L²时间及空间误差、允许权族的
  加权正则性和统一阈值组合仍待。order/shift/finite_energy/finite_l2 沿用 T006。
- 完整 TransferBridges 的 B1 存在量词和 B4 两项误差没有被本阶段结果替代；原 Theorem 2.1
  仍未完成，无新增最终离散估计假设。

## T008：真实周期弱图空间与构造性时间频率依赖

C025 为 AUXILIARY：13 模块、70 定理、114 显式声明，逐项核对见 `reviews/T008.md`。
原稿、所有原文目标和原文计数 1/26 不变。

`PeriodicGraph` 是 C([0,T],H)×L²(0,T;H)×L²(0,T;H) 中的闭子空间；三个条件分别是
真正 H 分布弱导数、a.e. 原算子图、端点迹相等。`IsWeakTimeClass.iff_weakDerivative`
证明所有 L² 测试与原 Bochner 恒等式等价，向量分布测试给出导数唯一性。
实际已证 resolvent R=(A+1)⁻¹ 将 a.e. 图条件识别为 R(Au+u)=u 的 L² 闭等式。
`toTrajectory` 和 `toPeriodicGraph` 双向连接原 B1 接口，保持 [0,T] 全部 H 值及 a.e. du/Au；
没有额外假设每时刻 D(A) 正则性。完整图空间在 C×L²×L² 范数完备。
`evolution_eq_iff` 对任意有界可测 μ 及两方向精确识别 ±du+Au+μu，含原半开单元冻结乘法。
强图极限保持方程；本结论不包含极限存在或演化映射满射。

任意 r≥0、ω∈ℝ、f/k∈H，原 coercive form 在 V×V 的真实 Hilbert 范数上经
Lax–Milgram 给出唯一 x/y∈D，满足 Ax+r x+ω y=f、Ay+r y−ω x=k。
由原 A 对称性证明精确频率能量及
‖Ax‖²+‖Ay‖²+(r²+ω²)(‖x‖²+‖y‖²)≤‖f‖²+‖k‖²，常数独立 T/r/ω。
`frequencyTrajectory` 以 ω=2πn/T、耦合频率 s.sign·ω 构造原弱轨道并验证实际时间方程。
`exists_finite_harmonic` 对任意有限整数频率集和 H 系数构造连续周期弱解；原 D/A 经完整 A1
变分定义接入。有限时间频率是此辅助结论的明确范围，不替代原任意 L² 载荷目标。

`EulerTimeEmbedding` 真实复用已构造 Euler 解；原双向分片常数延拓属于 Bochner L²，
其范数平方严格等于 dt·Σ‖uᵢ‖²。状态与 Au 延拓位于真实时间算子图，
μ=(Lq)²ᵐ 的延拓差分/Au/μu 范数和≤3·载荷延拓范数，使用 T007 原统一阈值。
延拓差分尚未识别成某个分片仿射重构的真实弱导数，更不是分片常数状态的弱导数。

### 继续未清偿的义务

1. 原 B1 任意载荷连续存在：向量值有限谐波密度、时间积分图界及 C([0,T],H) 解收敛；
   或 Euler 单元平均/仿射重构、真实弱导数、紧性/极限。已给出闭性不等于这些极限存在。
2. 原 μ(t)/冻结 μ 的连续周期能量与 T 统一图估计、参数 Sobolev 插值、时间弱乘积、
   高阶弱共轭和完整允许权族估计仍待。连续乘法范数依赖系数大小不能用来冒领这些统一界。
3. B2/B5 已证明；规范 B3 和 B4 的 order/shift/finite 条款继续复用。B4 实际 energy/l2
   时空误差及原统一阈值组合仍待，完整 Lemma3.3 和原 Theorem2.1 未完成。

## T009：任意真实 L² 载荷连续周期存在与一般弱解唯一性

C026 为 AUXILIARY：18 模块、81 定理、94 显式声明，逐项核对见 `reviews/T009.md`。
原文目标及原稿不改，完成数仍 1/26。采用原 form 的频率求解加闭值域证明路线，
没有新增密度、图界、H¹→C 连续性或目标连续解存在假设。

原 Bochner 弱时间导数先推出闭周期所有迹点的 FTC、绝对连续、a.e. 强 H 导数及能量恒等式。
其中 H¹→C 估计为 ‖u‖C≤T^(−1/2)‖u‖L²+T^(1/2)‖du‖L²；该 T 依赖只用于图拓扑构造。
真实 H 值有限谐波在原未归一化时间 Bochner L² 中稠密，未假设 H 可分。
C¹ 原算子图近似核的时间积分估计为 ‖du‖²+‖Au‖²+r²‖u‖²≤‖F‖² (r≥0)，
并有原 form 给出的 α>0、(α+r)‖u‖≤‖F‖。由完整 C×L²×L² 范数控制得闭值域，再由
实际谐波密度得每个任意 L² 载荷的连续周期解。一般弱能量先证明全部弱解唯一性，
因此近似核在整个周期图空间稠密，du/Au 交叉项为零及上述图界传递给所有弱轨道。
不把“极限保留方程”当成“极限存在”。

对任意有界可测非负 μ，令 R 为其有限界，实际常数求解器的状态算子给出收缩
R/(α+R)<1，从而 `existsUnique_variable_periodic` 构造任意 L² 载荷唯一解。
`IsAssociated` 完整变分域/作用等价将存在和一般弱唯一性转回原 D/A。
最终轨迹仍只要求 a.e. D(A) 值代表、真实 H 弱导数及周期 H 迹；每时刻图值 C¹ 仅是稠密核的性质。
原 Section5 的 `transferLoad g μ f z` 经真实半开单元延拓直接接入
`LoadInterface.exists_frozen_transfer_trajectory`，全离散状态、普通函数 Γ/lift、F 无结构限制。

原 μ=(Lq)^(2m) 的 AC 性由原权类证明，其导数比精确为
δμ=2mβ/(L^(2m)qc^(2m−1))。实际变系数周期能量给出
‖du‖²+‖Au‖²+(1−δμ)‖μu‖²≤‖F‖²，δμ≤1/2时三项和≤2‖F‖²。
冻结系数仅可测，使用已证 Lemma3.2 单元比较及真实乘法扰动，不对其使用经典导数。
β dt qmax²≤1/2、2(2m)2^(2m−1)β dt qmax²≤1/4 时，冻结三项平方和≤16‖F‖²。
`frozen_periodic_uniform` 实际构造 L₀=max(1,4mβ) 和
δ=1/(1+2β+4·[2(2m)2^(2m−1)β])，在原 q≥1 下先于 T、网格、q、两种独立方向及载荷取定，
L≥L₀、dt qmax²≤δ 即给出唯一解和该常数16图界。

### 更新后的未清偿义务

1. B1 的任意载荷连续存在、一般弱解唯一性、真实弱正规性和周期迹已清偿；
   原 A1 接入使用已证明的完整关联等价。A4 连续 Carleman 估计仍是原假设。
2. Lemma3.1 的空间参数 Sobolev 插值 `eq:parametergraph`、高阶弱乘积与共轭、
   完整 σ 与 (Lq)^(2m−j) 图估计、formbound/coercive 任意 margin 仍待。
   本阶段 Au/μu/du 图范数不能冒充这些空间导数和允许权族范数。完整 Lemmas3.1/3.3/3.4 未完成。
3. B2/B5 继续复用；规范 B3 的所有比较和有限性继续复用，现可输入本阶段构造的真实 B1 解。
   B4 的 order/shift/finite 条款已证；实际 energy/l2 时间与空间误差、统一阈值组合仍待。
   `TransferBridges` 的剩余实质误差未消去，原 Theorem2.1 仍未完成。

## T010：全阶弱空间乘积、双向加权共轭与原移位 form

C027 为 AUXILIARY，14模块/67定理/85显式声明；逐项核对和表示边界见 `reviews/T010.md`。
完整 Lemmas3.1/3.3/3.4 未完成；原稿/原目标不改，原文计数仍1/26。

`WeakSobolevJet.weightedNorm` 是原 N 的真实有限平方和平方根，`parameterNorm` 是原 R 的
真实各阶L²范数之和。阶数分别取m和2m，字段沿用原Sym多重指标与Euclidean范数。
通过有序word递推证明真实分布Leibniz公式，再由分量范数平方恒等式还原全字段；没有重新假设高阶弱乘积。
`conforming_conjugation_uniform` 在A2的实际域保持性下，先选一个C，再对所有TimeWeight、
时间、tau和正/负profile、原子空间全部状态给R与N的双向空间比较。逆向实际使用逆权导数展开。
空间C不依赖T/L/qmax/网格/tau/符号/状态；n!/有限profile导数界和固定card(Sym)损失均可见。
入口明确使用rho在包含紧集K的开邻域U上C∞，而非擅自将任意闭集ContDiffOn识别为光滑延拓；
若原rho采用另一种C∞(闭包)约定，表示等价仍需接入。form和A2扰动不需要此入口。

`allowed_shiftedForm_bound` 与 `allowed_shiftedForm_coercive_uniform` 完成原A3推出的
两个空间form结论：C(L)=C+L^(2m)；给定B≥0先选L₀=max(1,C+B)，保留cN²+B‖qσv‖²。
σ²v使用同一允许权作用两次，未扩大原允许指数族。配对是实际L²，原V的能量拓扑未换为H诱导范数。
`conjugatedCommutator_parameter_le` 使用原A2的实际[A,σ]σ⁻¹v，给C/L倍R_(Lq)的空间扰动界。
没有将目标图估计或最终离散估计作为这些结论的前提。

### 继续未清偿的义务

1. 原bounded Lipschitz域上的参数Sobolev插值/扩张：固定mathlib现有全空间紧支撑GNS及
   Bessel-potential分布不能直接覆盖一般原状态。零延拓会添加边界条件；只用A1粗界会产生
   错误q幂；均未采用。需实际Lipschitz扩张+缩放插值或等价局部差商证明，保持原域一般性。
2. 真正时间弱乘积、允许权的完整时空图估计及Euler加权最大正规性尚缺；本阶段空间R比较
   不等于各阶Bochner L²范数之和的原时空R结论。未声称已完成eq:primitivegraph。
3. B1存在/一般弱唯一性/真实弱正规性/周期迹已由T009清偿；B2/B5、规范B3及B4-order/shift/finite继续复用。
   B4实际energy/l2时间与空间误差及统一阈值组合仍待，`TransferBridges.solutions`未整体清偿。

## T011：真实弱时间乘积、Bochner 时空共轭与图正规性

C028 为 AUXILIARY；14 模块/47 定理/56 显式声明，逐项边界见 `reviews/T011.md`。
这是完整的弱共轭正规性阶段，不是完整 Lemma3.1/3.3；原文计数仍 1/26。

`hasDerivAt_expCLM` 用真实 L² 乘子的二阶算子范数余项求导；
`hasWeakTimeDerivative_map` 从原 H 值弱导数、连续代表及导数 L²，推出
(σu)'=σu'+(∂t logσ)σu 的真实 Bochner 分布恒等式。系数 AC、a.e. 真导数和产品 L²均已证明，
不再把一般乘积辅助引理的这些前提留给实际权调用方。闭区间连续和周期 H 端点迹也保留。

`operator_aestronglyMeasurable` 从原 A1 关联算子的闭图可测逆推导 A 路径可测性，
`WeakSobolevJet.aestronglyMeasurable_of_value` 对完整弱 jet 做同样提升；不是假设 A 在 H 中连续。
实际空间 L² 的第二可数性由有限维空间及有限紧集测度条件证明，无新增空间可分假设。

`spacetimeParameterNorm` 是原 sum_j ‖q^(n−j)σD^j u‖_(L²_t L²_x)，n=2m 对应 R。
`conforming_spacetime_conjugation_uniform` 使用已证空间 Leibniz/共轭，先推得加权 jet 的 Bochner L²，
再用 Minkowski 得实际时空 R 双向比较；C 在 T/q/qmax/tau/正负profile/路径之前固定。
点态空间 R 的 L² 与各阶 L² 范数和仅使用不等式比较，固定损失 n+1；不将它们写成等式。
定义的 eLpNorm.toReal 总化不被用于隐藏无穷范数：每条实质比较均要求或证明所有字段 MemLp。

`allowedCommutator_spacetime_le` 将原 A2 的 [A,σ]σ⁻¹v 和 j=0…n−1 全字段直接接入，
证明换位子强可测、L²及 C/L 倍 R_(Lq) 的原时空界。`weightedOperator_L2` 进一步由此推得 A(σu)∈L²。
`exists_weighted_trajectory` 用原 A1 椭圆界、关联定义及 A2，构造原 PeriodicWeakTrajectory 的加权版本；
仅要求 a.e. D(A) 值，实际 H 弱导数、A 项 L²、连续性和周期迹全部给出。
`weighted_conjugation_identity` 证明原 9.26-eq2，两个 Orientation 均适用，μ任意；原 μ=(Lq)^(2m) 是其特例。
T005 原时间扰动 C/L^(2m) 估计现在可应用于这条真实加权轨迹。

### 尚未清偿且未改作结论前提的义务

1. 原 bounded Lipschitz Ω 的参数 Sobolev 插值/扩张 eq:parametergraph：需要把测度专化到
   volume.restrict Ω，建立原 Lipschitz 几何的弱 H^n 扩张及缩放插值，或等价局部差商证明。
   固定库的全空间紧支撑 GNS/Bessel 分布及标量 Lipschitz 扩张不能直接填补此桥。
   零延拓的额外边界条件与 A1 粗界的错误 q 幂均未采用。完整 eq:parameterparabolic、
   eq:primitivegraph、Euler 加权最大正规性仍待，不能由本阶段正规性和共轭恒等式推称已证。
2. 高阶空间共轭沿用明确的开邻域 C∞ 表示。未把任意闭集 ContDiffOn 当作该表示，
   原 C∞(闭包) 的另一约定仍需表示接入；没有修改原目标或擅自增加边界/域限制。
3. B1 存在及弱唯一性已由 T009 清偿；B2/B5、规范 B3、B4-order/shift/finite 继续复用。
   B4 实际时间/空间 energy 与 L² 误差、统一阈值组合及 TransferBridges.solutions 尚未清偿。

## T012：原域障碍核对与实质时间误差

原稿 `paper/main.tex:291` 只写 `ρ∈C∞(Ω̄)`，没有定义为某个开邻域上的光滑函数限制；另一处闭包光滑系数也没有补充定义。因此 T010/T011 的 `U` 开、`K⊆U` 邻域表示仍是明确未接通的入口，不能自动计入原 Lemma3.1。未改写原稿，未将 `ContDiffOn ℝ ∞ ρ (closure Ω)` 与内侧导数连续或邻域表示混同。若采用内侧各阶导数连续到闭包的标准含义，可尝试直接从紧性取得内侧导数界，再将弱 Leibniz 限于 Ω 内的测试函数；这一调整可能绕过完整 Whitney 延拓，但本阶段没有把这种可能性计为证明。

原 `eq:parametergraph` 的具体缺口是：对 `ν=volume.restrict Ω` 的完整弱 H^(2m)(Ω)，建立 `Σ_j r^(2m-j)‖D^jv‖ ≤ C(‖v‖H^(2m)+r^(2m)‖v‖L²)`，常数在 r≥1 前选定。固定 mathlib 的 `Analysis/FunctionalSpaces/SobolevInequality.lean` 是全空间紧支撑 C¹ 的 GNS；BesselPotential/Distribution Sobolev 库不提供原 Lipschitz 域的全阶弱扩张。零延拓会强加 V⊂H₀^m 或更高阶边界条件；把各阶范数都粗略压到 ‖Av‖ 会产生 r^(2m)‖Av‖，破坏所需统一性。一般 Lipschitz 图表的直接高阶反射也没有 H^(2m) 链式正规性，不能作为已证扩张使用。可行后续路线需要原域有限锥形覆盖、弱平移 FTC/密度及差商/Taylor 平均，或完整高阶扩张；这些尚未建立。

按监督者允许的路线切换，本阶段完成独立的实际时间误差分析，而非再增加最终误差前提：

- `affineReconstruction u := u₀ + ∫₀ᵗ extensionMinus(forwardSlope u)` 是真实 H-valued Bochner 原函数。证明所有节点值、闭周期连续性/端点迹、H 弱导数及 a.e. 单元公式。两方向均有 `∂t û = ε extension(D_ε u)`，并得到 `‖û−bar u‖L² ≤ δt‖D_εu‖ℓ²`。
- 任意 H¹ 弱轨迹之间的周期分部积分由 AC 和实际导数得到。闭算子时间图的自伴配对、真实冻结乘子的自伴配对、连续反向 evolution 和实际 Euler 解给出 `⟨U−bar u, P_{−ε}Y⟩ = −ε⟨û−bar u,Y_t⟩`。此处没有假设重构误差方程或目标离散估计。
- `temporal_l2_error_uniform` 直接调用 T009 构造的任意载荷冻结连续解/反向对偶解及 T007 全状态 Euler 解，得到 `‖U−bar u‖L² ≤ 12 δt‖f‖ℓ²`。L₀、δ 在 g/T/q/L/方向/f 之前选定；没有谱 CFL 限制，μ 始终是原 `(L q_i)^(2m)` 的对应方向冻结。
- `timeEnergy(e,Ae)` 用原 form 的 `(A+1)⁻¹:H→V` 构造真实 L²(0,T;V) 类，嵌入恰为 e；其 form 密度为 `(e,Ae)_H`。原 A1 强制性、已证 L² 误差及两个真实图界给出 `‖e‖L²(V)^2 ≤ (84/c) δt‖f‖ℓ²²`。这不是含 q 权的参数 N 范数，也没有假设参数插值。
- `IsAssociated.temporal_weak_error_uniform` 将 L² 结论转回原 D/A 和 Bochner 函数范数，明确证明误差 MemLp。连续解保留 a.e. D(A)、H 弱导数和周期 H 迹，不引入每时刻 D(A) 正规性。

**范围仍是 AUXILIARY**：本阶段证明未加权时间 L² 和 form-energy 误差；它们不是原允许指数权族的 Theorem3.5，不能清偿 B4 的加权 energy/l2 字段。完整 Lemma3.1/3.3、加权冻结正规性、原参数插值及光滑表示、空间误差和统一 B4 权族组合继续保留。原文完成仍 1/26；原始 Theorem2.1 未完成。B2/B5 和规范 B3、B4 finite/order/shift 沿用既有证明，Γ仍是普通函数。

## T013：内在闭包光滑、真实时空 N 与 A3 加权算子能量

C030为AUXILIARY：12模块/35定理/44显式声明，逐项核对见`reviews/T013.md`。原文仍1/26，原稿/最终结论不改。

`SmoothOnClosure ρ Ω` 精确表示ρ在闭包连续、在Ω内C∞、每阶实际Fréchet导数有连续闭包延拓；`smoothOnClosure_iff_coordinate`证明它与全部实际坐标词导数的连续延拓描述等价。有限张量坐标恢复CLM由基的多线性外延、代数左逆及有限维连续性构造。已证明邻域C∞表示蕴含此内在条件、任意域外代表改变不影响条件、各阶连续延拓在闭包唯一及负profile保持条件。没有宣称Whitney邻域扩张，也没有把任意闭集ContDiffOn当成上述条件。

有界Ω的闭包紧性给全部实际内侧导数统一界；实际允许权q^τexp(±qρ)及其逆权全阶相对导数界的C先于q、τ和符号。原`ν=volume.restrict Ω`的profile直接构造且value等于ρ。全部弱Leibniz、空间R/N四方向比较、真实Bochner时空R及原PeriodicWeakTrajectory加权正规性通过新`intrinsic_*`/`closure_*`入口接通，调用方不再提供开邻域光滑前提。旧入口保持兼容。轨迹只要求a.e.D(A)、真实H弱导数和周期H迹；已有弱共轭恒等式直接用于新构造轨迹。

`spacetimeWeightedNorm`定义原各阶q^(m−j)σD^j的Bochner L²范数平方和的平方根，已证明N²恰为空间N²的时间积分。所有比较有明确MemLp，空间N比较提升时保持同一个C。`closure_spacetime_energy_conjugation_uniform`给真正时空N双向比较，常数在T、q、τ、符号和轨迹之前选定。

本阶段另实际证明保留原误差结论的能量路线：对原D(A)⊂V状态，由A1测试恒等式和A3，L^(2m)≥C时
`c Nσ(u)² ≤ ‖σ(A+(Lq)^(2m))u‖L² ‖σu‖L²`。
`allowed_spacetime_operator_energy_uniform`证明时空版本，并在g/T、q、profile、τ、状态前选L₀；所有加权字段和算子L²有限性由无权图正规性推导，适用profile及其负号、τ及−τ。没有输入目标误差或图估计。这可替换原时间误差证明对D(A)误差使用的单独能量插值步骤；不冒称对任意H²ᵐ状态的原`eq:weighted-interpolation`已经完成。

### 精确的剩余依赖

1. 原`eq:parametergraph`仍未证明。所需同一个弱Hⁿ扩张须同时L²有界、Hⁿ有界且真实弱字段限制回原域；Hⁿ有界本身不够。全空间弱jet与Fourier/Bessel描述也未建立等价。内锥差商替代路线仍缺原Lipschitz有限锥覆盖和弱平移FTC/全阶密度。具体声明、库源检查和失败替代路线保存在`analysis/T013-interpolation.md`，没有把缺口改写成论文假设。
2. 原连续/Euler/frozen的统一允许权R图界、加权仿射缺陷/对偶导数界和时间加权L²仍待。新A3能量估计右端的这两个加权界未清偿，因此T012的12δt、84/c无权估计仍不能填写B4加权energy/l2。
3. B1存在/弱唯一性/周期迹、B2/B5、规范B3及B4 finite/order/shift继续复用；N1–N5空间误差、完整权族阈值组合及`TransferBridges.solutions`实质误差仍待。原Theorem2.1没有宣称完成。

## T014：实际冻结误差能量与完整全空间弱参数插值

C031为AUXILIARY：13模块/45定理/51显式声明，逐项核对见`reviews/T014.md`。原稿和最终目标不改，原文仍1/26。

`shiftedForm_coercive_of_lower`把原A3能量推广到任意实μ≥(C+B)q^(2m)，保留B≥0的margin；空间及真实Bochner时空版本不要求μ连续或可微。已证单元q(t)≤2q_anchor给实际两方向`frozenMultiplier`的下界。取L₀=2max(1,C)、δ=cellThreshold β 0 0，阈值在T/grid/s/q/L/state之前，得到Cq(t)^(2m)≤barμ(t)。

`FrozenEulerPair`由原A1完整关联等价及既有求解器构造任意同载荷的连续/Euler解对。连续轨迹仍只要求a.e.D(A)、真实H弱导数与周期H迹。实际域代表误差e=U.domainValue−bar u与U−bar u几乎处处一致，真实图L²及H^m有限性由原A1单向椭圆界/截断推出。逐项相减证明
`(A+barμ)e = extension(Dεu) − εU_t`。
`frozen_error_energy_uniform`直接得到
`c Nσ(e)^2 ≤ (‖σ extension(Dεu)‖L² + ‖σU_t‖L²) ‖σ(U−bar u)‖L²`。
没有μ−barμ扰动、反向A1界或L^(2m)载荷损失；两个加权导数和误差L²的统一载荷估计仍待，不宣称完整Theorem3.5。

全空间路线不再需要未证Fourier识别：用真实反射测试κ(x−y)证明分布弱导数的卷积交换；sqrtκ加权Cauchy–Schwarz和真实卷积积分证明非负单位质量核的L²收缩。原L²状态无需紧支撑。光滑卷积的完整可积性及全空间IBP给弱链估计，具体半径1/(n+1)、2/(n+1)的归一bump通过Lebesgue微分定理a.e.收敛，再用Fatou得到同一任意方向弱链u→v→z的`‖v‖²≤‖u‖‖z‖`。未假设交换、收缩、稠密性或目标插值。

真实Sym多重指标相邻阶分量满足上述弱链；有限分量最大值的log-convex递推及已证有限离散最大值原理控制缩放r^(n−k)序列，再由完整Euclidean分量平方和还原字段。`fullSpace_parameter_interpolation_uniform`给∃C≥1（仅依赖d,n），随后∀r≥0及所有全空间弱Hⁿ jet：
`Σ_k r^(n−k)‖D^ku‖L² ≤ C(‖u‖jet+r^n‖value u‖L²)`。
最大值仅是内部证明工具，最终结论仍是真实全部导数字段，含n=0/d=0。

### 精确剩余依赖

1. 原bounded Lipschitz Ω上的同一个高阶弱扩张须同时L²有界、Hⁿ有界，并使每个实际弱导数字段限制回Ω等于原字段；本阶段没有构造该扩张。因此原`eq:parametergraph`尚未完成，全空间结论不能计为原Lemma3.1。已试路线及下一接口见`analysis/T014-interpolation.md`。
2. 原允许权连续/Euler/frozen的统一R图界、加权仿射缺陷及对偶导数界、加权时间L²误差仍待。新冻结能量可以直接用于实际误差，但右端的加权载荷界仍需证明。
3. B1存在/弱正规性/周期迹、B2/B5、规范B3及B4 finite/order/shift继续复用；N1–N5空间误差、完整权族阈值和B4实际energy/l2尚未清偿。原Theorem2.1未完成，未增加最终离散估计假设。

## T015：真实加权时间L²、仿射缺陷与冻结图余项

本阶段 C032 为 AUXILIARY。`TimeL2Multiplier` 以实际 σ=q^τ exp(qρ) 作用于 Bochner 时间 L² 类；空间/时间代表只 a.e. 比较，逆权取同一ρ的负与−τ，σ²载荷取两次映射。`weighted_affine_defect_uniform` 在 δ 先于 g/w/T/τ/sign/全节点状态的次序下给真实范数 `3 dt · gridNorm(σ_nodes Dεu)`；`weighted_temporal_duality_uniform` 构造原连续、Euler及反向伴随解，并保留真实逆权伴随导数因子。对应原文 eq:timedelta 第一段、eq:temporal-dual-equation、eq:timecancellation，不宣称 eq:temporal-l2-error。

`logDerivative_frozen_small_uniform` 对任意预先给定 η>0，选择统一 L₀/δ 后，将实际 log 时间导数作用控制为 η 倍真实冻结移位范数。`exists_weighted_frozen_graph_remainder_uniform` 由原 A1 单向椭圆界、A2 及已有弱乘积/图转换构造加权轨迹，吸收时间项后得到常数30的加权时间导数/A/冻结移位界，右端为实际加权残差与实际 `A(σU)−σAU`。`weighted_graph_commutator_ae` 将该余项与原 A2 的 `[A,σ]σ⁻¹` 完全匹配。`weighted_adjoint_remainder_uniform` 构造 W²e 的反向伴随，M=W⁻¹，得到 `‖MY_t‖≤30(‖We‖+‖AZ−MAY‖)`，Z=MY为构造出的弱图，不作为存在/估计假设。

原 B1 的 a.e. 域/H弱导数/周期迹不加强为每时刻 D(A)；时间方程方向与冻结延拓方向可独立选择。一般关联 A 与 form 算子的域/算子等价已证；本阶段具体图定理以 form 算子陈述。三个图构造/伴随包装定理直接使用 T013 的 `exists_closure_weighted_trajectory`：`IsOpen S`、`Bornology.IsBounded S`、`SmoothOnClosure ρ.value S` 与原 A1/A2 即给所需轨迹，不要求存在更大的光滑开邻域。`SmoothOnClosure.of_neighborhood` 只证明邻域光滑 → 内禀闭包光滑；没有逆向桥，也没有使用 Whitney 延拓。先前本段所称“内在闭包到邻域接口”方向错误，已按 PR #18 独立审核纠正。

B4 未清偿边界没有扩大或隐藏：原 Lipschitz 域同一高阶弱扩张的同时 L²/Hⁿ 界（或等价原域插值）、允许权空间交换子吸收、允许权 Euler 图界、闭合的加权时间 O(dt)/O(sqrt(dt)) 及空间误差仍待。全空间插值不能替代原域；带交换子余项的图界不能替代原文完整 R 图界。精确依赖与已试路线见 `governance/analysis/T015-weighted-time.md` 和 T014 检查点。原文完成仍为 1/26。


## T016：一般阶 Euler 权余项、A3 低阶吸收与二阶闭合时间率

完整接口与剩余依赖见 [T016 数学阶段](analysis/T016-weighted-graph-closure.md) 和 [逐声明核对](reviews/T016.md)。新增14模块、31定理、37显式声明，范围 AUXILIARY，不增加原文整项完成数。

`weighted_euler_graph_remainder_uniform` 对任意 m>0 证明真实允许权 Euler 图常数6，保留且仅保留实际空间交换子；时间交换子已经统一吸收。`weighted_lowOrder_absorption` 对任意 m>0 证明 q^m N_m 与 q^m R_m 的任意小量吸收，明确只覆盖0至m阶。

`secondOrder_commutator_small_shift` 在 m=1 用原A2/A3及内禀闭包共轭消去全部空间交换子；得到常数12的离散算子图、常数60的冻结连续算子图。`secondOrder_parameter_graph_uniform` 用正向A1控制最高阶，构造完整R₂；`secondOrder_weighted_euler_sobolev_uniform` 对全部周期D(A)序列证明真实导数字段L²范数之和的Euler图。阈值与常数先于T/网格/权/方向/τ/状态选定，profile只要求原域上的SmoothOnClosure，不要求邻域表示。

`secondOrder_weighted_temporal_error_uniform` 构造实际Euler/连续/伴随解，在原周期弱图的a.e.域误差代表上证明 2160 dt 的真实加权L²率和 sqrt(466560/c) sqrt(dt) 的真实N₁率；声明包含弱jet的MemLp。Γ普通函数、已证B2和真实B3原接口不变。

B4仅在m=1的**时间部分**获得闭合。一般阶m+1至2m−1导数的原域参数插值、空间比较及所有权族的最终组合实例仍待；不把二阶辅助结果登记为一般Theorem3.5完成。此路线绕过任意Sobolev扩张的需要只限当前二阶推导，不假设一般域扩张存在。


## T017：一般阶时间条件链与原域内锥几何

详细陈述、常数和B1–B5余额见 [T017数学阶段](analysis/T017-higher-order-analysis.md)，逐声明核对见 [T017核对](reviews/T017.md)。新增10模块、11定理、17显式声明。C034为CONDITIONAL，C035为AUXILIARY，原文仍1/26。

唯一新增分析前提是实际D(A)上的 `DomainParameterInterpolation`：同一Cinterp对所有r≥1、u∈D(A)，控制Σ r^(n−j)‖D^ju‖为Cinterp(‖jet_n u‖+rⁿ‖u‖)。原A1只正向将jet控制为Au；没有反向A1或导数域保持。全空间实例已由既有弱插值证明，原bounded Lipschitz域实例尚待，所有一般阶调用均显式保留hI。

在该前提下，真实A2交换子已统一吸收；一般m的Euler算子图12、完整离散R₂ₘ图、冻结连续算子图60已证。真实Euler/连续/逆权伴随构造给2160dt的L²率及sqrt(466560/c)sqrt(dt)的N_m率，同时证明误差弱jet的MemLp。阈值先于T/网格/两方向/权/τ/所有状态和载荷，ρ保持内禀SmoothOnClosure；连续值只要求a.e.属于D(A)，不加强为每时刻正规性。冻结连续完整R₂ₘ图尚未另行包装。

原域几何新证明从明确Lipschitz图表构造实际内移闭球，再用开有界域闭包紧性得到有限覆盖和统一正高度。它不是Sobolev扩张，也没有证明hI；局部图函数到全局Lipschitz图表的定义等价亦不冒称已证。原域弱Taylor/平均估计仍缺。空间B4误差两系数、最终权族实例仍待；已证B2及普通Γ、原文全离散/两方向/T统一目标均不变。

## T018：原bounded Lipschitz域hI消去与完整一般阶时间范数

本段更新此前T012–T017的“原域插值未证”余额；历史阶段记录保留。详见[数学阶段](analysis/T018-domain-interpolation.md)及[逐声明核对](reviews/T018.md)。C036仍为AUXILIARY，原文完整结果计数1/26不变。

已证明通常局部柱形Lipschitz图表与T017可用global graph接口的双向桥；从实际有限内锥覆盖、原域内弱卷积交换、真实L²平均、内缩穷尽/Fatou、方向组合及有限最大值，得到任意n、所有原域弱Hⁿ jet、全部r≥1的统一参数插值。零延拓仅是L²等距，测试仍在Ω内，不要求零迹、光滑边界、高阶反射或假设扩张存在。`boundedLipschitz_domain_parameter_interpolation`真正清偿hI；`boundedLipschitz_operator_parameter_graph`仅再用正向A1，给原eq:parametergraph的Au版本。

一般m的原域入口现已不要求hI：完整允许权Euler R₂ₘ、完整冻结连续Bochner R₂ₘ、实际时间误差2160δt的L²率和sqrt(466560/c)sqrt(δt)的N_m率。每阶字段先取真实ℓ²/Bochner L²范数再求和；连续jet及误差jet的MemLp均证明。两方向、全状态/任意载荷、T/网格/允许权/τ之前的统一阈值、内禀SmoothOnClosure、a.e.D(A)/H弱导数/周期迹均保留。AllowedWeightData没有插值或目标估计字段。

剩余重点转到Section4：N1–N5下真实空间误差a_E+η_A和a_0+a_E²+η_A、与时间误差的统一权族组合及最终TransferBridges实例。原连续非冻结图及shifted-form完整论文声明仍需整体验收。B2/B3/B5不重复假设，Γ仍是普通函数；原Theorem2.1不宣称完成。


## T019：完整原Section3结论及原假设转移

本段更新T018仍将一般阶时间结果列为组成部分的边界。详见[数学阶段](analysis/T019-section3-closure.md)和[逐声明核对](reviews/T019.md)。新增真正非冻结μ(t)=(Lq(t))²ᵐ的完整加权连续R₂ₘ估计，无网格条件；原域hI由既有几何证明内部给出。实际时间权导数和A2空间交换子分别吸收，无目标估计假设。

原V闭Hilbert实现、原有界双线性形式、完整原D(A)/A识别、原区间q代表和C²正则性、原内禀光滑ρ的有界可测profile均有显式桥。`section3_original_operator`从原D/A及完整变分定义输入，经`domain_eq/operator_eq`转移所有状态；`graph_equation_iff`对任意a.e.D(A)弱代表识别实际方程。不增加逐时刻D(A)、零迹、导数域保持、反向椭圆界或核限制。

`Conclusions`同时包括Lemma3.1任意B的连续适定性、完整R、形式上界与B‖qσv‖²下界，以及Lemma3.3/3.4全解空间适定性和完整R，Theorem3.5任意实际解的δt L²率、sqrt(δt) Nm率和弱误差jet MemLp。两profile及指数范围、两时间方向统一选max阈值/min正δ；冻结方向与演化方向独立，误差使用同向真实延拓与bar g。K在B/L/T/网格/权/状态/载荷之前选择；共同L₀(B)已扩大使L₀(1)支配冻结阈值，可取L₁=L₀(1)、δ_time(L)=δ。`primitive_on_interval`显式以任意T>0陈述，不需要网格限制。

P004/P006/P007/P008在完整同SHA实际构建与审计后登记BUILT/PAPER，等待父监督者独立验收；不会仅因执行者组装而记REVIEWED。B1、B2/B5、规范B3及B4 finite/order/shift继续复用，Γ为普通函数；B4时间部分已按原权族闭合。Section4/N1–N5的空间误差和两误差系数、最终统一transfer实例及原Theorem2.1仍待；原最终全离散/两方向/T统一结论不变。

## T020：Section4空间误差的精确恒等式与全离散适定性

见 [T020 数学阶段](analysis/T020-spatial-identities.md)。C038 为 AUXILIARY：
节点相关自伴测试算子的周期能量恒等式、由真实 Euler 方程相减得到的
`eq:thetaEuler`、保留全部三项的 `eq:completeidentity` 及实际加权 L² 左端，
还有有限维全状态上任意载荷的辅助离散存在唯一性。两时间方向共用同一证明；
不要求 Q²=Q、G=Id、不同节点测试算子交换或正交重构。

N4 时间导数到真实算子差分的估计、superapproximation/coercivity 吸收、
N3 的真实 N/R 范数接入及两种空间误差率仍待。现有对偶恒等式接收满足原方程的
任意对偶解，下一阶段从已证 Section 3 供应它；不把恒等式当作空间误差估计。
原文覆盖不提升，T019 的独立语义验收状态不因合并或 CI 成功而自动改变。

### T020 本机 main 接续：真实空间 Céa 估计

[能量阶段](analysis/T020-spatial-energy.md)更新上一段的待办边界。C039 为 AUXILIARY：原 N4 的实际 qσ 重构质量导数界已给两方向时间负项 18C；真实弱 Sobolev Nm 上的 σ²/逆权乘法统一界、精确误差方程的 Céa 测试及缺陷吸收、N3 逐节点界到实际序列 R 范数的 Minkowski 提升已形式化。

最终空间误差率、状态稳定性、参数统一阈值和完整逆权对偶实例仍待组装。`Section4.spatial_cea` 的 hform/hcoer/hmul 均有此前供应定理，必须在最终原假设入口调用；hsmall 必须由原 hqmax、ηA 阈值证明。此阶段不增加或放宽原假设，也不提升 Lemma4.1/Theorem4.2/Theorem2.1 的覆盖状态。

### T020 完整空间误差：更新上述待组装边界

[完整阶段](analysis/T020-spatial-complete.md)与[逐声明核对](reviews/T020-spatial-complete.md)对应八模块、36 显式声明。`OriginalForm.spatial_uniform` 已实际调用原 Section3 供应形式、任意质量余量与正/逆 Euler 图，并由原 hqmax/ηA 范围构造统一吸收阈值。原 N3/N4、实际两 Euler 方程给能量误差 `aE+ηA`、重构状态稳定性和完整逆权对偶 L² 误差 `a0+aE²+ηA`。所有常数先于 T/网格/qmax/离散空间/方向/符号/全状态及载荷；Q/G 和刚度缺陷均保留，无目标估计新增前提。

C008/P009 是完整 Lemma4.1 候选，精确 main CI 核实后登记 BUILT/PAPER；执行者核对不增加独立 REVIEWED 计数。Theorem4.2 的真实时间延拓/空间误差组合、最终 B4 接口及原 Theorem2.1 仍待，原稿和最终目标没有修改。

## T021：完整原 Theorem4.2 空间—时间误差

[阶段和逐声明映射](analysis/T021-combined-error.md)记录四模块、13 显式声明。`OriginalForm.combined_uniform` 从原解析及数值假设内部构造中间 Euler 解、调用 Section3 时间估计与 Lemma4.1 空间估计，再用真实两方向单元延拓和时空 Nm/Bochner L² 三角，得到原 `sqrt(dt)+aE+ηA` 能量率与 `dt+a0+aE²+ηA` L² 率。完整 V 误差代表与原 U−Rbar z 几乎处处相等，并实际证明全部弱 jet 的 MemLp。

固定公共时间阈值包含 `cellThreshold β (τStar+m) ρ.bound`，较大的解析指数只比较 q 幂密度，不扩大原数值允许权族。所有常数先于 T/网格/qmax/离散化/方向/符号/全状态/载荷。C009/P010 在真实同 SHA main CI 后登记 BUILT，独立本机 Agent 验收后才记 REVIEWED。最终 TransferBridges 的原假设实例与原 Theorem2.1 仍待完成；没有提前清空其额外桥接前提。

## T022 原 Theorem2.1：全部实际桥接清偿

`OriginalForm.transfer_uniform` / `Section5.TransferUniform` 是完整原 Theorem2.1 候选：原 A1 从 OriginalForm 及正向域正则界供应；A2/A3 是原 AllowedFamily；A4 是同一真实弱周期轨迹上的连续 Carleman 估计；N1–N5 是原 NumericalData、质量伴随、普通载荷兼容与稳定右逆。所有原数值类型、T/网格/q/qmax、全状态和两方向后置于共同阈值和常数。

五模块18显式声明完成真实 timeSq/powerSq/graphSq 与 Theorem4.2 范数的精确识别，并从已证原权族 combined 估计构造 ErrorBridge、从真实非负冻结连续解构造全部 TransferBridges。最终入口内部调用 Section4 全部结论，不再输入任何 B1–B5 桥接、误差、插值或有限性假设；原 Λf/Λz、εE/ε0 和载荷/残差两版结论不变。详见 `analysis/T022-original-transfer.md`。C010/P001 仍需同 SHA CI 与独立本机 Agent 验收后才计入原文完成；历史条件性接口 C004 继续保留其范围作可复用定理，不冒称其单独证明原 Theorem2.1。

## T023：原尺度推论入口（等待固定版本独立验收）

`OriginalForm.scale_uniform` 和 `OriginalForm.heat_scale_uniform` 返回原两版完整估计，内部从原近似阶与 qmax 尺度推出全部小量和缺陷条件，并调用原 Theorem 2.1。零分母用省略规则；正指数由 κ、零指数由 h0/Δ0 控制。热方程最终尺度是 h^(−4/5)、dt^(−2/5)。参数和原文逐项映射见 `analysis/T023-original-scales.md`；未引入新的误差或桥接前提。

## T024：原物理时间基础引理（等待固定版本独立验收）

`Physical.physical_duality_lemma` 对原N+1物理节点和N控制步，从Section7的有限维非负自伴刚度、范数≤M的自伴势、范数≤1的控制算子给出完整初末值唯一解、精确反向指数界、统一C(T,M)控制L2能量界及原p^(n−1)对偶。最终方程保留真实Hilbert伴随；不存在周期回绕或状态限制。具体有限元/差分实例仍须各自验收。映射见 `analysis/T024-physical-duality.md`。

## T025：原滤波反向界（等待固定版本独立验收）

`Physical.filter_reverse` 从真实物理伴随方程和原非负刚度/有界势，证明原Lemma7.4的 `exp(TΛ_F+MT+M²T²/2)` 反向范数界。Λ_F为原非零子空间向量Rayleigh商的真实上确界；不要求A或势保持F。Rayleigh单步增长和正算子逆界均在内部证明。详细原文映射见 `analysis/T025-filter-reverse.md`。
## T026：真实物理 HUM 条件桥

范围保持 CONDITIONAL，不计原 Theorem 7.3 完成；仍缺原 Theorem 7.2 的统一观测估计及其具体实现依赖。

`PhysicalFlow` 用原有限维步映射的真实逆构造全部 N+1 个伴随节点，定义终值到初值的连续线性映射 R，以及到 `PiLp 2 (Fin N → U)` 的观测映射 O。O 的第 i 项为 `sqrt(dt) • B.adjoint p^i`，其范数平方严格等于原观测离散积分；R 单射及原能量上界均由已验收 Lemma 7.1 推出。

`PenalizedHUM` 从真实正算子 `O.adjoint.comp O + ε² id` 的有限维双射直接得到唯一最优性方程，无需把极小点或目标控制当作输入。显式松弛观测 `‖Rz‖² ≤ C(‖Oz‖²+ε²‖z‖²)` 推出控制范数 `≤sqrt(C)‖y0‖` 和真实对偶终值余量 `≤ε sqrt(C)‖y0‖`。

`PhysicalHUM` 对真实控制序列使用 sqrt(dt) 加权嵌入及逆缩放，精确证明物理终值等于 `R.adjoint y0 + O.adjoint controlVector(u)`，并由真实初值问题存在性产生整个前向解。`RelaxedControl.relaxed_control_of_observation`（完整名称 `Carleman.Physical.relaxed_control_of_observation`）在原非负自伴刚度、有界自伴势和真实 Hilbert 伴随方程下，取 ε=exp(-dS)，输出原前向方程及两条控制结论。C、d、S 为显式参数；没有证明它们满足原网格与权函数构造要求。

独立验收应覆盖全部显式声明、dt 权重、p^(n−1) 的时刻、真实伴随与终值识别，以及最后入口仍保留的观测假设。不得将该条件桥提升为 PAPER，也不得认为其提供原观测定理。
## T027：原物理观测的周期权与具体截断基础

范围为 AUXILIARY；原 Theorem 7.2 的空间加权范数、势载荷与具体 P1/FD 及连续热 Carleman 供应仍未完成，不能将本阶段计为完整观测定理。

八个 `Control/Physical*` 模块完成原 `q(t)=qb/sqrt(sin²(πt/T)+δ²)` 的实际光滑函数：正分母、全时上下界、周期性、真实一二阶导数及准确比界 `π/(qb T)`、`4π²/(qb² T²)`。`physicalTimeWeight` 与 `physicalTimeWeightRegularity` 接到既有允许权接口；二阶公式通过 `HasDerivAt` 和实际 `deriv (deriv q)` 识别，首阶导数周期且端点为零。

证明路线采用显式 Lipschitz 截断 `clipUnit((min(t,T−t)−a)/a)`，a=δT。原证明仅用其节点取值、边界消失、中央等于一及差商界，故无需截断本身光滑。该替换不改原论文，也不改变最终陈述。形式化证明其值在[0,1]、在距端点≤a处为零、距端点≥2a处为一、差商≤1/a。N+1个物理节点截断后准确连接周期 N 节点，保留 `D_- z + A z = -Vz-r` 的原符号与真实 r。没有将伴随轨迹本身周期化。

对实际节点作整数计数，左右窗口测度各≤b+dt；dt≤T/12时中央三分之一测度≥T/6。过渡区域采用安全的 `5a` 上界（原稿更精细为3a），仅放大可选择的绝对常数，不改变 S 指数或统一性。真实伴随能量给出 `dt Σ‖r‖² ≤ (5/a)exp(4MT)‖pN‖²` 和中部初值恢复 `(T/6)exp(−4MT)‖p0‖² ≤ dt Σ_middle ‖pi‖²`；这些仍是未加空间权的中间界。

`physical_delta_conditions` 直接从 qb≥2、16qb≤S≤qb T/(4dt) 给出δ>0、δ≤1/16、qmax=S、截断宽度和dt≤a/4。`physical_transition_weight` 对真实差商非零节点证明原 `q_i≥S/sqrt(1+9π²)`，`physical_weight_endpoint_decay` 对任意ρ≤−ρstar证明原端点指数 `exp(−(2ρstar/sqrt(1+9π²))S)`。中央 q≤2qb 也已从真实正弦函数推出。

后续须把这些点态和未加权结果接到实际空间加权 seminorm、具体势载荷与 Theorem 2.1，选择统一 Cb 并完成潜势吸收、观测上界及指数余项吸收。不能把这些尚待条件隐藏在一个命名为原观测定理的接口中。

## T028：完整原权条件和实际空间加权预算

本阶段仍为 AUXILIARY，不计原 Theorem 7.2 完成。`physicalBaseAmplitude` 严格采用原 `Cb(qc+T⁻¹+M^(2/3))`，证明 qb≥Cb qc、qb T≥Cb、qb³≥Cb³M²；M=0 也包含。`physical_qclass_uniform` 对任意固定 Cmin 选择 Cb=max(2,max(2π/β,Cmin))，量词先于 T/M/网格/S。实际返回原正弦权、qmax=S 和完整 `PhysicalQClass`：全局光滑代表、qc 下界、实际 deriv/deriv² 的 β/β² 界、0/1/2 阶端点匹配，另接既有一阶 TimeWeightRegularity。可把 Cmin 留作后续潜势吸收预算，不需要改变 q 的选择。

`PhysicalSpatialWeights` 对真实 Lp 乘法 seminorm 给出 exp(-ρstar q) 上包络和 exp(-ρ.bound q) 下包络；原过渡节点得到 exp(-c_end S) 平方界，中央节点得到 exp(-4ρ.bound qb) 平方下界。`PhysicalExponentialBudgets` 证明 q³ exp(-2ρstar q)≤6/ρstar³ 及 S exp(-cS)≤(2/c)exp(-cS/2)，并作用到真实空间观测范数。

`PhysicalWeightedEnergy` 对真实 N+1 伴随轨迹及具体 χ/r，显式保留重构 R 的原始未加权质量比较。上界输入 ‖Rx‖²≤Cmass‖x‖²，输出真实加权余项积分，随后吸收 S 得 `(10 Cmass/(c_end qb T))exp(4MT)exp(-c_end S/2)‖pN‖²`；下界输入 ‖x‖²≤Cmass‖Rx‖²，输出中央初值控制整个真实周期加权 q³ 能量。χ=1 的中央节点、过渡外 r=0、原伴随能量和离散窗口测度均在内部调用。没有把目标观测不等式、空间指数包络或余项指数界作为输入。

尚待具体重构质量界实例、势载荷与右逆的加权界、原 Carleman 供应、潜势吸收和统一最终组装；连续热 CE、具体 P1/FD 也未被本阶段证明。独立验收应核对全部22项声明及上述范围，不提升 P014。

## T029：实际周期载荷 CE 到物理观测的条件桥

范围为 CONDITIONAL，不能提升 P014 / 原 Theorem 7.2。五模块20声明直接构造 `-b_i.map(R z_i)-I r_i`，在 Lp 等价类上用实际有界乘法证明势载荷的加权界，实际 Γ 兼容给原负号方程。载荷平方界为 `2M²‖θRz‖²+2CI²‖θRr‖²`；M=0 保留。

`PhysicalLoadCarleman` 明确是整个周期状态/载荷空间上的实际 q³ Lp 重构能量估计，输入真实 `D_-z+Az=Γf`，右侧为实际载荷与 Bstar 观测能量。本阶段仍没有从具体 P1/FD 或连续热 CE 供应它。`cutoff_carleman_absorb` 对实际截断轨迹和构造出的载荷应用此 CE；`physical_potential_budget` 从原 qb 公式及 `Cb≥max(1,32CCE)` 推出半能量吸收，所有网格/轨迹后的目标预算均内部清偿。实际 χ∈[0,1] 与真 Bstar 线性、空间指数包络给 `cutoff_observation_budget`。

`physical_observation_of_load_carleman` 将真实加权端点余项、中部初值恢复、势吸收与观测去权合成。常数显式定义为 `Cmass/K * (4CCE CI² Kremainder + 2CCE (6/rstar³)+1)`，其中 K 是正的中部恢复因子，Kremainder 不含S/网格。`physical_observation_uniform_of_load_carleman` 先选择 Cb≥max(2,32CCE,2π/β) 和 d0=c_end/4，再对 T>0、M≥0 选择正 C(T,M)，最后量化所有X、网格、S、算子、数据和全伴随轨迹。原正弦q、完整qclass、半能量预算和原势二次型下界均在内部产生；不把目标观测作为输入。输出指数严格为 exp(-2d0 S)，观察时刻为 p^i（原 p^(n−1)）。

显式待供应项：统一周期实际Lp载荷CE、重构双向质量界、Γ/I与乘法势的兼容、允许权下I的稳定性，以及 Bstar 实际数值观测到这里Lp观测的等距/有界接口。尤其 Bstar 当前是显式线性观察映射；不能仅凭名称认定它已是原控制算子的Hilbert伴随。原A/V自伴、A非负及势算子范数界在最终入口保留，真实物理 Hilbert 伴随方程不变。本阶段既不声称原具体数值条件已实例化，也不声称原连续热CE已证明。独立Agent应按该精确条件范围验收。

## T030：真实 L2 子空间及 L2(ω) 控制接口

五模块32显式声明。范围为 CONDITIONAL；本阶段清偿真实正交L2子空间的质量/势/载荷/控制伴随接口，仍需原具体 P1/FD 网格实现和统一周期载荷CE，不能提升P014/P015或Prop6.1/6.2。

X为真实完备（最终控制入口为有限维）L2子空间，R=I为包含映射，Γ为正交投影；双向质量界和加权I界均以常数1实际证明。`conformingPotential X b=Γ b R` 采用真实有界乘法算子，证明其自伴、算子范数≤b.bound、准确双线性积分形式和Γ载荷兼容。任意非负自伴刚度A仍是显式输入，没有假称已构造具体热刚度矩阵。

`restrictRegionLp/Linear/CLM` 实际把Lp(ν)限制到Lp(ν.restrict ω)，在a.e.商空间上证明线性和收缩。已有真实零延拓的等距性与新的积分恒等式共同证明限制算子的Hilbert伴随就是该零延拓；限制后再零延拓等于真实indicator乘法。`conformingRegionControl` 定义为Γ复合零延拓，控制空间真正是L2(ω)。其实际Hilbert伴随是限制复合R，范数≤1，双线性配对恰为区域积分；与中间环境Lp观察算子的范数严格一致。空/零测度ω也包含，未添加正测度条件。

`conforming_observation_control_uniform` 从显式统一周期 `PhysicalLoadCarleman` 输入出发，内部构造全部物理接口并调用已验收观测桥和HUM，输出真实B.adjoint的全轨迹观测以及L2(ω)中的实际控制、原前向方程、控制预算和指数终值余项。Cb/d0先于T/M，C(T,M)先于有限维X/网格/S/A/b/轨迹/初始数据，原qb与尺度双边条件不变。代价写sqrt(C)，与原可重新命名的正C(T,M)等价。

周期CE输入暂采用与区域加权观察等价的环境L2 indicator形式。具体有限元数值几何、原完整离散能量到这条载荷CE的供应、连续热CE及原网格阈值仍待，不因这里的真实控制算子构造被视为完成。

## T031：原热尺度推论到真实物理观测/控制

四模块15声明，范围CONDITIONAL，不提升P014/P015。`PhysicalTransferGeometry`把完整热能量的c0=o=3与实际q³和dt有限和精确识别，只舍弃非负导数能量；minus方向与真实Γ载荷方程不变。`conformingReconstruction/conformingLoad`对X≤V的实际L2子空间内部构造包含、正交质量伴随、Γ和恒等普通lift；真实乘法状态seminorm的正定性内部证明。

`ConformingHeatData`显式打包原AllowedFamily、NumericalData和实际弱周期轨迹上的连续A4；不含离散CE、误差桥或物理观测。`conforming_heat_load_uniform`内部调用已验收原`heat_scale_uniform`，从原误差阶aE≤Cap*h、a0+ηA≤Cap*h²与原4/5、2/5尺度供应实际周期载荷CE。κ/h0/Δ0/CCE先于所有数值空间、T/网格、权和状态。

`conforming_heat_observation_control_uniform`进一步内部供应此前显式的周期CE，输出真实L2(ω)控制伴随观测和HUM控制/完整前向解。κ/h0/Δ0/Cb/d0先于T/M，Cphys(T,M)先于X/网格/刚度/误差/势/轨迹/初值；Smax严格等于κ min(h^(-4/5),dt^(-2/5))，原物理尺度条件全部保留。调用者仍须对完整PhysicalQClass权族提供原数据；具体P1网格、连续热CE和Dirichlet实现尚未构造，FD的不同质量/重构另需实现。详见`analysis/T031-original-physical-transfer.md`。

## T032：实际Galerkin刚度与原数值接口

四模块16声明，CONDITIONAL；不提升Prop6.1或P014/P015。对真实有限维L2子空间X≤a.V，以原形式拉回到X再用实际L2 Riesz逆构造`galerkinStiffness`，其精确配对、自伴、非负、唯一及零刚度缺陷全部是结论。有限维能量提升的连续性只用于定义算子，没有把其随网格变化的范数混入统一常数。

重构单射、G=Id、Q=正交投影、实际加权观察识别已证明；`galerkinNumericalData`内部供应原N1/N2/N5相关全部字段，质量/载荷/观察常数均为1。仅N3加权近似和N4测试仍由调用者提供，实际零刚度缺陷允许ηA=0。`GalerkinHeatData`显式保留原A2/A3、N3/N4和连续A4，不含离散CE或物理观察。

`galerkin_heat_observation_control_uniform`内部选取真实刚度及其自伴非负证明，不再输入任意A/defect或相关算子假设；原κ/h0/Δ0/Cb/d0先于T/M，Cphys先于全部数值数据。原尺度、全物理轨迹、真实区域控制伴随和前向方程不变。仍未构造具体P1网格及其N3/N4、连续Dirichlet热CE；不能以此提升具体实现覆盖。详见`analysis/T032-galerkin-physical.md`。

## T033：原投影加权测试及统一时间界

五模块20声明，CONDITIONAL，不提升P011/P014/P015。对真实L2子空间X，F(t)=σ(t)R，`galerkinWeightedTest=F.adjoint F`精确等于原Π_X(σ²z)；加权配对、二次型能量恒等、对称非负与周期端点均证明。时间导数候选为F'.adjoint F+F.adjoint F'；使用已证明的实际算子范数乘法导数，证明原N4所需整个闭区间的真实二次型HasDerivWithinAt。

对真实加权状态使用对数导数乘子界，推出`|<z,T'z>|≤2β(|τ|+ρ.bound)(q‖σz‖)²`，再得统一`Ctime=2β(τStar+ρ.bound)`；该常数不含T、X、维数、h、dt或qmax，不需要加权投影稳定性。两符号空间权具有同一bound。

`GalerkinSuperapprox`只保留原特定Π_X(σ²z)的空间超逼近，原V中双乘法保持条件、逆权范数和Csuper*h*qmax不变；`galerkinWeightedTestData`内部构造N4其余全部字段。`ProjectedHeatData`保留原Allowed、N3、空间超逼近和连续A4；最终`projected_heat_observation_control_uniform`内部指定上述时间常数与真实测试，原物理结论和先置常数不变。具体网格的近似/超逼近及连续Dirichlet热实例仍待供应。详见`analysis/T033-projected-weighted-test.md`。

## T034：插值误差到原投影近似和超逼近

六模块25声明，CONDITIONAL，不提升P011/P014/P015。实际正交投影误差分解将插值的L2/能量误差和加权投影稳定性、逆估计转换为原N3；特定Pi(sigma²z)的空间N4从实际双乘法插值误差推出。热m=1采用实际唯一弱梯度场，逐点q|σ|≤|ζ|将原梯度加辅助L2预算转为真实Nσ；未假称ζ已是具体ell⁻¹σ。

精确误差aE=(CE+(1+CI)Cp CE)h、a0=(1+Cp)C0h²、ηA=0，统一Cap取两个系数的max；超逼近Csuper=CS+(1+CI)CpCS，均不从T/X/mesh/qmax选择。最终`interpolatedHeatNumericalData`对全部两符号和允许τ内部供应原N1–N5，实际时间测试由T033构造。具体网格/加权投影稳定性/插值/逆估计仍为显式未供应局部输入，连续Dirichlet热实例也未完成。详见`analysis/T034-projection-errors.md`。

## T035：实际分片仿射L2空间与Galerkin刚度

三模块24声明，AUXILIARY，不提升P011/P012。有限可测有界单元的实际indicator乘常数/坐标函数生成真实Lp类，有限系数线性像给分片仿射空间并证明有限维性；构造用界R不改变该空间。在a.e.分区（可含零测度共享边界）上，range与逐单元仿射多项式的a.e.刻画完全等价。

与原V取交给实际一致空间，包含V及有限维性均内部证明；在该空间上构造真实Galerkin刚度并给准确形式配对、对称、非负。没有假定任意X的有限维性，也没有把Lp代表点值当节点值。实际网格、V=H01及Dirichlet热实现、稳定性/局部插值仍待。详见`analysis/T035-piecewise-affine.md`。

## T036：实际单纯形分区与局部节点插值

三模块30声明，AUXILIARY，不提升P011/P012。实际有限顶点凸包的凸/紧/可测/边界零测及显式顶点和半径内部证明；真正非退化d单纯形内部非空。覆盖加内部不交推出受限Lebesgue测度的a.e.分区。`SimplicialPartition`用真实Simplex并记录inside/cover/disjoint，供应实际一致分片仿射空间及有限维/成员刻画，但不声称面匹配、形状正则和分级已证。

真实AffineBasis重心坐标给局部节点插值：顶点值精确保持、全空间再现仿射多项式、单元内L∞稳定常数1。仅输入实际点值数组/仿射函数，未在Lp类上赋予节点值。全局连续/H01插值、Sobolev点值、局部误差及具体网格均待。详见`analysis/T036-simplicial-nodal.md`。

## T037：面匹配全局连续节点插值

三模块30声明，AUXILIARY，不提升P011。真实FaceMatching几何条件经共同顶点仿射包一致性给局部插值共享面一致；有限闭覆盖给closure S上连续，全局节点保持、仿射再现、唯一性、幂等与常数1节点稳定已证。实际toLp属于分片仿射空间，并构造点态函数到L2的真实LinearMap；从未在Lp等价类上取节点值。见`analysis/T037-global-nodal.md`。

## T038：节点插值的实际弱导数与H1

八模块39声明，AUXILIARY，不提升P011。实际局部AffineMap的CLM导数经内部邻域等值给全局a.e.经典导数；零测骨架与有限indicator和给真实L2导数字段。BoundaryFitted要求边界单元交由边界顶点生成，边界节点零推出全局连续零延拓。有限个同常数Lipschitz函数的连续选择仍为同常数Lipschitz，经局部排除与直线段liminf斜率论证证明；实例化实际局部仿射函数及零函数，得原零延拓全局Lipschitz。

实际差商积分分部推出对全部SpatialTest及任意方向的原弱导数身份；坐标导数组装真实WeakSobolevJet，value准确等于nodalLp，故进入原sobolevSubspace H1。所用Lipschitz常数可依赖网格/节点值，仅为成员证明，不是统一逆界。H01闭包身份、H2连续代表、局部误差、具体网格和连续Dirichlet热实例仍待。见`analysis/T038-nodal-h1.md`。

## T039：全空间零延拓H1与Dirichlet闭包空间

五模块27声明，AUXILIARY，不提升P011。实际节点函数及其逐片CLM导数在全空间volume下的Lp类、a.e.导数和完整弱H1身份均内部证明，有限体积由真实紧单元供应。原全部SpatialTest也构造真实fderivLp与H1 jet，value精确恢复测试函数Lp类。

Dirichlet空间定义为这些紧支光滑jet的线性张成在真实H1图范数下的闭包，再经value实现为标量L2子空间；证明包含于H1、包含全部测试、开集上在H1中闭合且在L2中稠密。未把连续零边界直接等同于H01闭包；节点插值的H01成员、Poincare/实际梯度形式和数值估计仍待。见`analysis/T039-dirichlet-closure.md`。

## T040：实际H01上的Poincare与Dirichlet梯度形式

四模块27声明，AUXILIARY，不提升P011。原完整光滑测试的线性运算和真实jet身份使span每个元素仍为单个测试。以L(x)φ(x)作测试，准确乘法导数及弱积分分部推出slab Poincare；真实value/gradient的连续性把估计传到H1闭包，未预设目标估计。

实际全梯度L2内积给连续对称Dirichlet形式，积分准确包含全部一阶分量。能量范数精确为零阶加梯度平方，Poincare给强制常数((2R)²+1)⁻¹；有界开集内部供应坐标slab，实际构造Lean OriginalForm的全部字段，仅对应原A1的空间与形式部分。原A1另要求的H2椭圆正则性尚未清偿。没有添加零阶质量项。节点H01成员、H2算子域/正则性、数值估计及连续热CE仍待。见`analysis/T040-poincare-dirichlet-form.md`。

## T041：Dirichlet算子的实际负Laplacian与完整分布图

四模块20声明，AUXILIARY，不提升原文覆盖。真实梯度Lp内积精确展开全部坐标一次，负Laplacian是实际H2 jet的纯二阶和之负值。完整弱导数身份给光滑测试Green恒等式，经H1闭包传至全部H01测试；由准确一阶截断构造能量元素，证明H2∩H01进入原实际形式算子域且operator=-Δ。

完整变分算子图双向等价于真实H01 jet满足对全部SpatialTest的分布-divgrad=f，未引入H2/谱截断等额外域限制。反向H2正则性和原域等式仍未证明；节点H01、H2点值、网格数值估计及连续CE仍待。见`analysis/T041-dirichlet-laplacian.md`。

## T042：凸域内缩、正支撑缓冲与实际H1构造

三模块24声明，AUXILIARY，不提升原文覆盖。真实centeredDilation及其逆映射构造原函数的内缩；开凸域中心与closure S的严格凸组合进入S，紧支集正向像给精确tsupport及正卷积缓冲。实际Fréchet链式导数与Lipschitz常数均证明。

全空间紧支Lipschitz函数的真实fderiv由紧支indicator控制进入L2，Rademacher和已证完整积分分部给真实WeakSobolevJet。零边界实际节点函数据此构造内缩H1 jet，value准确恢复同一内缩函数。尚未证明r→1的H1收敛或光滑卷积的H1收敛，故节点H01成员仍待；缓冲可依赖函数/中心/r，不是统一网格常数。见`analysis/T042-contracted-nodal.md`。

## T043：实际节点内缩的强H1收敛

四模块18声明，AUXILIARY，不提升原文覆盖。实际Lp平方范数积分和支配收敛给任意normed目标的强L2极限，共同紧支及统一函数/Lipschitz界给实际紧支Lipschitz jet的完整H1图拓扑收敛。

具体r_n=(n+1)/(n+2)内缩，逆像点趋于x；在实际单元内部导数为固定CLM，closure S外局部为零，有限零测骨架外真实fderiv收敛。支撑共同位于紧closure S，Lipschitz常数≤2C，故内部供应全部条件，实际nodalContractedSobolevJet趋于原nodalGlobalSobolevJet。C可依赖网格/节点值，仅用于极限。光滑卷积H1极限和最终H01成员仍待。见`analysis/T043-nodal-contraction-limit.md`。

## T044：真实光滑逼近与节点H01成员

五模块30声明，AUXILIARY，不提升原文覆盖。实际非负单位质量核卷积保持全局界/Lipschitz常数且有准确厚化支撑；完整弱积分分部证明实际fderiv(κ⋆f)=κ⋆fderiv f。Lebesgue微分和共同紧支界给真实光滑卷积的完整H1强极限。

真实Lp字段逐项限制保留全部弱导数身份及H1图拓扑收敛。紧含于开S的Lipschitz函数以实际SpatialTest逼近而进入原Dirichlet闭包，再由节点内缩H1极限和闭性，证明实际nodalLp属于H01及实际一致P1空间；最终单独处理空域，不预设零边界等于H01。公开几何为开凸域、FaceMatching/BoundaryFitted及边界顶点值零。H2点值/正则性、统一加权误差/投影和连续热CE仍待。见`analysis/T044-nodal-dirichlet.md`。

## T045：真实单纯形L2系数与参考逆估计

两模块15声明，AUXILIARY，不提升原文覆盖。真实单纯形上节点多项式的Lp类线性；连续多项式a.e.身份、开集正测度及单元内部稠密性恢复实际全部节点系数，故该映射单射。有限维反Lipschitz界内部供应正常数B(T)先于全部系数。

真实重心仿射坐标的CLM导数给实际节点多项式Fréchet导数，全坐标一阶fiber的真实L2类线性。该实际映射算子范数与系数反界给固定单纯形逆估计，正常数C(T)先于全部节点系数。尚未证明仿射缩放及形状正则族的统一h_K逆界，也未供应原加权逆估计；原文12/26。见`analysis/T045-reference-inverse.md`。

## T046：真实仿射换元与形状控制局部逆估计

六模块28声明，AUXILIARY，不提升原文覆盖。真实F(x)=Ax+b与J=|det A|>0给限制Lebesgue测度和积分换元；实际单元像、节点多项式复合身份及Fréchet链式法则给精确函数/梯度缩放。全坐标fiber范数比较与真实L2平方积分消去同一Jacobian，得到固定T的全部仿射像统一C(T)‖A⁻¹‖逆界。

真实内球ball(a,r)包含于物理单元时，以其两点逆像和参考单元界R内部推出‖A⁻¹‖≤4R/r。h≤κr给最终C(T,κ)/h，常数先于全部A/b/a/r/h/c。尚待把任意物理单纯形实际参数化为固定T的像，并完成原全网格加权逆估计；其他P1误差/投影/连续CE义务未清偿，原文12/26。见`analysis/T046-affine-inverse.md`。

## T047：所有单纯形的统一局部加权逆估计

两模块11声明，AUXILIARY，不提升原文覆盖。任意T/U的顶点差线性基给真实连续线性等价，准确平移使全部顶点映射，从而清偿所有物理单纯形的共同参考参数化。参考单元只依赖维数，形状常数C(n,κ)先于所有单元/尺度/系数。

实际单元乘子满足|w|≤Ws及s≤W|w|时，真实L2范数比较使归一化s精确消去，得到C(n,κ,W)/h的局部加权逆界，常数先于权/单元/多项式。另给任意实际AffineMap及其真实L2/梯度代表形式与完整积分形式。完整Vh的局部弱梯度识别、全网格求和、allowed权族比较和其余P1义务仍待；原文12/26。见`analysis/T047-weighted-simplex.md`。

## T048：完整一致P1状态的真实局部弱梯度

四模块20声明，AUXILIARY，不提升原文覆盖。任意子域的实际L2字段限制保留全部SpatialTest弱身份与任意阶完整jet。真实仿射函数的CLM导数和Lipschitz积分分部构造方向弱导数，完整测试唯一性识别任何实际H1 jet的全部一阶fiber。

开凸S中cell⊆closure S给interior cell⊆S，空域单独处理；真实零测边界使闭单元和内部受限测度相同。局部限制和仿射唯一性证明任意H1状态在闭单元上的实际梯度身份。原完整conformingSpace成员刻画给真正AffineMap p及其value/梯度a.e.公式，不需节点表示、FaceMatching或额外状态限制。全网格求和、allowed权比较及其余原P1依赖仍待，原文12/26。见`analysis/T048-local-gradient.md`。

## T049：完整一致P1空间的全域加权逆估计

三模块9声明，AUXILIARY，不提升原文覆盖。真实有限a.e.唯一分区与闭单元零测边界给全域积分精确求和；实际分片逆尺度乘子有单元a.e.公式，实际加权L2平方准确等于单元逆尺度平方积分之和。

完整H1一致P1状态的实际局部多项式／梯度身份与统一局部逆界给真实全域加权逆估计。正常数C(d,κ,W)先于全部域、网格、尺度、权及状态；不假设节点表示。仍显式要求内球形状控制和单元权比较，原allowed权族比较与原ℓ尺度对应及其余P1义务仍待；原文12/26。见`analysis/T049-global-inverse.md`。

## T050：原允许权族的完整一致P1逆估计

四模块20声明，AUXILIARY，不提升原文覆盖。固定C1 profile在紧凸闭域上的真实导数界供应统一空间Lipschitz常数；实际q^τ exp(±qρ)比值精确消去q^τ，得到两符号／所有τ的空间比较。定义真实单元直径及最大直径，hq≤1给统一单元常数exp L；hqmax条件推出全时刻条件。

原ℓ_K≤B diam(K)与真实内球形状比diam(K)≤κr_K供应ℓ_K≤Bκr_K。把以上内部证明的条件接入全域逆界，得到原eq:p1-weighted-inverse，C先于全部网格、权、时刻、τ、符号及完整H1一致P1状态。加权投影稳定性、H2插值／超逼近及其余P1与连续分析义务仍待，原文12/26。见`analysis/T050-allowed-inverse.md`。

## T051：原四类权的统一邻接分级

四模块16声明，AUXILIARY，不提升原文覆盖。实际共享顶点给邻接点距离≤2h；原正ℓ双侧比值控制给逆尺度因子的邻接比较。真实σ反演准确改变τ及符号，实际分片逆尺度在单元a.e.的身份给四类权的γ exp(2Lhq)分级。

定义并核对实际Γ_d及d=2、3数值，构造正常数δ≤1，使γ exp(2Lδ)≤(γ+Γ_d)/2<Γ_d。固定光滑profile内部供应L；hqmax≤δ给四类实际权全时刻统一分级，δ先于全部网格、尺度、权、τ、时刻及符号。由此到实际L2投影稳定性的DST证明仍待，原文12/26。见`analysis/T051-neighbor-grading.md`。

## T052：P1加权系数二次型的强制性

单模块9声明，AUXILIARY，不提升原文覆盖。有限系数型Σc_i e_i+(Σc_i)(Σe_i)在e_i=ω_i²c_i时，由真实偏差界与有限Cauchy–Schwarz得到下界μ(d,γ)Σ(ω_i c_i)²。原1≤γ<Γ_d严格推出μ=1−(d+1)(γ−1)²/(4γ)>0；任意局部正归一化a≤ω_i≤γa具有同一μ。

这里只证明完整代数引理，尚未识别该型与真实单元积分，也未证明实际L2投影稳定性。真实重心坐标矩、完整Vh节点对应和节点测试构造仍待；原文12/26。见`analysis/T052-coefficient-coercivity.md`。

## T053：真实重心坐标分布及一阶矩

单模块7声明，AUXILIARY，不提升原文覆盖。实际重心坐标与homothety作用公式给K∩{λ_i≥t}在0≤t<1时是顶点中心、比例1−t的真实缩放像。真实Lebesgue缩放定理给分布体积(1−t)^d volume(K)，并正确换成单元受限测度的real值。

非负坐标和为1给λ_i≤1；紧单元连续函数可积及实际layer-cake／区间幂积分给∫Kλ_i=volume.real(K)/(d+1)，端点1只按零测排除，含d=0。二阶矩、真实一致质量积分身份及完整投影稳定性仍待，原文12/26。见`analysis/T053-barycentric-distribution.md`。

## T054：真实二阶矩与一致 P1 质量积分

四模块19声明，AUXILIARY。真实layer-cake、顶点置换的实际Jacobian换元和非空内部给完整二阶矩：对角2 vol(K)/((d+1)(d+2))、非对角vol(K)/((d+1)(d+2))。真实有限双和积分得到∫K p_c p_e等于该体积因子乘p1CoefficientForm c e；真实平方积分有系数平方和的上下界，比例d+2。

T052强制性因此提升为真实单元积分估计，原阈值内非零c给∫K p_c p_(ω²c)>0；体积、局部权归一化和任意正负系数均准确保留。节点权与原实际四类权对应、完整Vh节点表示/测试及全域投影稳定性仍待，原文12/26。见`analysis/T054-simplex-mass-integral.md`。

## T055：原四类权的节点权构造与全域节点测试

四模块16声明，AUXILIARY。每个几何顶点的共享节点权取实际相邻单元正样本最小值，单元范围a_i/θ≤ω节点≤a_i保持局部分级θ。原四类权的样本使用实际指数权顶点值与明确单元因子；实际分片权只按单元a.e.身份比较，避免共享边界求和值混用。

固定profile和原γ<Γ_d内部供应统一δ与θ=(γ+Γ_d)/2<Γ_d，适用于全部网格、尺度、时刻、τ、符号及两类分片因子。节点平方加权零边界数据供应真正H¹₀一致P1测试，真实单元强制性可求和为全域节点状态的L²内积估计。完整Vh节点表示及最终加权投影仍待，原文12/26。见`analysis/T055-uniform-nodal-weights.md`。

## T056：真实加权范数与保留节点表示前提的统一投影界

六模块18声明，AUXILIARY。真实单元质量上界和实际分片积分给状态／节点平方权测试的全域加权范数界θ⁴(d+2)E及θ²(d+2)E。真实互逆有界乘子的L² Cauchy–Schwarz、正交投影测试与μE强制性推出投影范数常数θ³(d+2)/μ。E=0独立处理，正能量消去合法。

对原四类实际权内部构造有界倒数乘子，按单元／全域a.e.证明互逆，统一δ及θ=(γ+Γ_d)/2<Γ_d供应全部权比较。δ、C先于全部网格、权、时刻和输入。最终使用真实完整空间的正交投影，但显式保留该输出等于nodalLp f和边界节点f=0；完整Vh表示尚未证明，因此原投影结论仍不升级，原文12/26。见`analysis/T056-nodal-projection-estimate.md`。

## T057：完整 H¹₀ jet 的真实全空间零延拓

两模块8声明，AUXILIARY。域内紧支撑光滑状态与全空间测试的真实积分分部，通过H¹ jet拓扑闭包传递到完整H¹₀状态；由此实际L²零延拓在全空间的弱导数恰为原弱导数的零延拓，没有额外边界项。分量提取与零延拓交换，逐字段构造完整全空间H¹ jet，其标量值、各阶L²范数与限制回原域身份均已证明。

仅需开域和真实H¹₀闭包成员条件，不预设连续代表、节点表示或网格条件。完整一致P1空间的全局节点表示及零边界数据仍待；原文12/26。见`analysis/T057-dirichlet-zero-extension.md`。

## T058：完整一致 P1 空间的节点表示与原四类权投影界

四模块10声明，AUXILIARY。真实有界全空间弱梯度经光滑卷积、统一Lipschitz界及实际a.e.极限供应连续代表。完整H¹₀分片仿射状态的局部真实常梯度及零延拓满足该条件；连续代表在所有闭单元等于其仿射多项式，在域补集及边界为零。因此任意完整conformingSpace成员都有真实nodalLp表示及零边界节点数据，清偿T056显式前提。

allowed_weight_full_projection对原完整空间的实际L²正交投影成立，覆盖全部四类真实权和任意输入；δ/C先于网格、尺度、时间权、幂、时刻与输入，代表构造的网格/状态相关Lipschitz常数不进入统一估计。原eq:p1-weighted-projection已证明；完整prop:p1仍需H²插值及超逼近等义务，原文12/26。见`analysis/T058-full-weighted-projection.md`。

## T059：经典导数控制下的真实节点插值误差

三模块13声明，AUXILIARY。实际仿射内球导数界和节点插值仿射再现给误差2R及G+4R/r。真实一阶Taylor仿射多项式与凸集均值定理，在Df为L-Lipschitz时给单元节点函数误差2Lh²、梯度误差(1+4κ)Lh；真实内球与h≤κr显式保留。积分通过实际连续性/可积性得到带真实单元体积的平方误差界，并使用项目真实Euclidean一阶fiber。

真实二阶Fréchet导数的点态界可供应Df的Lipschitz性。此阶段只对经典导数满足这些条件的函数成立，未以此代替一般H²弱状态的原插值结论。允许权平方乘P1状态的导数控制及加权超逼近仍待；原文12/26。见`analysis/T059-classical-nodal-errors.md`。

## T060：闭单元内在导数与真实权乘仿射插值误差

两模块13声明，AUXILIARY。真实HasFDerivWithinAt连接函数与导数字段，在闭凸单元内部完成Taylor及节点误差2Lh²/(1+4κ)Lh，不附加边界外可微假设。实际乘积w·p的域内导数为wDp+pW，由真实导数字段界及Lipschitz性给P L₂+2||Dp||L₁，进而得到乘积节点值与梯度误差；单元内部明确等于真正fderiv。

真实域内二阶字段界可供应W的Lipschitz常数。允许权σ²的统一实例、P到实际L²量转换与全域加权超逼近仍待；一般H²插值也未冒充完成，原文12/26。见`analysis/T060-within-affine-product.md`。

## T061：实际允许权平方的域内导数与乘积节点误差

三模块10声明，AUXILIARY。真实平方权等于2ρ/2τ指数权，给实际闭域一、二阶fderivWithin及其HasFDerivWithinAt身份；固定C先于q、τ、符号及空间点，导数界Cqσ²/Cq²σ²。在原开凸紧闭包设定和hq≤1下，profile Lipschitz及真实均值定理供应锚定顶点的Cqσ²(a)一阶界和Cq²σ²(a)导数字段Lipschitz界。

代入真实仿射状态p，得节点值误差2Cσ²(a)(q²P+2q||Dp||)h²及形状控制下导数字段误差(1+4κ)Cσ²(a)(q²P+2q||Dp||)h，实际TimeWeight乘子平方身份已证明。P到L²、倒数权及全域超逼近仍待；原文12/26。见`analysis/T061-squared-weight-errors.md`。

## T062：真实加权单元残差及实际导数积分界

四模块10声明，AUXILIARY。真实节点平方和构造P并由精确质量下界给P²|K|≤(d+1)(d+2)∫p²；真实CLM/fiber范数比较将q²P+2q||Dp||转成单元L²状态/梯度能量。正连续权的真实积分比较把点态节点误差转成σ倒数加权积分，未保留P额外前提。

原允许σ²p实际残差满足值平方误差≤C h_K⁴(q⁴∫σ²p²+q²∫σ²|∇p|²)，梯度平方误差≤C h_K²同能量；C先于网格、q、τ、符号及状态。真实内球/形状与hq≤1保留；零测边界将域内字段识别为实际fderiv的a.e.积分。完整状态全域识别、弱梯度和网格求和仍待，原文12/26。见`analysis/T062-weighted-local-errors.md`。

## T063：完整状态的全域节点残差及实际积分求和

六模块13声明，AUXILIARY。真实全域节点残差在闭单元及内部邻域等于局部残差，零测骨架给实际fderiv身份；所有实际加权被积函数可积，精确网格求和得值h⁴/梯度h²乘q⁴状态与q²梯度能量，统一C无单元个数依赖。

完整V_h状态内部供应零边界节点代表及真实弱梯度身份，最终右端使用原H¹ jet的实际Lp状态/弱梯度，真实加权节点测试属于完整H¹₀一致空间。左端仍为实际残差fderiv积分；残差H¹/弱梯度、ℓ⁻¹项与投影组合尚待，原文12/26。见`analysis/T063-global-nodal-errors.md`。

## T064：真实弱残差与原允许乘子范数

六模块9声明，AUXILIARY。只在实际支持集要求系数有界/Lipschitz的乘积论证，给零边界节点残差真实紧支撑全局Lipschitz性；真实弱导数及限制构造完整H¹ jet，字段a.e.等于实际残差及Euclidean梯度。成员资格常数不进入统一误差常数。

真实Lp乘子差值与原允许σ/倒数ξ平方seminorm身份，使完整V_h任意状态内部得到I∈V_h和真实弱残差e，值/梯度加权范数平方分别≤C h⁴/Ch²乘(q⁴||σu||²+q²||σ∇u||²)。C先于网格、时间权、τ、时刻、符号与状态；ℓ⁻¹项、投影组合及残差H¹₀身份仍待，原文12/26。见`analysis/T064-weak-nodal-norms.md`。

## T065：原尺度残差与节点超逼近

见 [T065规格](analysis/T065-scaled-nodal-norms.md)。五模块7声明：真实ℓ⁻¹残差和同一I/e三平方范数界，准确原弱N范数及原9.26-eq10/11；统一常数先于网格/权/状态。投影测试eq:testsuper、H¹₀残差资格及一般H²插值未宣称完成；AUXILIARY，原文12/26。

## T066：原完整P1投影测试超逼近

见 [T066规格](analysis/T066-projected-superapproximation.md)。三模块6声明完成真实Π_h(σ²u)−σ²u弱H¹误差及原eq:testsuper，原γ<Γ_d阈值、尺度比较、统一δ/C和完整V_h保持；接入既有GalerkinSuperapprox并以弱导数唯一性识别canonical jet。未将该接口原有hw蕴含误记为A2已清偿。一般H² N3等仍待；AUXILIARY，原文12/26。

## T067：原H¹₀允许权保持性

见 [T067规格](analysis/T067-dirichlet-weights.md)。四模块15声明从真实一阶弱乘积与连续H¹算子、光滑测试乘积及闭包不变性证明全部H¹₀状态的允许权保持；原SmoothOnClosure无需域外延拓。平方权残差的实际H¹ jet由其值身份获得H¹₀资格。仅完成m=1能量空间保持部分，未宣称算子域/交换子或完整A2；一般H²逼近仍待，原文12/26。

## T068：原Dirichlet算子乘积与允许权域保持

见 [T068规格](analysis/T068-dirichlet-operator.md)。三模块10声明在完整弱测试上得到真实负Laplacian乘积公式；内部真实一阶、二阶导数乘子及H¹₀闭包保持，经原form-operator图刻画推出全部实际算子域的允许权保持。无H²正则前提，不缩小原域；统一交换子及A1正则仍待，AUXILIARY，原文12/26。

## T069：原Dirichlet允许权统一交换子

见 [T069规格](analysis/T069-dirichlet-commutator.md)。三模块12声明将真实修正项的相对导数界、实际原算子交换子身份及内在H¹权共轭组合，得到全部原域状态的C(q²||z||+q||∇z||)界。常数先于所有权参数；σ及倒数的实际域资格均内部清偿，无H²正则前提。结合T067/T068完成该模型m=1 A2；A3、A1正则及完整Appendix A仍待，AUXILIARY，原文12/26。

## T070：原Dirichlet形式的A3加权估计

见 [T070规格](analysis/T070-dirichlet-form.md)。三模块10声明从真实平方权弱梯度恒等式、Cauchy–Schwarz及Young得到原N范数上下界；原scalarForm经同一H¹₀能量实现准确识别。原SmoothOnClosure内部给统一导数系数，全部原状态的权保持资格已清偿；c=1/2，上界常数1，下界C先于全部权参数。A1的H²正则及完整Appendix A仍待，AUXILIARY，原文12/26。

## T071：原Dirichlet允许权接口组装

见 [T071规格](analysis/T071-dirichlet-data.md)。两模块3声明准确识别H² jet低阶字段与原H¹域jet，内部供应原AllowedWeightData及双符号AllowedFamily所有A2/A3字段。统一常数先于全部权参数；原A1的H²域嵌入明确保留为前提，未新增闭包公理或宣称正则性已证。AUXILIARY，原文12/26。

## T072：凸单元光滑函数的均值 Poincaré

见 [T072规格](analysis/T072-convex-poincare.md)。四模块11声明以真实均值平方恒等式、线段FTC、L² Cauchy–Schwarz和仿射体积雅可比，证明任意正体积紧凸K上真实C¹函数的均值误差≤(2^d/2)D²乘实际导数平方积分。半线段、两点差及全部Fubini可积性均证明；未将其冒充一般弱H¹/H²结果，后续仍需局部卷积穷竭和真正逼近。AUXILIARY，原文12/26。

## T073：原凸域的真实弱 H¹ 均值 Poincaré

见 [T073规格](analysis/T073-convex-weak.md)。五模块21声明以真实局部卷积、原弱导数坐标能量、L²双差Fatou与显式内部紧凸穷竭，证明原有界开凸域全部H¹ jet的均值误差≤(2^d/2)D²||field 1||²。零延拓仅作L²卷积，全部弱测试留在原域；无边界迹、光滑状态或全空间H¹延拓前提。一般H²仿射逼近及原B1/B2仍待，AUXILIARY，原文12/26。

## T074：原凸域全部弱 H² 状态的齐次仿射逼近

见 [T074规格](analysis/T074-h2-affine.md)。五模块34声明从真实平均弱梯度构造实际仿射 p 与零均值弱 H¹ 残差 r，两次原凸域弱 Poincaré 给 `||r||+D||∇r||≤d(2^d+1)D²||field₂u||`。真实 Hessian 坐标和使用明确 d² 上界；无光滑代表、全空间延拓或零迹前提。物理面迹校正、原完整 B1/B2/P1 尚待，AUXILIARY，原文12/26。

## T075：全部弱区间 H¹ 类的实际迹与乘积端点积分

见 [T075规格](analysis/T075-weak-trace.md)。五模块25声明从原全部弱 Hilbert H¹ 图证明连续代表存在唯一，构造实际有界线性迹算子及端点 FTC；标量积分分部给两端点显式公式。乘积端点积分有实际 L² 资格、代表不变性及 `(2/L)||f||²+2L||v||²` 上界，并在真实弱切片上等于其连续代表的端点。原多维弱身份到切片的证明、坐标拆分及物理面校正仍待；AUXILIARY，原文12/26。

## T076：原乘积域完整弱导数与实际 L² 面迹

见 [T076规格](analysis/T076-weak-slices.md)。五模块16声明以真实张量测试、全部可积 Fubini 和横向基本引理给逐测试切片身份，再用实际 L² 测试对空间的可分性取得对所有测试共同的满测集。原乘积域任意弱 L² 数据因此拥有真正弱切片及连续代表的双端点；实际面 L² 类满足正确 2/L、2L 估计。长方体坐标拆分及物理面仿射校正仍待；AUXILIARY，原文12/26。

## T077：原欧氏长方体的真实弱面迹

见 [T077规格](analysis/T077-box-face.md)。五模块42声明证明实际坐标拆分、平移及限制体积乘积身份，将原全部弱坐标导数传输到已验收的全弱切片定理。原长方体真实双面 L² 迹保留 2/L、2L 尺度；对全部真实 H¹ jet 给全梯度界，并证明连续代表的迹就是实际面限制。任意物理面集合的仿射核校正及统一 B1/B2 尚待；AUXILIARY，原文12/26。

## T078：真实面迹线性结构与闭面仿射核校正

见 [T078规格](analysis/T078-affine-face.md)。七模块41声明证明实际乘积端点迹与原长方体迹的线性性，实际仿射类及全弱导数、闭面核的精确识别和有限面集合统一的核校正。单位立方体上用原面迹平方和控制真正 L² 与全梯度误差，常数仅依赖维数；一般固定盒子的中间常数不宣称网格统一。与原全部 H² 逼近、物理零迹及侧长统一缩放的组合尚待，AUXILIARY，原文12/26。

## T079：参考立方体全部弱 H² 的边界仿射逼近

见 [T079规格](analysis/T079-unit-boundary.md)。四模块15声明将真实全弱 H² 逼近、实际面迹线性身份及闭面核校正组成参考单位立方体上的完整零迹仿射逼近：任意全部弱 H² 状态和任意所选闭面集合，常数仅依赖维数，残差实际 L² 与全梯度由原 Hessian 半范数控制。直接输出实际仿射多项式与真实 H¹ 残差。原物理尺度 h² 的统一缩放与 B2 尚待，AUXILIARY，原文12/26。

## T080：物理盒仿射多项式与真实面迹缩放

见 [T080规格](analysis/T080-box-scaling.md)。四模块35声明构造实际正对角同构与平移盒图，证明真正行列式、开闭盒及闭面的精确对应、Lebesgue 换元。全部仿射多项式的真实 L² 值、完整梯度与实际面迹满足正确体积／横向雅可比缩放，并给 h/κ≤边长时的统一 H¹ 缩放上界。等价路线将全部弱 H² 逼近留在物理域，仅缩放有限维仿射校正；不增加原状态假设。最终物理统一 h² 组合及 B2 仍待，AUXILIARY，原文12/26。

## T081：原 Lemma B.1 的统一物理 h² 边界仿射逼近

见 [T081规格](analysis/T081-physical-boundary.md)。六模块15声明组合物理原弱迹界、参考有限面核校正、真实仿射缩放及物理凸域全部弱H²逼近，给原 B.1：常数仅依赖维数和侧长可比界，先于全部盒子、h、面集合与原全部弱H²状态；输出整个所选闭面消失的实际仿射 p 和真实 H¹ 残差，实际误差≤Ch²乘原Hessian半范数。另证明两非平行面消去全部仿射核及原角点齐次界。原稿不变，仅调整等价证明路线。固定提交已获独立PAPER验收，P025完整完成，原文13/26；B2仍待。

## T082：全局 Dirichlet 状态的真实局部面零迹

见 [T082规格](analysis/T082-dirichlet-face.md)。四模块16声明证明实际 L² 与完整弱图空间限制连续、真正盒面迹连续，并以原紧支撑光滑测试在物理面零和闭核包含图闭包，推出全部原H¹₀状态的局部面零迹。限制/截断交换后，原全部H²∩H¹₀状态自动满足B1局部零迹，实际局部Hessian限制范数给统一h²边界仿射逼近，无新增迹或光滑假设。原FD矩重构及B2全局加权组合仍待；AUXILIARY。

## T083：原允许权族的真实局部边界仿射逼近

见 [T083规格](analysis/T083-weighted-local.md)。四模块9声明证明真实乘权与子域限制交换、双向锚点界及实际允许权的盒内统一比较，再对原全部H²∩H¹₀状态给实际加权局部仿射误差≤Ch²乘原加权Hessian局部范数。固定光滑轮廓内部供应Lipschitz界，hq≤1内部供应权比较；常数先于全部盒、h、时间权、周期、幂次、正负号及状态。真实FD矩重构和有限重叠全域组合仍待，AUXILIARY，原文13/26。

## T084：真实平方积分与笛卡尔有限重叠的全域组合

见 [T084规格](analysis/T084-patch-assembly.md)。三模块16声明证明真实有限覆盖／重叠的平方L²估计，实际各向异性整数格点扩张块的重数界`(2r+1)^d d!`，以及局部加权h²估计到全域估计的`sqrt(2M)`组合。常数不含网格总单元数；实际FD局部再现／稳定性及其索引、支撑进入笛卡尔块的实例仍待。AUXILIARY，原文13/26。

## T085：实际 Kuhn 单元与顶点星支撑

见 [T085规格](analysis/T085-kuhn-stars.md)。三模块24声明从真实上三角同构构造前缀顶点单纯形，经坐标排列、正对角缩放与平移得到原Kuhn单元，证明实际顶点与步进公式及闭网格盒包含。共同顶点内部推出整数格点相差至多1；完整无限格网星并集等于有限紧单元之并，紧且可测、位于固定扩张块，有限单元族的实际星重数≤`5^d d!`。全部网格覆盖／不交、帽函数、矩条件与Qh仍待；AUXILIARY，原文13/26。

## T086：真实有限 Kuhn 网格覆盖与几乎处处分割

见 [T086规格](analysis/T086-kuhn-partition.md)。四模块34声明以实际相邻坐标差重构参考凸包，证明有序坐标刻画；真实排序与floor选出有限格点／排列，证明整个开域点态覆盖。内点正向扰动给严格坐标界与严格排列次序，证明全部不同格点／排列单元内部不交；结合已证边界零测性得到真实有限网格几乎处处唯一分割。实际有限索引同时内部供应星重数≤`5^d d!`。帽函数、矩和Q_h仍待；AUXILIARY，原文13/26。

## T087：实际 Kuhn 公共面与连续 Dirichlet 节点帽函数

见 [T087规格](analysis/T087-kuhn-conforming.md)。六模块43声明用实际顶点坐标／坐标差的整数宽度证明公共面匹配，以正重心支撑的边界坐标等式证明物理边界贴合；内部构造真实SimplicialPartition。实际Kronecker节点数据拼接出连续内部帽函数及其L²类，属于原H¹₀图闭包；单元内精确为局部重心坐标，非相邻单元为零，拓扑支撑位于实际有限节点星及共享顶点星块。节点矩、载荷提升、Q_h与原FD/B.2仍待；AUXILIARY，原文13/26。

## T088：实际内部节点帽函数中心对称与零一阶矩

见 [T088规格](analysis/T088-kuhn-first-moment.md)。四模块16声明以真实逆序排列和原点`2a-z-1`证明网格单元中心反射公式，内部整数节点保证所有关联及反射单元均属于实际有限网格。重心坐标的真实仿射重标号给有限域零延拓帽函数全空间中心对称；明确证明向量一阶矩可积后，通过反射换元和物理域外零得到原`∫_Ω(x-x_i)φ_i=0`。零阶矩、载荷、Q_h及FD/B.2仍待；AUXILIARY，原文13/26。

## T089：实际内部节点质量与完整仿射矩再现

见 [T089规格](analysis/T089-kuhn-moments.md)。四模块15声明证明实际开盒体积、Kuhn单元平移体积身份及内部节点每个排列／顶点位置的唯一有限关联。真实单元积分及全网格分割得到原零阶矩`∫_Ωφ_i=∏δ_j`，与已验收零向量一阶矩组合，证明全部实际仿射p的归一化矩再现`(∏δ_j)⁻¹∫_Ωpφ_i=p(x_i)`，真正可积性内部供应。载荷右逆、稳定性与FD/B.2仍待；AUXILIARY，原文13/26。

## T090：原完整内部节点空间上的真实 L² 载荷右逆

见 [T090规格](analysis/T090-kuhn-loadlift.md)。五模块28声明从真实重心坐标二阶矩计算实际载荷多项式的双对偶积分，定义只使用内部顶点的真实有限网格分片载荷，证明原局部公式几乎处处成立及真正L²/积分成员。实际内部节点质量给归一化矩右逆，再以完整有限索引`∏Fin(N_j−1)`及实际物理点单射构造任意离散向量的L²载荷，证明整个原有限空间上的`J_h L_h=Id`和J_h满射。网格一致加权稳定性、刚度身份、完整FD/B.2仍待；AUXILIARY，原文13/26。

## T091：实际重构与载荷的网格一致无权 L² 界

见 [T091规格](analysis/T091-kuhn-norm.md)。五模块24声明构造原有限帽和重构及其真实L²类，计算实际局部载荷精确平方积分，并以内部点单射和真实帽质量把单元顶点质量精确组装成原`E(f)=(∏δ_j)∑f_a²`。同一有限分割给真实全域重构界`E/(d+2)≤‖R_hf‖²≤E`及同一右逆载荷界`‖L_hf‖²≤(d+2)E`，常数与网格大小/长宽比无关。全允许权族加权界、局部Q_h和FD/B.2仍待；AUXILIARY，原文13/26。

## T092：原允许权族的实际重构与载荷加权稳定性

见 [T092规格](analysis/T092-kuhn-allowed-stability.md)。八模块18声明由实际紧单元积分、真实重构/载荷公式和精确加权节点质量，得到原物理域上的三项加权L²平方界。固定原光滑轮廓和hq≤1内部供应包含边界顶点的实际权比较；最终统一C先于所有网格、h、时间权及周期T、幂次、符号和完整离散状态。严格使用已接受的同一R_h及L²右逆载荷，不增加节点数或长宽比因子。局部Q_h、刚度和完整FD/B2仍待；AUXILIARY，原文13/26。

## T093：实际 Q_h 的局部 L² 稳定性与裁剪矩形邻域

见 [T093规格](analysis/T093-kuhn-local-projection.md)。四模块22声明严格定义原Q_h=R_hJ_h；真实帽质量与Cauchy–Schwarz、实际P1质量及|K|≤prodδ给全部原L²状态的局部积分/范数界，常数1，并证明a.e.局部数据决定K上全部Q_h值。实际域裁剪radius-2邻域内部包含活动帽非零支撑，是真正开盒、各向宽度在δ_j到5δ_j之间、重数≤5^d d!。明确为一致加宽块，不冒充原最小块；一般局部定理保留任意支撑容纳块。局部仿射再现、梯度逆界和完整FD/B2仍待；AUXILIARY，原文13/26。

## T094：原完整 Dirichlet H² 状态的实际局部仿射再现

见 [T094规格](analysis/T094-kuhn-local-affine.md)。四模块14声明证明实际内部顶点完整枚举、原仿射L²类的J_h矩及Q_h闭单元再现、真实减法线性性，严格构造裁剪块物理闭面并覆盖中心单元的全部边界点。原全部弱H²∩H¹₀状态自动给局部边界相容仿射p、真正弱H¹残差及统一h²估计，并内部保证实际Q_hp=p；常数仅依赖维数和步长可比界，真实局部Hessian范数保留。梯度逆界及完整FD/B2仍待；AUXILIARY，原文13/26。

## T095：实际 Kuhn 重构的 Dirichlet 弱梯度与统一逆估计

见 [T095规格](analysis/T095-kuhn-weak-inverse.md)。四模块17声明以实际坐标置换等距、正对角缩放给真实Kuhn仿射逆映射界κ/h，清偿网格统一L²逆估计的几何前提。原同一R_h严格等于已证nodalLp，物理边界零数据给原H¹₀图闭包资格，并构造值完全相同的真实弱H¹ jet；原局部弱唯一性证明其完整梯度等于实际单元P1梯度。由真实局部范数身份得原R_h弱逆界，组合原J_h与实际局部Q_h界得全部原L²状态的Q_h局部梯度稳定性。常数仅依赖d、κ，完整FD/B2仍待；AUXILIARY，原文13/26。

## T096：实际 Q_h 的原全状态无权局部误差

详见 [T096 分析](analysis/T096-kuhn-local-error.md)。`cartesianKuhn_h2_local_error` 对所有原弱 H²∩H¹₀ 状态、实际有限 Kuhn 单元和正可比网格证明真实值及弱梯度的局部 h² 误差，右侧为同一原 Hessian 在实际加宽裁剪块的 L² 范数。C只依赖固定维数与κ，先于全部网格、h和状态选取。原仿射再现、真实限制 jet 唯一性、实际 Q_h 梯度逆界均内部使用已证结论；无额外状态假设。四模块13声明，AUXILIARY；允许权及全域求和仍待，B.2/FD不提升，原文13/26。

## T097：原 Lemma B.2 的全状态允许权逼近

详见 [T097 分析](analysis/T097-kuhn-weighted-error.md)。四模块7声明中最终 `allowed_weight_cartesianKuhn_approximation` 直接给原实际Q_h的全域加权值差及完整弱梯度差≤Ch²乘原加权Hessian范数，对全部原H²∩H¹₀和允许权、两种符号、任意幂/时间/周期统一。固定原轮廓C¹正则性给实际裁剪块统一权比较，真实局部误差与实际有限重叠内部组装；常数先于全部网格、h、权参数和状态选择。固定环境S允许Ω_g⊆S，原Ω_g=S矩形是原文实例，未增加原假设。保留统一加宽裁剪块的等价证明路线。固定提交a9ca6fccf19cc677a4a60b07f373eb533df9d502已获独立PAPER验收，P026完整完成且无额外前提，原文14/26。FD/P012及其余命题不自动提升。

## T098：实际 Kuhn 弱刚度的精确单元差分展开

详见 [T098 分析](analysis/T098-kuhn-stiffness-cells.md)。两模块9声明从实际物理顶点差和真实仿射导数证明坐标差商公式，完整弱梯度的局部积分及全域原Dirichlet scalarForm严格等于真实单元体积加权相邻节点差商配对之和。输入为全部原内部节点状态，真实H¹₀重构、完整DerivativeFiber、闭单元零测边界及有限积分分割保持不变。AUXILIARY；全局坐标边重排、差分分部求和和完整FD刚度仍待，FD/P012不提升。

## T099：原弱刚度的精确坐标边组装

详见 [T099 分析](analysis/T099-kuhn-stiffness-edges.md)。三模块13声明证明原零边界数据在有限格网掩码平移下的真实和不变，严格识别Kuhn相邻差商为坐标前向差商；固定排列的前缀平移与π换元去除排列依赖，真实体积平移不变及排列体积总和给原物理权∏δ_j。最终原Dirichlet scalarForm(R_hf,R_hg)精确等于完整坐标边差商配对，全部原独立状态及边界层保留。AUXILIARY；原2d+1点Laplacian分部求和和完整FD刚度仍待，FD/P012不提升，原文14/26。

## T100：原标准差分 Laplacian 的精确刚度恒等式

详见 [T100 分析](analysis/T100-fd-stiffness.md)。三模块14声明证明真实有限格网的零边界分部求和，并由内部节点到半开盒的实际单射去除且仅去除零项。原2d+1点Laplacian与原物理节点配对接入真实坐标边能量，最终精确等于同一原H¹₀重构上的Dirichlet scalarForm，即eq:fdstiffness。全部正步长、原独立状态及完整边界项保留，无额外可比性条件。AUXILIARY，完整FD/P012仍待实际测试、观察和接口组装，原文14/26。

## T101：原FD对角测试的精确结构与允许权质量等价

详见 [T101 分析](analysis/T101-fd-diagonal-test.md)。两模块15声明直接实现原全节点空间的σ²线性乘子，证明相对原物理内积的自伴性、正定性、精确加权能量和逆权能量身份。真实零延拓乘法与原节点插值严格相容，点函数及Lp版本均为实际R_h(Tσf)=I_h(σ²R_hf)，实际残差精确对应已验收nodalProductResidual。组合真实允许权质量界得原eq:test-norm，全权族、周期、网格和状态统一。时间导数、周期性及超逼近和观察仍待；AUXILIARY，完整FD/P012不提升，原文14/26。

## T102：原FD测试算子的真实时间导数和统一估计

详见 [T102 分析](analysis/T102-fd-test-time.md)。三模块12声明通过真实有限对角系数到连续算子的连续线性映射，证明原σ²测试的算子范数导数；同一q端点匹配和周期性精确传给原测试。原对数导数界、紧闭包轮廓实际点值界及真实质量比较给eq:testtime。固定β、τStar后，C先于全部网格、周期、时间权、时间、两符号和完整状态；原允许范围|τ|≤τStar保留。AUXILIARY14/26，超逼近和观察仍待，FD不提升。T101残差为论文残差的负值，后续弱jet接口显式处理方向。

## T103：原Kuhn测试的真实统一形状及节点代表唯一性

详见 [T103 分析](analysis/T103-kuhn-test-geometry.md)。三模块8声明通过参考单纯形真实内接球及实际仿射逆界，构造全部物理Kuhn单元的统一半径r₀h/κ内接球，真实cellDiameter/maxDiameter≤(d+1)h，形状常数先于全部网格。两个真实nodalLp相等经局部多项式连续性推出所有实际顶点值相等，因此节点乘法与代表选择无关。原R_h全状态的实际conformingSpace资格内部证明。为随后原超逼近清偿几何和代表前提，AUXILIARY14/26，FD仍待。

## T104：原FD对角测试的完整弱超逼近

详见 [T104 分析](analysis/T104-fd-test-super.md)。三模块5声明将真实全状态弱乘积残差落实到指定原节点数据，显式取论文残差方向，并组合零阶与梯度界为完整H¹权范数。实际Kuhn统一内球、直径和全状态conforming资格均内部供应。固定原物理域、ρ、κ后先选ε及C，再量化全部网格、权族、两符号、时间和完整状态，得到原eq:testsuper。T101/T102的真实对角算子不变；观察及完整FD接口组装仍待，AUXILIARY14/26。

## T105：原FD节点观察及真实重构区域界

详见 [T105 分析](analysis/T105-fd-observation.md)。三模块15声明由实际帽函数闭节点星和真实单元距离界、原观察域紧包含，证明原重构在ω₀上只依赖ω内节点。实际控制空间是ω内节点子类型，B为零延拓、B*为限制；原物理配对和真实控制加权平方和身份完整证明。将实际区域Lp身份与全允许权质量界组合得eq:observationinterface，常数/阈值先于全部网格权族状态。完整FD数值接口组装仍待，AUXILIARY14/26。

## T106：原FD物理Hilbert空间及真实控制伴随

详见 [T106 分析](analysis/T106-fd-physical-spaces.md)。三模块23声明从正物理质量内积构造真正有限维完备状态/控制Hilbert空间，范数平方严格等于原加权节点平方和。原零延拓/限制成为实际连续算子，Hilbert adjoint(B)=B*由原物理配对证明。原允许权观察界已改写为这一真实伴随的加权Hilbert范数，无网格依赖范数等价常数。重构质量伴随及完整数值接口装配仍待，AUXILIARY14/26。

## T107：原FD重构、质量伴随与载荷接口

详见 [T107 分析](analysis/T107-fd-mass-interface.md)。三模块19声明构造同一原物理Hilbert空间上的实际重构连续线性映射及单射性，证明真实Hilbert伴随逐节点严格等于原归一化帽函数积分。原Reconstruction接口的R/J/Q/G与已验收实际构造完全一致；原LoadInterface取F=X、Γ=Id和同一真实L²载荷，并证明兼容性及I=Id右逆。完整FD数值接口组装仍待，AUXILIARY14/26。

## T108：同一原物理Hilbert测试的完整WeightedTest接口

详见 [T108 分析](analysis/T108-fd-weighted-test.md)。三模块14声明构造真实物理Hilbert平方权测试及其算子范数导数，证明同一原节点公式、周期端点、二次配对导数、对称与非负。完整WeightedTest明确使用同一实际测试/导数，实际时间和超逼近界内部组合，弱jet值唯一性识别原残差及重构，常数先于全部网格、周期、允许权和两符号。完整FD其他数据装配仍待，AUXILIARY14/26。

## T109：原物理刚度、加权范数与统一稳定性

详见 [T109 分析](analysis/T109-fd-physical-numerics.md)。三模块19声明把原差分Laplacian构造为同一真实物理Hilbert连续算子，证明原精确刚度、自伴与非负。状态/控制实际权范数具有正定性和原权同质性，原测试严格正；同一RH、载荷与测试的无权/全允许权界接入同一接口，统一常数先于全部网格和权族。完整FD统一装配及N3接口仍待，AUXILIARY14/26。

## T110：原B.2逼近接口与真实FD数值数据组装

详见 [T110 分析](analysis/T110-fd-approximation-interface.md)。两模块4声明由原完整B.2和hq≤1严格推出完整H¹能量/值误差，保持a_E=Ch、a₀=Ch²；同一实际Q_h误差jet经弱值唯一性接入WeightedApproximation。原数值数据在同一真实A/R/J/载荷/B*及实际权范数上统一组装，η_A=0，阈值及全部常数先于网格、周期、权族与两符号。D(A)≤H²明确保留为原A1连续前提，不冒充已证具体H²正则性或完整FD/P012。AUXILIARY14/26。

## T111：原全P1空间的完整加权测试接口

详见 [T111 分析](analysis/T111-p1-weighted-test.md)。实际全P1超逼近与原Galerkin测试时间性质组合为完整WeightedTest，明确算子与导数均为同一实际Pi_h(σ²z)构造。阈值与正时间/空间常数先于全部原分级网格、周期、时间权和两符号；有限测度由紧闭包内部供应。原全H²逼近仍待，不提前提升P1/P011。AUXILIARY14/26。

## T112：低维光滑状态的真实L² Hessian节点值误差

详见 [T112 分析](analysis/T112-p1-h2-nodal.md)。二阶Taylor积分余项、真实收缩Jacobian及可积r^(−1/2)核给d≤3的平均Taylor余项；同一实际仿射多项式及节点插值给闭单纯形上∫|f−I_Kf|²≤16D⁴∫‖D²f‖²，保留真实L² Hessian，自动证明体积正性。两模块15声明；当前只在光滑类证明，弱H²闭包、梯度及全局权估计仍待。AUXILIARY14/26，P011不提升。

## T113：光滑状态的真实L² Hessian节点梯度误差

详见 [T113 分析](analysis/T113-p1-h2-gradient.md)。同一平均Taylor多项式的实际平均梯度、逐坐标原均值Poincare及真实内球仿射逆界，给d≤3的完整梯度平方误差≤(2^d d+128κ²‖derivativeOneFiber‖²)D²乘实际二阶张量L²积分。单模块5声明；与T112结合完成光滑类局部值/梯度界，常数只依赖维数与形状。弱jet Hessian识别、弱H²闭包和全局权逼近仍待，AUXILIARY14/26。

## T114：原弱 Hessian 的真实局部卷积与节点误差界

详见 [T114 分析](analysis/T114-weak-hessian.md)。真实局部弱链经两次分部积分识别实际卷积二阶张量，固定维数坐标重构和L²收缩给可积性及原field₂控制；全部原弱H² jet自动供应链，零延拓仅为L²数据。组合真实光滑节点值/梯度估计，常数对核及半径统一，保留实际支撑须在原域内的条件。四模块11声明，连续节点代表、边界极限及全局允许权逼近仍待；AUXILIARY14/26，P011不提升。

## T115：原弱 H² 的真实内部强光滑逼近

详见 [T115 分析](analysis/T115-strong-h2.md)。真实L² Fatou与平行四边形身份给强收敛准则，实际缩小核的收缩与a.e.收敛推出全部L²输入的强收敛；原局部弱链和内部支撑缓冲进一步给全部原弱H² jet的同一C∞卷积在内部紧集上值、全部一阶/二阶分量同时强收敛。四模块10声明，无光滑代表或全空间Sobolev延拓前提；连续节点代表、边界适配和全局权逼近仍待，AUXILIARY14/26。

## T116：低维原弱 H² 的真实内部连续代表

详见 [T116 分析](analysis/T116-h2-continuous.md)。实际低维 L² Hessian 点值估计、固定张量坐标重构和一致 Cauchy 准则，将同一原弱 H² 卷积序列转为内部紧凸集上的连续一致极限；局部闭球拼接给任意开域上原全部 d≤3 弱 H² 的单一连续代表、a.e. 身份、每个内部点的实际卷积极限及代表唯一性。五模块14声明，无预设点值或连续代表；闭包边界延拓、零边界节点和全局允许权插值仍待，AUXILIARY14/26，P011不提升。

## T117：真实向内收缩的全 L² 强连续性

详见 [T117 分析](analysis/T117-inward-l2.md)。实际仿射 Jacobian 给全 L² 拉回资格、精确平方范数和统一维数界；真实能量收敛/Fatou准则与实际光滑卷积密度推出任意 L² 代表的向内拉回强收敛。全部 k 阶实际导数缩放与同时变化近似序列的强极限均证明，不假定原任意代表点态收敛。五模块17声明；闭域弱 H² 光滑逼近和边界连续代表仍待，AUXILIARY14/26，P011不提升。

## T118：原弱 H² 的闭域强光滑逼近与连续代表

详见 [T118 分析](analysis/T118-h2-closure.md)。真实收缩闭包的紧支撑缓冲给状态无关核序列；同一实际向内卷积在整个闭包上对原全部弱 H² 的值、全部一/二阶分量强 L² 收敛，零延拓仅作为 L² 数据。低维一致 Cauchy 准则和真实 L² 极限唯一性构造有界开凸域 d≤3 的闭包连续代表与唯一性，覆盖空域。五模块12声明；H¹₀边界零值、全弱节点误差及全局允许权仍待，AUXILIARY14/26，P011不提升。

## T119：原全部弱 H² 的真实局部节点值误差

详见 [T119 分析](analysis/T119-weak-nodal-value.md)。真实闭域光滑逼近经节点插值连续性、强 L² 能量极限及 Fatou，给全部原弱 H² 的局部节点值平方误差≤16 D⁴ C(d,2)² d²乘同一单元的原弱 Hessian 平方积分；最终自动选取一个闭包连续代表用于所有单元。五模块12声明，没有预设光滑性或插值界，常数只依赖维数。梯度误差、H¹₀边界零值及全域允许权组装仍待，AUXILIARY14/26，P011不提升。

## T120：原全部弱 H² 的真实局部节点梯度误差

详见 [T120 分析](analysis/T120-weak-nodal-gradient.md)。真实节点导数连续性及全一阶强 L² 极限把光滑梯度估计传到原完整弱梯度，右端保留同单元弱 Hessian 积分，显式常数只依赖维数/形状并具有 D² 阶。最终自动选择一个闭包连续代表，对所有单元同时给真实值/梯度误差。四模块9声明；H¹₀边界零值、conforming 插值及全局权仍待，AUXILIARY14/26，P011不提升。

## T121：真实全空间弱导数的 C¹ 链式法则

详见 [T121 分析](analysis/T121-weak-chain.md)。真实支配收敛及变动有界乘子强 L² 极限、全部测试的弱身份闭合和实际卷积经典导数，证明任意全空间 L² 弱导数对的 C¹ Lipschitz 标量链式法则，η(0)=0保证真实全空间 L²。三模块9声明，未预设原状态点态可微。为H¹₀边界零值的截断论证提供工具，尚不声称边界结论或完整P1；AUXILIARY14/26。

## T122：原 H¹₀ 连续代表的真实边界零值

详见 [T122 分析](analysis/T122-dirichlet-continuous.md)。真实光滑截断、弱链式法则及凸域弱 Poincaré 排除原弱函数的值域正间隙，再由实际 H¹₀ 零延拓与开凸域边界两侧的正测度，证明任何原闭包连续代表在全部边界点为零。最终对原全部有界开凸域 d≤3 弱 H²∩H¹₀ 自动构造该代表。四模块5声明，无预设迹定理；全网格 conforming 误差及允许权仍待，AUXILIARY14/26，P011不提升。

## T123：全部弱 H²∩H¹₀ 的同一 conforming 节点误差

同一实际闭包连续且边界零代表供应真实节点插值，属于原全部 conforming P1 空间；实际误差 jet 是 truncate¹ u−I_hu，值及全部一阶弱导数均与真实局部多项式对应，属于原 H¹₀。全部原弱 H²∩H¹₀ 状态自动得到同一 f/e，之后对所有单元及原内球/形状/直径参数满足局部值与梯度界，右侧是同一单元原 Hessian 能量。三模块8声明，6727项递归公理通过；全域权与投影仍待组合，AUXILIARY14/26，P011不提升。见 `analysis/T123-weak-conforming.md`。

## T124：全部原弱状态的全域允许权节点插值

原弱 H²∩H¹₀ 的同一f/e先于全部允许权选定；实际局部W⁴权转移、精确单元求和和真实ℓ²/ℓ乘子给原两个节点插值估计。C仅依赖固定域/profile/d/形状/尺度比较，不依赖网格、状态、时间或实幂；全部TimeWeight、τ,t及两种符号均覆盖，h q(t)≤1。五模块10声明，6740项递归公理通过；投影和P1接口仍待组合，AUXILIARY14/26。见 `analysis/T124-weak-weighted.md`。

## T125：原全部弱状态的P1投影误差与N3

真实Π_h的固定误差E∈H¹₀先于全部允许权选定；原全域节点估计、四权投影稳定性、加权逆估计和上下尺度给值Ch²、能量Ch界。常数先于全部网格、原弱H²∩H¹₀状态、T/时间/实幂/符号。对任意原D⊆H²∩H¹₀，实际conforming重构与唯一弱jet对应，得到原Section4.WeightedApproximation，aE=Ch、a0=Ch²。三模块3声明6743审计通过；具体连续DirichletH²正则性不由本接口证明，AUXILIARY14/26。见 `analysis/T125-p1-approx.md`。

## T126：原 L²(ω) 控制与全 P1 NumericalData

`restrictRegion_weighted_sq` 给真实受限 L² 权范数的积分身份；`conforming_region_weighted_observation` 在 ω₀⊆ω 下证明实际 B_h* 限制的观测界，常数1。`galerkinRegionNumericalData` 使用真实 inclusion 重构、Galerkin 刚度、零缺陷、正交投影负载及原 L²(ω) 控制。

`full_p1_numericalData` 对原全 conforming P1 网格族、原 grading、真实允许时间权与两符号，把已证明的 N3/N4 内部供应给同一实际数据；统一 δ/Ctime/Csuper/Capp 先于全部网格及时间参数，aE=Capp h、a₀=Capp h²、ηA=0。具体 Dirichlet 算子域的 H² 包含 hD 仍是显式原 A1 前提；本阶段不替代连续 H² 正则性或连续 CE，AUXILIARY、14/26。

## T127：有界分布导数与实际 L² 极限

`exists_inner_of_bounded_test_functional` 由真实 Hahn–Banach 和 Riesz 构造同常数 Hilbert 代表。`exists_weakSpatialDerivative_of_test_bound` / `exists_weakSpatialDerivative_iff_test_bound` 对任意开域上的原全部光滑紧支测试，证明分布导数在原 L² 测试范数中 C 有界与存在范数≤C的真实弱导数等价。

`exists_weakSpatialDerivative_of_test_limits` 容许每个测试各自最终成立的分部积分身份，候选导数字段只要求最终L²范数≤C，不要求其收敛；从测试配对极限构造真实弱导数。`exists_weakSpatialDerivative_of_strong_limit_bounded` 给恒定域上强L²极限的直接推论。常数C原样保留，无有界域或边界光滑性限制，不预设待证弱导数存在。凸域Dirichlet H²的实际先验界和内域正则性仍未完成；AUXILIARY14/26。

## T128：真实对称 Hessian 组装与 H² 极限

`SpatialTest.derivativeTest` 保持原紧支光滑测试资格，真实两次方向导数在 L² 中交换；`IsWeakSpatialDerivative.mixed_commute` 由全部测试身份和密度证明原弱状态混合导数交换。`derivativeFieldAssembly` 将原无序多重指标的 L² 分量组装为真实 Euclidean 字段，精确恢复每个分量及平方范数和。

`secondOrderJet` 保留原 H¹ jet 的全部字段，接入真实二阶弱导数。`exists_weakH2_of_gradient_test_bounds` 从每个梯度分量的原测试范函 C 界内部构造二阶 L² 字段及对称性，得到相同一阶截断的原 H² jet，并有 ‖field₂U‖²≤card(Sym(Fin d),2) C²。`exists_weakH2_of_gradient_test_limits` 允许逐测试最终身份和只受最终统一界控制的候选 Hessian；`exists_weakH2_of_strong_H1_limit_bounded` 为强 H¹ 极限推论。任意维数/开域，C≥0，无 H² 零延拓或候选 Hessian 收敛前提。具体 Dirichlet 正则性先验界和光滑内域解仍待，AUXILIARY14/26。

## T129：H¹₀ 弱紧性与真实 Dirichlet H² 极限

`exists_hilbert_weak_subsequence` 及闭子空间版本由实际弱对偶紧性/Riesz选同一弱子列并保留原范数界。`exists_dirichlet_weak_subsequence` 在真实Sobolev Hilbert空间及原H¹₀测试闭包中提取子列，内部供应Lebesgue L²可分性，保留两阶真实字段的弱收敛和平方和界。

`IsWeakNegativeLaplacian.unique_rhs` 及 `of_weak_gradient_limit` 保持全部原Poisson测试身份。`exists_dirichlet_H2_of_bounded_approximants` 从原H¹₀逼近、统一H¹能量界、候选Hessian最终L²界与逐测试最终身份，内部构造实际H²∩H¹₀解且negativeLaplacian v=f，Hessian平方≤card(Sym(Fin d),2)C₂²。无需候选Hessian收敛/全域弱导数资格或H²零延拓。实际光滑内域解、Hessian先验界和穷竭仍待供应；AUXILIARY14/26，P023不提升。


## T130 / C146：真实子域 Dirichlet 零延拓

- 原对象：任意开域 T⊆S，原 H¹₀ 测试闭包中的 H¹ jet。
- 结论：真实全空间零延拓后限制到 S，仍属于原 H¹₀(S)；每阶 L² 字段范数不增，测试精确保持同一函数，延拓在原完整 H¹ 拓扑连续。
- 证明义务：测试支持和 a.e. 身份、限制伴随的零延拓连续性、真实测试闭包传极限，均内部证明；不要求 H² 零延拓。
- AUXILIARY，P023 不提升；分析见 `analysis/T130-dirichlet-extension.md`。


## T131 / C147：真实内域解与 Dirichlet 穷竭极限

- 原对象：有界开域 S、真实 L² 右端项 f、递增开域穷竭 Tₙ⊆S、原 H¹₀ 内域解。
- 内部构造：coercive form 给每个内域的实际弱解；外域 slab Poincare 给所有内域同一 H¹ 界。实际零延拓等距及限制伴随配对供应所有测试身份，紧支持最终落入 Tₙ。
- 穷竭极限：若这些内域有实际 H² 解且完整 Hessian 统一有界 C，则构造同一 f 的真实 H²∩H¹₀(S) 解，Hessian²≤card(Sym(Fin d),2)C²。H¹ 界、全域候选字段及逐测试最终身份均不再作为输入。
- 边界：不宣称 H² 零延拓；只延拓 H¹₀ 状态及单独 L² 二阶分量。不对支持未落入内域的测试声称内域方程成立。
- AUXILIARY，14/26。光滑内域 H² 正则性、统一二阶估计和凸域光滑穷竭仍未清偿，P023 不提升。分析见 `analysis/T131-dirichlet-exhaustion.md`。


## T132 / C148：内部 Hessian 能量与弱 Poisson 平滑化

- 原对象：实际紧支 C∞ 测试，以及任意原 H¹ 弱 Poisson 状态和 L² 右端项。
- 测试结论：真实有序二阶能量等于纯二阶导数和的 L² 范数平方；内部构造原 H² jet，保留同一 H¹ 截断与实际 Laplacian。
- 平滑化结论：反射核紧支持位于域内时，真实卷积函数满足 −Δ(u*κ)=f*κ；只用原一阶弱链和 Poisson 方程。
- 不将紧支测试恒等式冒充一般 Dirichlet 边界估计，不假设原状态 H² 或全空间 H² 零延拓。
- AUXILIARY，14/26。分析见 `analysis/T132-interior-energy.md`；P023 的剩余边界与凸域正则性义务不变。

## T133 / C149：真实 Poisson 截断与统一 H² 界

三模块12声明证明实际经典 Laplacian 的乘积法则、紧支测试局部化及真实 L² 代表身份。对原 H¹ 弱 Poisson 解和仅在截断支持内合法的反射核，内部证明全空间精确局部化 PDE。由固定截断的紧支光滑性内部选 M，再量化解、载荷与核；非负单位核的 L² 收缩与真实有界乘法给 ‖Δ(η(u*κ))‖₂≤M(‖f‖₂+2∑ᵢ‖Gᵢ‖₂+‖u‖₂)。构造同一局部化测试的真实 H² jet，保留完整一阶 jet、负 Laplacian 等式和 Sym 字段维数因子。AUXILIARY14/26；原解内部极限、边界正则性与凸域全局估计未提前认定。

## T134 / C150：原弱 Poisson 解的内部 H² 正则性

四模块6声明内部构造紧支光滑截断，证明 η=1 的开内域上实际截断卷积梯度强 L² 收敛到原梯度。真实二阶候选的完整测试身份和 T133 最终统一界恢复同一 u|T 的 H² jet。原弱方程经测试延拓/限制准确保留同一载荷；最终定理仅输入 S、T 开、closure T 紧包含于 S，常数先于全部原 H¹ 弱解及 L² 载荷，输出完整一阶 jet 等式、negativeLaplacian v=f|T 及显式 Sym 维数因子估计。无 H²、核、截断或极限前提；内部正则性已构造，边界正则性和凸域全局估计仍待。AUXILIARY14/26，P023不提升，详见 `analysis/T134-interior-regularity.md`。

## T135 / C151：原 P1 粗空间 Rayleigh 界（P019）

目标为 `prop:filter-p1` 的完整 Proposition7.7。三模块8声明从已证全 conforming P1 逆估计取真实常数权1，内部得到 κ/Q 形状准一致参数下的全粗状态梯度界；C 先于所有粗/细网格和域。细刚度严格为原 Dirichlet Galerkin 算子，一致质量为原 L² 子空间范数，F 为实际粗空间包含映射的像，Hc 为实际粗单元最大直径。内部证明零空间/非零空间的真实 Rayleigh supremum 界，最终 Λ_F≤C/Hc²。无预设逆界、H²正则性或连续CE，不要求细算子保持F。独立验收前不增加完成数；完整 PAPER 验收后只提升 P019，详见 `analysis/T135-filter-p1.md`。

### T136 / C152：原 Cartesian 粗网格命题的一维精确插值估计

原 `prop:filter-fd` / P020 中的一维部分使用真正粗节点线性插值，细区间数为 mK，m>0。`linearRefinementMass_eq` 精确给每粗单元细梯形质量 m(a²+ab+b²)/3+(a−b)²/(6m)，`linearRefinementEnergy_eq` 精确给边能量 (b−a)²/m，进而内部推出系数12的单元逆估计。`uniformLinearProlongation` 直接用商/余数从同一粗数据计算全部细节点；节点值、完整闭粗单元上的线性公式、质量与能量分块均精确证明。零端点使梯形质量总和严格等于实际对角节点平方和，最后恢复 h 加权物理质量与前向商，得到常数12/(mh)²，先于所有粗数据且对任意正整数m成立。K=0、m=1也保留。此批三模块18声明只申请AUXILIARY验收；多维张量插值及原实际差分算子/保留像连接尚待，P020不提前提升。

### T137 / C153：原 Proposition 7.8 的完整 Cartesian 粗网格 Rayleigh 界

`tensorLinearProlongation` 是全部真实粗内节点数据的一维线性节点基函数张量积；粗节点恢复、两侧零边界、任意坐标截面等于同一一维粗插值均内部证明。有限 Cartesian 和用实际 piSplitAt 双射逐坐标分解，应用T136精确一维估计并求和得到12∑Hr⁻²。`cartesianCoarseProlongation` 将全部粗数据送入原物理细状态空间，其真实对角质量和原2d+1点差分能量均与上述张量值严格相等，包括边界两端；未改质量、差分或保留空间。

`Physical.fd_coarse_filter_rayleigh` 对任意维数、每轴m>0和任意K，细分数N=mK，全部正细步长h，证明原filterRayleigh在实际插值range上的上界12∑((m_r h_r)⁻¹)²。`fd_dividing_filter_rayleigh`直接接受原N与m_r∣N_r，内部取K_r=N_r/m_r，输出真实线性插值映射及其每个细节点精确公式和同一Rayleigh界。域原点任意，盒长由N_rh_r确定；无网格尺寸比例、维数限制、算子不变性、H²正则或CE输入。系数12严格保留，零空间/空内节点也由原定义处理。六模块27声明申请完整P020/PAPER验收；固定SHA独立验收及实际CI完成前仍15/26。

### T138 / C154：真实零边界光滑函数的 H¹₀ 成员资格

在原有界凸开域S上，任意全空间紧支光滑测试φ只要在frontier S逐点为0，其限制的完整原H¹ jet属于由紧支域内测试闭包定义的dirichletJetSpace。最终定理不要求φ的支持严格位于S；边界零值经真实indicator零延拓、全空间Lipschitz资格、凸边界零测、内缩强H¹收敛和实际光滑卷积逼近推导闭包成员资格。半径序列依原域内点构造，统一函数/导数界供L²支配收敛；导数连续性只在边界外使用，未假定零延拓全局C¹。该完整测试引理将用于跨盒面奇反射的合法弱测试；全局H²/原P023仍未完成，范围AUXILIARY。

## T139 / C155：原弱 H¹ 的实际坐标反射

任意维数中的坐标 r 及任意 c，实际 R(x)_r=2c−x_r，其它坐标不变。真实保测仿射 L² 拉回及全部弱测试换元给原全空间 H¹ jet 的反射，梯度分量严格为 s_i R(G_i)，s_r=−1、其它1；值/梯度范数、双侧配对及自伴严格保持。完整构造不要求输入光滑，不假设变换后的弱身份。31声明与原始审计见 T139 分析；AUXILIARY，尚未完成跨面 Poisson 方程或全局 H²，原文覆盖保持16/26。

## T140 / C156：实际下侧盒面奇反射的弱 Dirichlet Poisson 延拓

原 S=∏(aᵢ,bᵢ) 的完整弱 H¹₀ 解 u 与 L² 右端 f，沿任意下侧面 xᵣ=aᵣ，真实 U=E₀u−R(E₀u)、F=E₀f−R(E₀f) 限制到实际扩大盒 T=∏(a'ᵢ,bᵢ)，a'ᵣ=2aᵣ−bᵣ。指定 U 满足原弱 Poisson 方程、属于 T 的原 H¹₀ 闭包，并在 S 上恢复整个原 jet；值/梯度/右端全空间范数各≤2倍原范数。测试边界条件由全部实际盒面几何内部证明，H¹₀ 由真实测试序列与完整强 H¹ 连续性证明。八模块40声明；AUXILIARY，不提升全局H²/P023；剩余全部上下盒面迭代与内部H²衔接。

## T141 / C157：实际盒域的完整弱 H² 正则、算子域及右端估计

固定任意正边长坐标盒。逐坐标上下真实奇延拓到端点2a−b、3b−2a的固定扩大盒，完整原H¹₀弱方程与同一jet恢复逐步保持，值/梯度/右端统一4^d界。原闭盒严格在扩大盒内部，已验收的真实内部H²正则给原完整弱解的全局H² jet；原负Laplacian恰为f，常数在所有u/f之前选定。对d>0，实际形式算子域严格等于H²∩H¹₀，且原完整H²图范数≤K‖f‖，由原弱方程和Poincaré内部证明。九模块34声明，固定原稿不变。AUXILIARY：完成P023所需盒上正则部分，未完成一般凸多面体正则、全部解析假设或CE，暂不提升P023/其它PAPER。

## T142 / C158：完整 Cartesian 数值实现（原 Proposition 6.2 / P012）

实际盒上域H²包含由T141内部提供，调用者不再供应正则性前提。原对角质量、Kuhn重构、2d+1点差分、真实载荷与控制伴随的完整数值数据保留aE=Ch、a0=Ch²、ηA=0。另以 `cartesian_full_weight_interface` 明确供应transfer较小接口未保存的原结论：指定节点平方权测试和导数等式、严格正定性、双向测试配对/重构范数、所有允许权的载荷和观测界。常数与阈值先于所有网格、时间、权及状态；全维数、全状态、双符号与全部允许指数。实际N1/N2恒等式和真实算子可微性由固定已有依赖共同构成完整命题，而非把接口较小的字段集合冒充全部N1–N5。两模块两定理申请PAPER验收；连续CE及一般凸多面体正则性不在本命题范围，P023/P024不提升。详见 `analysis/T142-cartesian-full-realization.md`。

## T143 / C159：实际盒域解析数据、真实边界图册与完整 Section 3 辅助估计

真实原盒算子的canonical H² jet受实际算子值控制，域包含与严格正图范数常数内部供应；全部原允许权族的A2/A3与同一原形式保持。任意光滑原空间函数内部构造同值profile。实际非零方向线性坐标、有限活跃面最大图函数及非活跃面邻域给有限严格半空间交的真实Lipschitz图册，真实中点和上下坐标不等式给任意正盒图册，包括全部棱角。最终 `box_section3` 联合提供同一真实算子的完整 Conclusions 和全部所需 AllowedFamily，常数先于网格/周期/权/状态，两种时间方向保留，无额外图册或正则性输入。五模块11声明；AUXILIARY，P023的一般凸多面体正则与P024连续Carleman估计仍待，不提前提升。详见 `analysis/T143-box-analytic-data.md`。

## T144 / C160：连续热算子的实际高斯权与空间矩阵

原 ψ=−‖x−c‖²、φ=exp(lψ)、ρ=φ−2 全空间光滑；真实 Fréchet 一/二阶导数与 Riesz 梯度，负权界及实际有界 SpatialProfile 全部内部证明。用真实 ℓ=qρ 的 Hessian/Laplacian 和 Ψ=−Δℓ−8qlφ 构造原矩阵，证明精确 c=4qlφId+2ql²φ∇ψ⊗∇ψ 及全空间一致强制性。从有界域及非空开观测子集内部选实际球、l、正下界和矩阵常数，先于 q/时间/状态；支持面上的真实法向导数给通量标量非正。三模块32声明。AUXILIARY，仅为 P024 的实际空间权步骤；完整点态热恒等式、面 Green 积分、端点、吸收、密度及时间反射仍待。详见 `analysis/T144-interior-heat-weight.md`。

## T145 / C161：真实时空热算子的完整点态恒等式

用真实Fréchet方向导数证明全部乘积、有限和、混合二阶交换和通量抵消；完整保留原M_t、divV、两个平方、原c二次型和B。实际A=|∇ℓ|²−Δℓ−Ψ、k=ℓ_t+A，B精确展开为原书全部项；真实exp共轭连接原热残差。在ℝ×Euclidean空间上明确识别原deriv与空间Laplacian，z=exp(ℓ)u内部定义，得到任意全空间C∞实函数的完整点态Carleman等式和不等式。五模块53声明；AUXILIARY。此批C∞准备步骤尚未恢复原C²时间权与完整Sobolev轨道，真实域Green积分、周期端点、heatcross系数估计/吸收、密度及时间反射仍待，P024不提升。详见 `analysis/T145-pointwise-heat-identity.md`。

## T146 / C162：周期时间通量积分与实际平面热通量

实际平移周期性经Fréchet微分保持，内部给原M的周期与光滑性；真实时间切片FTC证明每个x上∫₀ᵀM_t=0。局部平面零边值沿真实切向曲线推出切向导数零、法向梯度及时间导数零，继而T145同一热通量严格为V·n=2D_nℓ(D_nz)²。实际Gaussian权与支持半空间条件给非正符号。三模块15声明，AUXILIARY光滑阶段；原C²时间权、Sobolev轨道、原面几何和棱角零测、法向迹/Green积分、吸收及密度仍待，P024不提升。详见 `analysis/T146-heat-time-and-plane-flux.md`。

## T147 / C163：有限半空间交的实际闭面热通量

真实严格半空间交的闭包等于全部弱不等式，单活跃面的实际开邻域给局部边界平面；Riesz向量内部构造真实单位外法向和支持符号。从原u在frontier零值内部得到z=exp(L)u的局部平面零值，对同一V证明非正。给定一个真实相对内部面见证，实际凸插值与通量连续性将符号延伸到该闭面全部点，包括棱角。三模块12声明，AUXILIARY；冗余表示的面见证不自动提供，光滑闭面符号仍非Green积分或原弱轨道CE，P024不提升。详见 `analysis/T147-finite-halfspace-heat-faces.md`。

## T148 / C164：实际坐标盒的面通量与散度积分

真实上下坐标半空间、±基向量法向和中点面见证全部内部构造，从原frontier零值推同一V的全部闭面符号。实际Euclidean到函数坐标保测换元和真实Fréchet链式法则接mathlib散度定理；可积性内部由紧盒连续性供应，开闭盒a.e.相同得到原开域体积分。真实面参数化和上下符号最终给任意正盒上∫divV≤0。四模块15声明，AUXILIARY光滑步骤；原弱Green、一般多面体、C²时间权、完整时空积分与吸收仍待，P024不提升。详见 `analysis/T148-box-heat-divergence.md`。

## T149 / C165：真实光滑周期盒状态的积分热不等式

真实时空限制乘积测度上的可积性由紧柱连续性内部供应；Fubini与周期FTC给同一M_t的整个时空积分零，实际盒散度符号给∫divV≤0。原点态不等式经真实单调积分得到完整bulk（平方、矩阵、混合项和B全部保留）积分≤真实exp(L)(∂t−Δ)u残差平方积分。z及k内部构造，时间T与全光滑周期状态量词保留。三模块15声明，AUXILIARY；bulk尚待实际系数界/观测吸收，原C²权/弱轨道/一般多面体/密度/时间反射仍待，P024不提升。详见 `analysis/T149-integrated-smooth-heat.md`。

## T150 / C166：原高斯相位与热系数的实际微分展开

真实Gaussian的Laplacian、梯度能量及其导数，真实分离时空相位的时间/空间微分和配对，内部给原L=qρ、Ψ=−ΔL−8qlφ的光滑周期与完整系数公式。同一实际k=q′ρ+q²G+8qlφ，实际B经乘积微分消去Laplacian后精确为4q³l³φ³g(lg−6)加全部q²/q′/q″项；g为真实∇ψ范数平方。原Ψ梯度及平方和也精确计算。四模块32声明，AUXILIARY；未证明qclass余项界/混合项Young/吸收、原C²权或完整CE，P024不提升。详见 `analysis/T150-gaussian-heat-coefficients.md`。

## T151 / C167：真实高斯热权的统一余项、混合项与光滑盒 heatcross

实际矩阵二次型内部化为4qlφ能量加非负平方；同一B的全部余项由实际q′/q″界与紧空间系数界控制。实际Ψ梯度能量内部估计，有限方向真实平方求和证明Young混合项界。代入同一bulk并在真实柱体限制测度上单调积分，得到原形式heatcross，主项常数6、残差系数1/4，余项C(l)先于所有T/q/β/u选择。八模块15声明，AUXILIARY光滑周期盒结果；尚需观测吸收、返回u、原C²权与完整弱轨道、一般凸多面体和时间反射，P024不提升。详见 `analysis/T151-gaussian-heat-cross.md`。

## T152 / C168：光滑周期盒的正向热 Carleman 观测估计

任意非空开观测子集内实际选球/中心/λ，真实势球外正下界和全域紧集界给实际示性观测项；先于全部时间数据选择β与qc吸收同一heatcross余项。真实受限乘积测度上的观测积分/可积性和线性消项内部证明。实际exp乘积微分及空间相位能量界返回原u，并识别真实空间切片gradient。最终∫q³θ²u²+∫qθ²|∇u|²≤C(∫|θ(∂t−Δ)u|²+∫_Wq³θ²u²)，全部参数先于T/q/u，ρ负界同时给出。八模块18声明，AUXILIARY；仅C∞周期盒正向估计，原C²权/弱轨道/一般凸多面体/反向情形仍待，P024不提升。详见 `analysis/T152-smooth-heat-estimate.md`。

## T153 / C169：真实时间反射与同常数光滑盒双方向估计

实际R_T(t,x)=(T−t,x)的光滑、自反、周期拉回、时间限制测度和柱乘积测度保持，以及全部真实积分换元内部证明。实际q′反号、q″同号及反射区间保持恢复同一权界；反射u的正向热残差严格等于原−∂tu−Δu。最终同一ρ/λ/β/qc/C先于全部T/q/ε/u选择，原空间梯度与观察积分完整保留，覆盖ε=±1的光滑周期盒估计。两模块14声明，AUXILIARY；原C²权、完整弱轨道和一般凸多面体仍待，P024不提升。详见 `analysis/T153-smooth-heat-both-signs.md`。

## T154 / C170：全局 C² 周期时间权的实际光滑逼近（辅助）

`TemporalMollification`、`TemporalMollificationDerivative`、`TemporalMollificationBounds`、`PeriodicC2Mollification` 共十九声明。使用真实非负单位质量紧支光滑核卷积，保持周期和正下界，证明实际一二阶导数交换与逐点收敛。均值估计在足够小支持上给 q(t−s)≤3q_n(t)，从而导数阶数界为 9β q_n²、27β² q_n³；输入 β/9 的固定余量给目标 β 的同一 qclass。序列共享有限上界 B，实际逼近尺度可依赖 q/T，固定数值余量不依赖它们。

此阶段输入全局 C² 周期 q，尚未包括原闭区间 C² 的周期扩展、权积分极限、完整弱轨道或一般凸多面体。范围 AUXILIARY，原 P024 不提升，覆盖保持 17/26；不把逼近定理当作完整连续 Carleman 估计。详见 `analysis/T154-periodic-c2-mollification.md`。

## T155 / C171：C² 周期时间权下的盒双方向估计（辅助）

`BoxTimeIntegralLimit` 的两项实际有限柱支配收敛定理（含真实观察示性函数），及 `BoxC2HeatEstimate.box_C2_gaussian_heat_both_signs`。先固定光滑估计参数并取 β=β₀/9，再对所有 T>0、全局 C² 周期 q 和光滑周期零边界 u，应用真实逼近及四项实际积分极限，得原指数(3,1;3)、原 ε∂t−Δ 残差的同常数双方向估计。支配常数可依赖本次数据但只用于极限，不进入最终估计常数。

仍为坐标盒及光滑状态；原闭区间 C² 的匹配延拓、完整弱轨道与一般凸多面体待。AUXILIARY，P024 不提升，覆盖17/26。详见 `analysis/T155-c2-heat-estimate.md`。

## T156 / C172：原闭区间 C² 权的匹配周期延拓（辅助）

`PeriodicPrimitive`、`PeriodicC2Extension`、`BoxIntervalC2HeatEstimate` 共五声明。真实连续二阶导数经 AddCircle 延拓后积分两次，实际 FTC、端点匹配和周期积分给全局 C² 周期 Q，并在整个 Icc 上恢复 q、derivWithin q 和二次 derivWithin。最终 `box_interval_C2_gaussian_heat_both_signs` 内部供应延拓及 qclass，再以真实柱积分相等换回原 q。原 C²([0,T])、零至二阶端点条件已保留，无新延拓假设；同常数顺序及两个时间符号不变。

状态仍 C∞ 周期零边界，区域仍坐标盒；完整弱轨道及一般凸多面体未完成。仍 AUXILIARY，P024 不提升、覆盖17/26。详见 `analysis/T156-interval-c2-heat.md`。

## T157 / C173：逐坐标全偶空间核与真实 L² 逼近（辅助）

实际逐坐标反射平均构造 C∞ 紧支、非负、单位质量、支集收缩的全偶核；不假设通用 ContDiffBump 径向对称。真实反射换元给局部奇函数卷积在对应平面严格为零。实际反射 Lp 和卷积平均恒等式传递全部 L² 状态的 a.e. 收敛，再以 L² 收缩证明平方误差及 L² 强收敛。五模块29声明。

局部奇性尚为明确输入；本批不声称已完成盒奇延拓、保持零边界的 H² 逼近或完整弱轨道。范围 AUXILIARY，P024 不提升、覆盖17/26。详见 `analysis/T157-even-spatial-mollification.md`。

## T158 / C174：实际全盒局部奇延拓与零边界平滑（辅助）

真实反射Lp差、同面奇性及异面交换保留局部奇性；两次同坐标反射后下端局部带内上端反射项严格消失，保留两个原面。加强原Poisson扩展见证以保存零延拓的精确Lp公式，再有限坐标迭代，保留原弱方程、Dirichlet归属、原域恢复及4^card界。实际全偶卷积在足够小半径下同时对整个原frontier严格零值，且全局C∞。局部弱一、二阶实际导数L²强收敛亦内部证明。七模块25声明。

尚须把扩展H²正则性与原域字段恢复接到同一序列，以得原域H²图范数逼近，再完成弱周期轨道。仍 AUXILIARY、P024不提升、覆盖17/26。详见 `analysis/T158-odd-box-boundary.md`。

## T159 / C175：完整盒 H²∩H¹₀ 的严格零边界光滑密度（辅助）

任意原弱H² jet且H¹截断属于H¹₀，先以实际负Laplacian作右端构造奇Poisson扩展，再用扩大盒的已证H²正则性；实际值唯一性恢复原盒全部jet。全偶卷积对原盒闭包紧内强收敛，经真实测度限制与字段恢复，得到原域值和全部一二阶实际坐标导数的L²极限。该卷积值就是已证局部奇延拓的卷积；取尾序列后每项C∞且在整个frontier严格零值。三模块四声明。

完成空间H²密度，尚未接入全部周期时空图空间和弱CE，且区域仍坐标盒；仍AUXILIARY、P024不提升、覆盖17/26。详见 `analysis/T159-box-h2-density.md`。

## T160 / C176：真实盒 Dirichlet 算子图的光滑零边界密度（辅助）

固定紧支截断保持原盒上全部实际方向导数，将 T159 空间 H² 密度加强为真正 SpatialTest 序列。实际二阶导数与 Laplacian Lp 对齐，有限 Lp 求和给负 Laplacian 强收敛；原凸域 H¹₀ 归属及弱 Poisson 图等价内部供应每项的实际 Dirichlet 域和算子身份。最终对任意原盒 Dirichlet 算子图元素，构造严格零边界全局紧支光滑序列及同一实际算子图序列，值和算子分别为原 Lp 类并在完整空间图范数中收敛。四模块十声明。

周期时间图密度、完整弱 CE 及一般凸多面体仍待；AUXILIARY，P024 不提升、覆盖 17/26。详见 `analysis/T160-box-graph-density.md`。

## T161 / C177：实际完整盒弱周期图的光滑零边界密度（辅助）

原实际算子图上的谐波系数映射由闭图定理证连续；实际常系数周期解算子把载荷谐波稠密性转成完整弱周期图的有限谐波稠密性。显式空间光滑系数给真实全时空 C∞、严格周期、全时间全边界零值代表。任意空间图系数由 T160 逼近，经谐波连续性进入该真实子空间闭包。最终任意原弱周期图 p 都有 P_n→p（含连续迹一致范数、弱时间导数 L²、实际算子 L²），及逐项满足上述条件并在每个闭区间时刻与 P_n 迹 a.e. 相同的实际函数 F_n。四模块十六声明。

经典 ∂t/负 Laplacian 与图字段的显式识别及实际积分弱 CE 极限继续；一般凸多面体仍待。仍 AUXILIARY、P024 不提升、覆盖17/26。详见 `analysis/T161-box-periodic-density.md`。

## T162 / C178：经典时间导数与负 Laplacian 的完整图逼近（辅助）

真实方向微分及空间 Laplacian 线性性、原谐波 Bochner 字段身份内部证明。构造带同一实际光滑 F 的更强周期图子空间，逐项保留全时空 C∞、严格周期、全时间全边界零值、每个 Icc 时刻迹身份，以及时间 a.e./空间 a.e. 的实际经典 ∂t 和负 Laplacian 字段。真实谐波系数值/算子身份及 T160 空间图逼近给该子空间在完整弱周期图中稠密；最终对所有原弱周期轨道输出同一序列及精确经典字段身份。五模块十三声明。

空间梯度和实际加权柱积分的识别、完整弱 CE 极限及一般凸多面体继续；仍 AUXILIARY、P024 不提升、覆盖17/26。详见 `analysis/T162-classical-periodic-density.md`。

## T163 / C179：完整弱周期图的真实梯度和加权热能量连续性（辅助）

实际能量字段由原 resolventEnergy(1)(Au+u) 的 Bochner CLM 构造，并嵌回原值。弱 H¹ 值唯一性内部给同一光滑代表的真实弱梯度；将原 dirichletGradient 作用于该能量字段，得到完整图连续的真实空间梯度。复用原 timeMap 证明 timeSq 为加权 Bochner 范数平方，原 q³ 值、q 梯度、ε∂t+A 残差和观察 cutoff 四项均连续。五模块十八声明。

同一权和同一常数下的光滑 core CE 可由完整图密度延拓到全部弱轨道；此处明确保留光滑 core 不等式前提，实际柱积分与 Bochner 四项的对接仍待，未声称完整弱 CE。一般凸多面体仍待；AUXILIARY、P024 不提升、覆盖17/26。详见 `analysis/T163-weak-heat-continuity.md`。

## T164 / C180：完整盒弱周期图的同常数双方向 CE（辅助范围）

实际乘积测度 Fubini、Ioo/Icc 测度一致、内外 Lp 代表与真实观察 cutoff 将四个 Bochner 能量项逐一识别为论文柱积分。q 仅要求原 Icc 连续即可证明加权可积；观察示性函数由真实可测性处理。原 C² 光滑状态 CE 内部清偿经典 core 不等式，再由完整图密度得到任意原弱周期图状态的估计。四模块十二声明；c、λ、β、qc、C 在所有时间网格/权/符号/轨道之前选择，保留两个时间方向、指数(3,1;3)、真实ε∂t−Δ和同一C。

区域仍限正坐标盒。TimeWeight 的任意原闭区间 q 代表构造与原弱轨道直接接口继续；一般凸多面体仍待。AUXILIARY，P024 不提升，覆盖17/26。详见 `analysis/T164-box-weak-heat.md`。

## T165 / C181：原闭区间 q 与原全部弱轨道的直接盒 CE（辅助范围）

任意原 Icc 连续正 q 内部构造有界 TimeWeight 代表，保持原值及两阶 derivWithin；真实 exp(qρ) 乘子能量在这些代表间精确相等。原区间 C²、端点匹配、下界和两导数预算因此可直接输入完整盒弱 CE，不再要求 TimeWeight 数据或区间外性质。原 PeriodicWeakTrajectory 的实际 domain jet 梯度与图梯度 a.e. 相等且内部证明 MemLp，原值、导数、算子、观察字段全部恢复。最终直接量化原 q 和全部原弱轨道，参数在全部 g/q/ε/u 之前、C 和双方向均保持。五模块十四声明。

完整结论仍为盒域，后续接入通用转移几何及具体差分实例；一般凸多面体继续。AUXILIARY，P024 不提升、覆盖17/26。详见 `analysis/T165-original-box-weak.md`。

## T166 / C182：实际热梯度与盒连续 CE 接入原转移几何（辅助范围）

有界系数表达式以零阶零、一阶恒等构造，精确等于真实一阶弱字段。原 sobolevGeometry 的四项连续能量与原弱轨道的 exp(qρ) 能量精确一致；domainValue 只需 a.e. 代表。原闭区间 C² 权条件汇集为 IntervalQClass，并推出原 TimeWeightRegularity。最终真实盒弱 CE 清偿通用转移接口 continuous 假设，全部空间/时间/权/符号/状态之前选择同一参数和C，无新的CE或梯度身份前提。四模块十一声明。

具体 Cartesian 完整离散估计及一般凸多面体继续；AUXILIARY、P024不提升、覆盖17/26。详见 `analysis/T166-heat-transfer-geometry.md`。

## T167 / C183：原完整 Cartesian 盒热差分估计（辅助实例）

真实Cartesian物理状态/载荷/控制范数与弱梯度组成转移几何；实际固定域运输保持Γ=id。盒A1、全允许权族、N1–N5及完整连续CE全部由已有证明内部供应。原heat scale转移给qmax≤κ min(h^(-4/5),dt^(-2/5))，缩小κ后由实幂预算清偿h*qmax数值阈值。最终对所有原离散状态和两个时间方向，真实q³状态加q重构弱梯度由实际差分+Laplacian残差和真实Hilbert控制伴随观察控制。所有参数先于网格、h、g、w、z；无CE、图正则、数值测试或过滤前提。三模块七声明。

这是固定盒Cartesian端到端实例，仍AUXILIARY、覆盖17/26；物理观测/控制及一般几何继续。详见 `analysis/T167-box-cartesian.md`。

## T168 / C184：原物理有限空间的精确计数 L² 接口（辅助）

真实 sqrt(mass)*f 计数 L² 类给原有限物理 Hilbert 空间的线性等距满射，保留全部节点及原质量内积。实际有限乘子在此对应下精确交换；加权范数、逆映射、原节点势自伴性和同一 M 算子范数界内部证明。实际全局光滑权的一二阶区间导数身份把原 PhysicalQClass 无损送入 IntervalQClass，保留全部端点条件及 β/qc/T。三模块十六声明。

实际 Cartesian 物理观测接口与最终观测/控制后果继续；本批不声称观测定理完成。AUXILIARY、覆盖17/26。详见 `analysis/T168-physical-finite-lp.md`。

## T169 / C185：实际 Cartesian 控制范数及物理载荷 CE（辅助实例）

真实 Hilbert 伴随给 B*B=id，原节点零延拓保物理范数且与实际权乘法交换。计数 L² 观测 EBB* 精确保留原控制范数；节点相位与全部允许权范数通过真实等距映射识别。固定 bound=2、≤−1 的原高斯节点相位从逐点界构造。完整 T167 估计内部供应真实 PhysicalLoadCarleman，原 q³ 状态、逆等距载荷、原控制观察及热尺度全部保持。三模块十三声明，参数先于所有网格与时间数据，无额外 CE/正则/数值测试条件。

实际网格统一物理观测及控制继续；本批仍为盒 Cartesian 辅助实例，覆盖17/26。详见 `analysis/T169-cartesian-physical-load.md`。

## T170 / C186：原 Cartesian 物理观测与真实 HUM 控制（辅助实例）

物理观测常数按固定相位界统一于全部空间类型、测度与节点相位，避免依赖网格数。实际Gaussian节点相位、质量等距 R=I、逆Γ、原节点势和实际 Laplacian 内部清偿所有接口；T169 原载荷 CE 无外加前提地供应权估计。最终 Cb/d0 先于 T/M，C(T,M) 先于全部网格/节点势/状态；原 S 尺度和两侧条件下完整物理伴随观测成立，观察项准确为原 U 中的 B* 范数，余项 exp(-2d0S)。真实 HUM 给每个 y0 的实际控制和完整 ForwardEquation，成本 sqrt(C)、终态 sqrt(C)exp(-d0S)。三模块三声明。

仅为完整盒 Cartesian 实例，P1 与一般几何仍待；AUXILIARY、覆盖17/26。详见 `analysis/T170-cartesian-observation-control.md`。

## T171 / C187：原终端子空间滤波观测（盒 Cartesian 实例）

原 Rayleigh/对数条件精确给 4C0 exp(-2dS)K²≤1；实际 filter_reverse 只作用于终端所属 F 的数据，代入原松弛观测并吸收四分之一余项得到2C0观察界。最终盒Cartesian定理内部调用T170完整物理观测，C0=max(1,C)先于网格/节点势/θ/F/轨道，原完整方程和控制空间不变，不要求算子保持F。两模块三声明。

完整滤波控制及一般几何继续；AUXILIARY、覆盖17/26。详见 `analysis/T171-cartesian-filtered-observation.md`。

## T172 / C188：真实互补 HUM 与完整 Cartesian 滤波控制（辅助实例）

实际 O*O+η²P(F⊥) 给唯一 Euler 解与原控制；真实互补观察、原反向界及物理流给 PF yN=0 和完整终态估计。全部正向状态/控制及时间范数实际构造，不要求 F 不变。盒实例内部清偿原松弛观测，C0=max(1,max(C,2factor(T,M)²)) 在全部网格/势/θ/F 之前选取，原两个滤波条件使用同一 C0，实际成本 sqrt(2C0)、完整终态 C0 exp(-(1−θ)d0S)。六模块二十声明，无新增 CE、频率不变性或方程假设。

完整 P1 实例及一般几何继续；AUXILIARY、覆盖17/26。详见 `analysis/T172-cartesian-filtered-control.md`。

## T173 / C189：完整 P1 盒物理载荷估计（辅助实例）

真实全部单纯形P1 Dirichlet空间、consistent-mass刚度、包含重构、L²投影载荷和真实观察组成PhysicalLoadCarleman。完整盒H²域/图界、允许权族、原数值近似/测试和连续弱CE全部内部供应。统一κ=min(κ0,ε)在所有网格和物理尺度选择前清偿h*qmax阈值，原热尺度不变。一个完整定理，所有常数先于网格/时间/权；原维数2、3及原形状/grading条件完整包含。

仅盒P1实例，后续物理观测/控制及一般几何继续；AUXILIARY、覆盖17/26。详见 `analysis/T173-box-p1-load.md`。

## T174 / C190：完整 P1 物理及滤波区域控制（辅助实例）

T173的实际载荷CE内部供应完整P1物理观测与区域L²(ω) HUM控制；consistent-mass刚度、真实势投影、原全状态和完整物理方程均保持。qc/κ/h0/Δ0/Cb/d0先于T/M，Cphys及滤波统一C0(T,M)先于所有网格/势/θ/F。原热尺度及两侧物理条件、两滤波预算、2C0观察、sqrt(2C0)成本、PF终态精确为零和完整指数终态率不变。三模块四声明含两个透明完整结论定义；目标未转移为前提，无F不变性要求。

一般凸多面体/一般算子和控制收敛继续；AUXILIARY、覆盖17/26。详见 `analysis/T174-box-p1-physical-control.md`。

## T175 / C191：原 Cartesian 对偶单元等距重构与实际平均（辅助）

真实内部对偶开盒在原域内互不交、体积精确∏δ；原边界条带保留为零。真实indicator L²和给原物理质量空间到连续域L²的等距嵌入E_h；K_h=E_hB_h保原控制范数与配对。其真实Hilbert伴随精确为原单元平均，物理范数不增。三模块二十一声明，完整内部节点与空索引情形均包含，没有全域覆盖或任意范数等价前提。

数据强收敛、控制支持及连续极限方程继续；AUXILIARY、覆盖17/26。详见 `analysis/T175-cartesian-cell-reconstruction.md`。

## T176：原时空平均势

三个模块构造真实时间平均和 Cartesian 时空单元平均，完整代表无关性、Fubini 公式及同一 L∞ 界已经证明；实际有限物理乘法算子范数和对称性内部供应。保持原时空 L∞ 数据，不使用节点取值。详见 [T176分析](analysis/T176-averaged-potentials.md)。AUXILIARY，17/26；控制收敛与一般几何仍待完成。

## T177：时间重构与控制弱子列

真实 Bochner 分片常数重构保留 dtΣ内积、原控制范数和单元代表。实际有限元区域零延拓与差分E_hB_h均证明原时间积分配对。不同时间网格以period=T放到同一空间，在显式保范数和统一成本前提下抽取实际弱子列并保极限界。尚未证明完整控制收敛/极限PDE。详见 [T177分析](analysis/T177-time-control-reconstruction.md)。AUXILIARY，17/26。

## T178：控制支撑和区域弱极限

真实紧包含活动区给统一小网格阈值，实际差分K_h及完整时间重构在ω外a.e.为零。原支撑是连续限制算子的闭核，任意完整弱极限保留该性质。实际Bochner区域限制/零延拓恢复控制且保范数；在显式支撑与统一成本输入下抽取实际区域控制弱极限。详见 [T178分析](analysis/T178-supported-controls.md)。AUXILIARY，17/26；PDE及终态极限仍未清偿。

## T179：原单元平均的真实 L² 误差

实际等距重构的伴随给正交投影及最佳逼近。有限单元 L² 误差保留未覆盖区域；原Cartesian单元并/边界条带精确体积内部计算，实际连续数据与Lipschitz数据供给原平均误差界。任意L²强收敛留待密度步骤，不添加原数据正则假设。详见 [T179分析](analysis/T179-cell-approximation.md)。AUXILIARY，17/26。

## T180：原差分初值的任意 L² 强一致性

实际单元重构置于固定原盒L²，真实伴随仍为原平均且不增物理范数。精确边界条带体积趋零和闭包一致连续性先给连续数据逼近，再以实际正交残差收缩及L²稠密性证明任意原数据的强收敛E_hE_h*u→u。无需嵌套网格或原数据正则性。详见 [T180分析](analysis/T180-cell-strong-convergence.md)。AUXILIARY，17/26；其他一致性和完整控制极限继续。

## T181：全 P1 空间任意 L² 初值的一致性

真实紧支撑光滑测试在原L²中稠密，节点插值的实际单元误差与真实Dirichlet成员资格给全P1投影最佳逼近，随maxDiameter→0得到任意原L²数据的强收敛。使用完整conformingSpace和原正交投影，未增加数据正则或网格分级前提。详见 [T181分析](analysis/T181-p1-initial-consistency.md)。AUXILIARY，17/26。

## T182：原平均势重构、时空单元及精确配对

真实单元标量乘子与E_h严格交换，原时空平均系数给连续/离散精确物理配对。真实时间单元×对偶单元的完整分片势保同一L∞界、未覆盖区为零，截面就是同一空间势；Fubini确认实际乘积平均，真实时空指示等距的伴随也为原平均。详见 [T182分析](analysis/T182-potential-reconstruction.md)。AUXILIARY，17/26；强一致性和连续极限继续。

## T183：原差分时空平均势的强一致性

真实有限单元平均在紧集直径与未覆盖测度趋零时逼近任意L²数据。固定原时空盒的实际单元质量、条带体积和距离界内部供应；同一原a.e.有界势的真实分片重构严格等于正交平均，从而强L²收敛，空间和时间步长独立趋零。详见 [T183分析](analysis/T183-potential-strong-convergence.md)。AUXILIARY，17/26；有限元时间势及完整控制极限继续。

## T184：原有限元时间平均势的强一致性

真实固定区间时间平均逼近任意标量L²数据，原有限元分片势保同一a.e.界。真实切片投影误差、Fubini与支配收敛证明原任意有界可测时空势的时间平均强L²收敛；空间仅需有限测度，无空间细化或时空耦合。详见 [T184分析](analysis/T184-time-potential-consistency.md)。AUXILIARY，17/26；继续势项配对与完整极限方程。

## T185：原平均势的弱极限配对

真实乘法误差给平均势与一致测试的强乘积收敛，真实Hilbert弱强配对继而识别势项。原有限元与差分势实例内部使用T184/T183的一致性和保界；显式保留状态统一界、状态弱收敛及测试强逼近前提，仅完成势项。详见 [T185分析](analysis/T185-potential-weak-pairing.md)。AUXILIARY，17/26；继续差分E_h与R_h误差和完整极限方程。

## T186：原差分 E_h 与 R_h 的真实一致性

Kuhn有序几何证明几乎处处最近格点是同一单纯形顶点；真实E_h在该点等于原节点值，非内部节点的零值包含未覆盖边界条带。实际仿射插值及真实弱梯度给 ‖E_hz−R_hz‖₂≤C h‖∇R_hz‖₂，C仅依赖维数且先于全部网格和数据，无长宽比或分级限制。详见 [T186分析](analysis/T186-cell-kuhn-consistency.md)。AUXILIARY，17/26；继续时间重构和状态能量/极限方程。

## T187：原状态能量预算与重构弱极限一致性

真实Bochner时间重构和固定盒运输提升T186空间误差。原隐式状态方程的完整能量恒等式、原势保界及控制零延拓保范数给统一累计刚度预算，实际差分弱刚度严格等于真实弱梯度平方。最终从原方程、初值/控制预算及R_h弱极限得到E_h同一弱极限；梯度统一界由方程内部证明。时间稳定条件dt M≤1/2明确保留，无时空耦合；完整弱子列和极限PDE仍待。详见 [T187分析](analysis/T187-state-weak-consistency.md)。AUXILIARY，17/26。

## T188：原状态的时空H¹₀弱子列

在原H¹₀值Bochner空间中构造实际Kuhn状态时间重构；原方程给统一完整能量范数界，提取同一严格递增子列并保留值和真实弱梯度的弱收敛。结合T187得到原E_h同子列弱极限，最终不再输入R_h弱收敛。详见 [T188分析](analysis/T188-state-weak-compactness.md)。极限PDE及端点仍待，AUXILIARY，17/26。

## T189 / C205 — 原差分方程完整时空弱恒等式

原文 `prop:control-convergence` 在 `paper/main.tex:2385–2400` 以前一时间层测试原状态方程。本批从原 `Physical.ForwardEquation` 推出精确非周期分部求和，保留初终端点；测试遍及完整物理状态空间，不输入伴随方程、预算或网格小量条件。通过实际时间胞元内积身份、原 E_h 物理等距、Kuhn 全弱梯度刚度配对、实际平均势交换和 K_h=E_h B_h，得到全部六项的真正 Bochner 配对恒等式。固定盒和固定 T 版本仅运输相同物理域；实平均势可精确移到测试侧。

详见 [T189 分析](analysis/T189-weak-testing.md)。本批 AUXILIARY、原文17/26；它提供有限网格方程身份，未声称光滑测试强逼近、产品/Bochner空间桥、极限 PDE、连续端点或整个 P021 已完成。

## T190 / C206 — 原 Bochner / 产品 L² 接口

T188 的状态弱极限位于真实 Bochner L²_tL²_x；T183–T185 的原势配对位于真实产品 L²_(t,x)。本批从有限值域简单函数的实际产品代表和 Fubini 范数身份构造线性等距映射，再由真实稠密性延拓到整个 Bochner 空间。实际指示函数、时间胞元及 Cartesian 对偶胞元重构均按原代表严格相同；真实平均势作用和完整配对通过同一映射交换。其 Hilbert 伴随保留全产品测试的弱收敛。

有限时间测度、s-finite 空间测度在原固定盒/时间区间自动满足。只声明真实线性等距映射，未声明满射；弱收敛传递不需要满射。详见 [T190 分析](analysis/T190-bochner-product.md)。保持 AUXILIARY、17/26；测试强一致性和极限 PDE 等仍待。

## T191 / C207 — 原时间测试与有限张量强一致性

真实区间内 FTC 将原后向差商严格识别为导数的原时间胞元平均；固定 T 的实际平均强收敛给差商强极限。前一时间层取样的真实误差为 C·dt·√T，闭区间 C¹ 正则内部供应局部 Lipschitz 常数及 L² 可积性。实际连续双线性 Bochner 张量映射连接变化中的空间因子，原有限张量和及其完整差商都强收敛，固定端点也保同一空间极限。空间因子强收敛明确作为辅助接口输入，尚未清偿原节点插值。

只使用 [0,T] 内连续和区间内导数，无全局延拓、时间网格嵌套或 h/dt 耦合。详见 [T191 分析](analysis/T191-time-tests.md)。AUXILIARY、17/26；原空间测试强逼近、产品 L∞ 测试误差及完整极限方程继续。

## T192 / C208 — 完整 P1 原节点测试的 H¹₀ 强一致性

实际单纯形插值的 Taylor 导数误差、原光滑紧支撑测试内部供应的 Lipschitz 常数和真实节点 Sobolev jet 给出值及弱梯度强收敛。原完整 H¹₀ 范数身份将两者合并；原有限张量和的实际 I_h、前层时间取样、整个和的差商以及固定端点均保留同一插值并强收敛。统一形状常数在所有网格之前固定，只有真实最大直径和 dt 各自趋零，无目标空间收敛输入或时空耦合。

详见 [T192 分析](analysis/T192-p1-tests.md)。AUXILIARY、17/26；差分测试及实际 E_h 产品 L∞ 误差、完整极限 PDE 和状态端点继续。

## T193 / C209 — 原差分节点取样及 R_h/E_h 测试强一致性

全部内点取样在每个实际Kuhn顶点与原紧支撑光滑测试一致，包含边界零值。实际R_h通过值及弱导数唯一性等于完整P1节点状态；原步长比条件内部供应统一形状常数与直径极限。T192给真实H¹₀强极限，原E_h−R_h误差及梯度范数收敛再给E_h的L²强极限。原整个有限张量取样、完整物理差商及固定端点由相同取样和重构组成，无空间一致性输入或h/dt耦合。

详见 [T193 分析](analysis/T193-fd-tests.md)。AUXILIARY、17/26；产品L∞误差、最终势项、极限弱方程和状态端点继续。

## T194 / C210 — 原有限张量测试的产品 L∞ 一致性

原差分 E_h 包含边界条带的误差与原 P1 节点误差，结合前层时间取样，内部给出 `A h+B dt` 或 `A maxDiameter+B dt` 的真实产品 L∞ 界。常数先于所有网格，原整个有限和的 I_h/E_h 身份及产品可测性均已证明。两个尺度独立趋零，原 C∞ 时间测试由区间内 C¹ 接口覆盖；固定 T，不声称测试常数对 T 统一。详见 [T194 分析](analysis/T194-uniform-tests.md)。AUXILIARY、17/26；最终势乘积及完整极限方程继续。

## T195 / C211 — 原有限测试与平均势的强乘积极限

原整个有限光滑张量内部构造为同一产品域的真实有界乘子；T194 的实际 L∞ 误差通过有限测度桥梁给原 P1/差分测试的产品 L² 强极限。原平均势保界及强一致性和 T185 乘法误差在内部合成，得到原 `b_h E_h Φ^- → bφ`，无测试或势收敛输入，无时空耦合。详见 [T195 分析](analysis/T195-potential-tests.md)。AUXILIARY、17/26；完整弱方程及状态端点继续。

## T196 / C212 — 原差分六项弱恒等式的有限测试极限

原全部时间节点测试、真实弱梯度和同一固定势的运输接入原 ForwardEquation。内部清偿变化测试的差商、梯度、势项、控制和端点配对极限，得到原 `eq:conv-limit-identity` 的实际积分等价形式。明确输入已选出的 E/G/K 全测试弱极限及预算、实际初值强极限和终端范数趋零；不声称这些控制选择或连续状态时间迹已在本定理内部构造。详见 [T196 分析](analysis/T196-weak-limit.md)。AUXILIARY、17/26；接入控制序列并识别状态时间迹继续。

## T197 / C213 — 原独立细化控制序列与端点极限

原尺度无穷极限及 dt·S 零极限内部清偿全部物理小量条件，实际 HUM 控制在完整尾段上选择，保留全状态、同一势平均、原单元平均初值和统一费用。真实胞元支撑在原区域，初值重构强趋任意原 L² 数据，物理终端及其重构强趋零；κ,d0 在 T/M 之前，费用常数在全部网格和数据之前。详见 [T197 分析](analysis/T197-refinement.md)。AUXILIARY、17/26；同子列弱极限及连续时间迹继续。

## T198 / C214 — 每个实际控制弱积点的有限弱方程

任意给定控制弱极限先固定，原方程内部供应状态预算并选择同一状态的进一步子列，得到一个 H¹₀ 值 Y 对全部有限原测试满足弱方程。实际 HUM 家族提供原预算及终端消失，真实支撑闭核恢复同一个弱极限的区域控制与费用；任意家族取样均有弱子列。详见 [T198 分析](analysis/T198-weak-accumulation.md)。AUXILIARY、17/26；全 V 测试、V′ 时间导数和 H 连续时间迹仍待。

## T199 / C215 — 全 H¹₀ 测试的原弱恒等式

实际光滑测试在真实 Dirichlet 能量范数下稠密；原有限产品测试等于真实 Bochner 张量经 J 的像。由实际连续映射和内积连续性，原控制有限弱恒等式扩展到任意 H¹₀ 空间测试及端点不受限的 C¹ 时间测试，保持同一个 Y/U/b/y0。详见 [T199 分析](analysis/T199-all-tests.md)。AUXILIARY、17/26；实际 V′ 导数和 H 连续时间迹仍待。

## T200 / C216 — 实际 V′ 时间弱导数

从真实值/弱梯度/产品势算子的 Hilbert 伴随构造 L²(0,T;V) 右端，先证明 pivot mass 的真实 V 值时间弱导数，再经 Riesz 映射得到原状态在实际 StrongDual ℝ V 中的 L² 时间导数及其原 U−Ay−by 积分配对。详见 [T200 分析](analysis/T200-dual-time.md)。没有输入目标导数存在性或 J 满射；H 连续时间迹及原初终值仍待，AUXILIARY、17/26。

## T201 / C217 — 原质量的实际强正则化

真实 Lax–Milgram 构造 (M+εI)⁻¹，证明质量正则化及残差收缩、交换和 range 误差；实际 E 注入清偿 M=E*E 的稠密值域，得到完整 H¹₀ 及 Bochner L² 强收敛。详见 [T201 分析](analysis/T201-mass-regularization.md)。只辅助后续 H 时间迹，尚未声称原状态 H 连续或端点识别；AUXILIARY、17/26。

## T202 / C218 — 真实质量加权的 H 时间迹估计

对实际 V 值弱 H¹ 近似轨迹，原 E*E 质量导数给闭区间每个 H 迹的估计 ‖Eu(t)‖²≤T⁻¹‖Eu‖²_{L²H}+2‖u‖_{L²V}‖E*E du‖_{L²V}，不出现正则化逆范数。详见 [T202 分析](analysis/T202-weighted-trace.md)。原状态 H 连续代表元仍待正则化一致极限构造；AUXILIARY、17/26。

## T203 / C219 — 实际连续质量正则化轨迹

从同一原 Y、载荷 D 的真实质量弱导数，内部构造闭区间 V 连续 u_n、实际弱导数 du_n；u_n=Q_nY、Mdu_n=Q_nD 几乎处处，两项 L² 强收敛到原 Y、D。详见 [T203 分析](analysis/T203-regularized-paths.md)。不假设 Y 连续；H 一致极限与原端点仍待。AUXILIARY、17/26。

## T204 / C220 — 原状态的 H 连续时间代表

以实际质量正则化的两项 L² 强极限和加权迹界，证明 H 路径在 C([0,T];H) 一致 Cauchy，完备性及真实 pathL2 极限识别给原 EY 的闭区间连续代表。接到同一原 Dirichlet 控制状态；详见 [T204 分析](analysis/T204-pivot-continuity.md)。原初终值尚待识别，P021 不提升；AUXILIARY、17/26。

## T205 / C221 — 原控制极限的初终值

将原不限端点的弱测试与真实 H 连续代表结合，标量弱 FTC、线性时间 Green 身份及 Dirichlet 值域稠密性给同一 q 的 q(0)=y0、q(T)=0。完整闭区间连续迹及其原 EY 的 a.e. 身份同时返回；详见 [T205 分析](analysis/T205-endpoints.md)。实际控制族整合与一般空间分支仍待，AUXILIARY、17/26。

## T206 / C222 — 实际盒 FD 弱控制极限的连续零终态

同一实际独立细化控制族的每个给定弱积聚 U，具有原区域零延拓与费用，并产生同一 Y 的真实 V′ 方程、闭区间 H 连续迹、初值 y0 与终值 0；完整原有限弱恒等式同时保留。详见 [T206 分析](analysis/T206-null-state.md)。一般 P1 及整体 P021 未完成，AUXILIARY、17/26。

## T207 / C223 — 实际有限元完整时间能量预算

真实有限维 conforming Galerkin 状态提升到原 H¹₀，值与原函数相同、梯度配对等于原刚度。原 ForwardEquation、势界、dt M≤1/2 与初值/控制预算内部给所有节点与完整 L²_t H¹₀ 预算，无状态界前提或额外网格限制。详见 [T207 分析](analysis/T207-conforming-energy.md)。AUXILIARY、17/26。

## T208 / C224 — 原 conforming 状态紧性、六项测试与 P1 节点身份

实际方程的预算内部产生同一 H¹₀ 时间弱极限和同一子列的原值/梯度弱极限；原六项分部求和恒等式在真实重构空间精确成立，完整 P1 节点测试的 Galerkin 提升等于已证真实 Dirichlet 插值。详见 [T208 分析](analysis/T208-conforming-compactness.md)。尚待原时间平均势与全部 P1 控制极限整合，AUXILIARY、17/26。

## T209 / C225 — 原平均势与 P1 实际有限测试强一致性

真实时间胞平均势的 value/bound 与 Bochner 产品乘法交换精确成立，原平均势弱配对接真实强测试；完整 P1 原物理测试序列的值、真实差分、梯度与初终端点均强一致，无 h/dt 耦合或端点消失条件。详见 [T209 分析](analysis/T209-conforming-potential.md)。完整 P1 弱控制方程整合待续，AUXILIARY、17/26。

## T210 / C226 — 每个实际 P1 弱控制极限的原连续零终态

同一原平均势与实际全 P1 方程的六项测试极限给全部有限弱身份；从真实控制费用、原投影初值和终态范数趋零，内部抽取同一完整能量 Y 并构造其真实 V′ 方程与 H 连续初终迹，保留任意给定 U。详见 [T210 分析](analysis/T210-p1-weak-limit.md)。实际控制族整合仍待，AUXILIARY、17/26。

## T211 / C227 — 实际盒 P1 控制族的每个弱零终态极限

固定 κ/d0 先于 T/M、费用常数先于全部网格和数据；原独立细化、完整 P1 状态、原平均势及投影初值内部产生实际控制族、费用、支撑与指数终态。任意给定弱积聚控制保持原区域代表，并产生同一 Y 的原方程及真实连续零终态。详见 [T211 分析](analysis/T211-p1-refinement.md)。一般凸多面体实现与完整 P021 仍待，AUXILIARY、17/26。

## T212 / C228 — 真实连续弱状态的逐时能量身份

实际质量正则化与完整 H 路径强收敛给 (E*EY)'=D 的真实能量链式法则，任意 t∈[0,T] 和任意连续代表共用同一 Y/D；原控制有限弱身份接入同一实际载荷及原初终迹。详见 [T212 分析](analysis/T212-pivot-energy.md)。唯一性还需局部载荷界，AUXILIARY、17/26。

## T213 / C229 — 原势与载荷的真实局部能量界

真实 J 与时间截断交换，原值/梯度/产品势载荷局部配对保留同一 b/Y/U；原乘子界和等距给局部能量估计，再接真实逐时能量身份。详见 [T213 分析](analysis/T213-local-load.md)。零数据唯一性继续，AUXILIARY、17/26。

## T214 / C230 — 原质量弱能量解唯一性

真实局部能量式与连续 Volterra 估计给零数据解消失；同一原 b/U/初值的任意质量弱能量解及其真实连续迹唯一，无终态假设。原有限弱身份由此识别任意比较解并传递零终态。详见 [T214 分析](analysis/T214-uniqueness.md)。原 StrongDual 表述整合继续，AUXILIARY、17/26。


## T215 — 原强对偶方程及唯一能量解

基线 `9662adfb01356f17d6bdb85ea93c7e47046373b0`，三模块、七定理及一个原能量解定义。对应 `paper/main.tex:2338–2415`，AUXILIARY、17/26。

对任意实际注入连续线性映射 L，两个 L² 函数的映像满足分布时间积分方程，则原函数也满足该方程。测试加权函数真实可积，由 L 与 Bochner 积分交换及注入性反推，未假设逆映射有界或满射。

在原 Dirichlet 空间上取真实 Riesz 映射 `innerSL ℝ`，使用其等距注入性。原 pivotDual 就是该映射复合质量算子，原 dualTimeLoad 是同一映射作用于原载荷；两个 a.e. Lp 代表身份与积分交换给出 StrongDual 弱方程和质量弱方程的双向等价。另直接证明原 pivotDual 状态及原载荷均为真实 V′ 值 L² 函数。因此此处的分布身份确实给原 H¹(0,T;V′) 时间正则，而非形式符号。

`DirichletEnergySolution` 只要求原 Y∈L²H¹₀、同一 b/U 的真实 V′ 方程以及 H 连续代表 q 的原初迹 q(0)=y0，定义不限制终态。已有原零控制状态是该一般能量解。两个该定义下的解转为质量弱方程后，T214 给 Y=Z；不假设任何一方为原离散极限或已有零终迹。

`FiniteDirichletControlIdentity.unique_energy_solution` 从真实有限测试身份内部给该能量解，并对任意同数据能量解 Z 证明 Y=Z 及 `DirichletNullControlState`，其中终态零由已构造解的真实连续迹传递。一般多面体解析与 Carleman 实现仍需清偿；此辅助阶段不提升整条 P021。


## T216 — 任意阶原紧支光滑测试及 H₀ᵐ 空间

固定基线 `2bbedbc1881148eb48d0280570a98d0234ef0813`。对应原稿 `paper/main.tex:2615–2652` 的任意 m≥1 原 H₀ᵐ 空间；构造也允许 m=0。两模块25项声明，AUXILIARY、17/26。

`wordTest` 递归调用实际 Fréchet 方向导数测试，导数仍全局光滑且支撑紧包含原域。通过 List.Perm 的四个构造，特别是原光滑函数二阶导数交换，证明任意坐标置换产生同一实际测试。每个对称多重指标选择排序坐标词，仅作为构造代表；其新增方向的弱导数通过刚证明的置换不变性识别，不把混合导数对称性假定为输入。

用所有上述测试的真实 L² 类及既有有限 Euclidean 场组装构造 `allOrderJet`，逐项证明所有相邻阶的实际分布导数身份。空多重指标给原测试值；每个分量给该多重指标的真实测试导数。截断保留原低阶射流，m=1 与已使用的 H¹ 测试射流完全相等。所有指标恰出现一次，没有使用有序词的重复计数替代原 Sobolev 范数。

`higherDirichletJetSpace` 是这些测试在真实 Hᵐ 图范数中的闭线性包。实际测试相加、数乘仍为测试，证明该闭线性包恰为原测试集合的拓扑闭包；不把 span 的闭包冒充未经核对的测试闭包。其零阶像 `higherDirichletSubspace` 是真实 H₀ᵐ 的 L² 实现，证明它包含所有原测试、嵌入原 Hᵐ、在 Hᵐ 中闭，并在 L² 中稠密。利用现有 Sobolev Hilbert 等价得到真正完备的能量 Hilbert 实现。m=1 与旧 dirichletSubspace 精确相等。

全阶段仅对闭性/注入/稠密等需要原域开性的结论使用 IsOpen；不输入目标测试射流存在、系数光滑性、椭圆正则性或边界迹定理。一般 W^{2m,∞} 系数的乘法、形式与加权估计仍待；不提升 Prop A.1。


## T217 — 任意阶实际弱乘法与 H₀ᵐ 保持

固定基线 `17b0a22b45b9d314f90414b72d3c3198ef129f0d`。原稿 `paper/main.tex:2615–2652` 中光滑权保持 V 和 D(A) 的空间部分；两模块11声明（9定理、2定义）。AUXILIARY、17/26。

现有全阶 Leibniz 场已经由真实分布乘积规则逐阶求导。本批通过置换归纳证明该场的对称性：cons 情形使用原弱导数唯一性，swap 情形使用真实混合弱导数交换，所有调用都核对剩余阶数，未把对称性或乘积射流存在作为输入。对每个对称多重指标组装这些真实 L² 场，证明新射流满足所有原分布导数关系，空指标恰是原乘积。

每个坐标词场由原连续分量映射取得；每项 Leibniz 场是有限个真实有界乘子的连续线性作用之和。有限分量组装得到真正连续 Hⁿ→Hⁿ 的乘法算子，无额外目标范数估计前提。这里 Hⁿ 采用已证明完备并与原 Sobolev Hilbert 范数等价的图拓扑。

在原域上，该乘法作用于任意原紧支光滑测试时，所得射流恰为实际函数乘积测试的全阶射流。由连续映射保持测试闭包，得到 H₀ⁿ 保持。最终对任意真实 boundedSmoothOn 的乘子，使用实际内部 Fréchet 导数构造其全部系数，从任意 Hⁿ 或 H₀ⁿ 原状态内部构造乘后状态；最后给任意 Hⁿ∩H₀ᵐ 的保持（取n=2m即原算子域空间）。

没有假设 Ω 外存在光滑延拓，也没有用点态边界值代替原闭包条件。原权的 smooth 假设在此正常保留；本阶段没有把一般 W^{2m,∞} 算子系数假定为光滑，尚未宣布其弱乘积或完整 Prop A.1。


## T218 — 任意阶原系数形式及统一加权上界

固定基线 `79151186853d57b5e937851b51ace47c05a4e7ff`。原稿 `paper/main.tex:2615–2652` 的 coefficientform 及 unshiftedformbound。两模块17项显式声明（含2个缩写），AUXILIARY、17/26，不提升完整 Proposition A.1。

在 Σ k:Fin(m+1), Sym(Fin d) k 的全部无序多重指标上，使用实际弱射流分量 CLM、原有界乘子的 L² 作用及实际内积，构造连续双线性有限和。积分公式证明其恰为 ∑αβ∫aαβ Dβu Dαv，每个多重指标出现一次；未限制为对角系数或最高阶系数。a.e. 对称系数经真实乘子相等与内积交换得到形式对称。

对任意有界互逆乘子 w、ξ 和任意 q≥1，每个原导数分量的 w-L² 范数由原 Nq,w 范数控制。配对中插入实际 wξ=1，再用系数与标量乘子交换和 L² Cauchy–Schwarz，得到 |a(u,v)|≤(∑αβ bound(aαβ)) Nq,w(u) Nq,ξ(v)。常数在 q、权、符号、时间长度及状态之前固定，仅取决于既定系数界；无权导数或权自身 sup 界进入最终常数，也不要求系数光滑。上界甚至只需 bounded measurable 系数；原 W^{2m,∞} 系数是其子类。

将同一有限和限制到真实 H₀ᵐ 的 conformingHilbert 实现，明确证明能量范数平方正好等于所有 Dαu 的 L² 范数平方之和，并给出原积分公式、对称性和加权上界。由已证明真实 H₀ᵐ 在 Hᵐ 中闭、在 L² 中稠密，及原文给定的同一形式 Hᵐ coercivity，构造 OriginalForm；没有假定目标加权上界或额外正则性。此处 coercivity 是原命题的原始输入，尚未断言该关联算子的 H^{2m} 域身份或图界。

局部 ContinuousAdd 实例只是显式选择 mathlib 已有强对偶 IsTopologicalAddGroup 的投影，解决推断歧义；不修改弱射流的图拓扑、范数或任何数学条件。一般系数的 W^{2m,∞} 弱乘法、交换子和加权下界仍待。


## T219 — 真实低阶参数项的任意小常数插值

基线 `b41b6861b988e758d026fed32f5d5802e411b636`。原稿 `paper/main.tex:286` 的固定有界 Lipschitz 域及 `2637–2650` 的 η 插值步骤。1模块9显式声明（8定理、1定义）；AUXILIARY、17/26。

定义 lowerParameterNorm 为全部 k<m 的 q^{m-k}‖D^ku‖ 之和，完整场范数仍是每阶所有无序多重指标的真实 L² 平方和。先证明 R≥1 时 R lower(q)≤parameterNorm(Rq)：每个严格低阶至少给出一个 R 因子。由已验收、已构造的有界 Lipschitz 原域参数插值，选择 R≥C/η 得到任意 η>0 的 lower(q)≤η‖u‖+Cη q^m‖u‖L²。Cη 在 q≥1 和全部原弱射流之前固定。

同时利用 parameterNorm(q)≤parameterNorm(Rq)，得到 R lower(q)parameterNorm(q)≤parameterNorm(Rq)²。再由真实插值、(a+b)²≤2(a²+b²)，选择 R≥2I²/η，得 lower(q)parameterNorm(q)≤η‖u‖²+Cη(q^m‖u‖L²)²。没有把任意小常数插值当作输入。

对原文 r+s<2m 的双和，完整分拆为 r<m 的所有 s≤m，加 r=m、s<m 的剩余项；确切 q^{2m-r-s} 与两个缩放因子相同，故双和≤2 lower(q)parameterNorm(q)。使用 η/2 得原二次估计。最后证明原弱射流积范数≤真实 Sobolev Hilbert 范数（每个场的平方均包含于全部场平方和），将结论提升到实际 H^m 范数；没有错误地把两范数视为相等。原文在 H₀ᵐ 上的使用是其自然子空间限制。

所有阶 m≥0、任意有限维、零状态均覆盖；原 m≥1 是子范围。域的有界 Lipschitz 假设来自全篇设置，未添加扩张算子、目标插值界或光滑状态条件。本批未声称实际系数形式的共轭误差已经由该双和控制；下一阶段仍须证明真实 Leibniz 非主项与共轭形式差界，随后才可与原 coercivity 合并。


## T220 — 真实 Leibniz 余项与原系数共轭形式差

基线 `1039ed66b829e865571f6ba6da574091bd785a80`；原稿 `paper/main.tex:2637–2650` 中共轭形式误差的真实展开步骤。两模块15声明（13定理、2定义），AUXILIARY、17/26。

对既有 derivativeSplits 的全部有序分裂列表，严格证明左词为空的过滤结果恰为单元素 [([],l)]。余项过滤保留每个非空左词及全部原重数；长度守恒使余项的状态词长度严格小于总词长度，因而至多 m−1。全 Leibniz 场精确拆成原无权导数主项和这一真实余项，没有丢失交叉项或把误差估计作为定义。

逐项实际 L² 乘子估计保留 q^(m−|l|)q^|p1|=q^(m−|p2|)，由全部低阶场之和控制。列表范数三角不等式和过滤后长度≤2^|l| 给完整余项界。结合原完整弱 Leibniz 定理及真实互逆乘子，得到每个共轭导数与原导数之差≤2^m C lowerParameterNorm。实际权的内部 wordDerivative 经 intrinsicWordMultiplier 供应全部真实微分关系，最终分量定理不需要外部输入任意假导数或误差界。

将原完整系数形式通过 wξ=1 精确改写为配对 aαβ(wDβv,ξDαz)。每项配对差精确拆为 B(x−p,y)+B(p,y−t)；两侧余项与原分量参数范数界给 |a(v,z)−a(u,u)|≤(Σαβbound(aαβ)) K(K+2) lower(q,u) parameter(q,u)，K=2^m C。该结论覆盖全部低阶/非对角系数，只需要其有界可测性，不假定系数光滑或对称，更没有输入最终形式差估计。

最终 smooth_conjugation_error 的 v、z 是同一个 u 分别乘实际逆权和正权的真实 H^m 射流，零阶身份在声明中明示；完整弱导数关系由已有定理内部推出。只对权而非算子系数使用 BoundedSmoothOn。原相对权导数界 |ξD^l w|、|wD^l ξ|≤C q^|l| 作为这一步明确的权数据输入，C 固定时上述误差常数也固定；下一阶段仍须从原允许指数权的既有统一导数定理供应此 C，并构造所需乘后 H₀ᵐ 状态、接入原 coercivity 与 T219 小常数插值，才可声称完整加权下界。本阶段不提升完整 Proposition A.1。


## T221 — 原一般系数形式的允许权统一加权下界

基线 `1d10859fce3c68f87f9f5e7e166f41e3c90d60c5`；原稿 `paper/main.tex:2637–2652`。一模块4定理，AUXILIARY、17/26；完整 Proposition A.1 的一般 W^(2m,∞) 系数算子交换子尚待。

由真实 H₀ᵐ 乘法保持性和 conformingEmbed 的真实值域，构造给定状态乘光滑有界权后的同一能量空间成员。原允许指数权 w=q^τ exp(qηρ)、逆权 ξ=q^(−τ)exp(−qηρ) 的乘积恒为1；统一相对词导数常数 J>0 由原固定 profile 内部供应，先于所有 q≥1、τ∈ℝ、|η|=1 与状态选取。结论比固定有限 τ_* 更强，不依赖 T 或时间离散。

对任意原 H₀ᵐ 状态 v，构造 u=wv。原完整系数形式（包括非对角、所有低阶系数）与 T220 的真实共轭差界给 |a(v,w²v)−a(u,u)|≤B lower(q,u) parameter(q,u)，其中 B=(Σαβ bound(aαβ))K(K+2)、K=2^mJ。T219 在 δ=c₀/(2(1+B)) 的小常数乘积插值和实际 jet 范数≤原 Hilbert Hᵐ 范数，给误差≤c₀/2 ‖u‖²+(1+B)E(q^m‖u‖L²)²。与原 coercivity 结合得原形式对 u 的 Hᵐ 下界；未输入目标加权估计。

既有真实权共轭与域参数插值给原 N_{q,w}(v)≤DI(‖u‖Hᵐ+q^m‖u‖L²)，平方后 G=2(DI)²。取 c=c₀/(2G)>0 和 C=(1+B)E+c₀/2>0，得 cN²−C(q^m‖wv‖L²)²≤a(v,w²v)，正是原质量余项 q^(2m)‖wv‖²，全部常数先于允许权及状态。没有把最高阶系数作对角化，也没有要求系数光滑；此形式估计仅需其有界可测性和原 coercivity。

最终 closure 包装使用原 SmoothOnClosure ρ S 与原有界 Lipschitz 域，从紧闭包推出 BoundedSmoothOn；不要求域外光滑延拓。通过两次真实 H₀ᵐ 乘法构造 z=w²v，量词为 ∃c,C>0 ∀q,τ,η,w,v ∃z；中间定理对任意已有同值 z 同样成立。原文 Eq. unshiftedcoercive 的完整形式步骤得到供应，但完整 A.1 尚缺一般系数的真实算子交换子，因此不提升论文覆盖。


## T222 — 真实弱有界系数的分布乘积法则

基线 `e9e50330857e19ec60f3f65e664f9b240029fdcc`；原稿 `paper/main.tex:2624–2635` 的一般 W^(2m,∞) 系数算子 Leibniz 步骤。两模块13声明（9定理、4定义）；AUXILIARY、17/26。

对开域 S 上任意方向 e 的真实弱导数 Du=v，先仅将 u,v 作零 L² 延拓，再用同一真实空间磨光核 U_n 构造测试 φU_n。其紧支由原 φ 保证，光滑性来自实际卷积。对 φ 的紧支，卷积半径最终足够小，使每个反射核的整个支撑在 S 内；因此仅在该紧支使用局部弱导数交换公式。得到实际测试导数最终等于 φ V_n+(Dφ)U_n。支撑外 φ=0，该乘积公式同样成立；从未声称零延拓具有跨边界全局弱导数。

真实零延拓、限制、有限乘子均为连续 L² 映射，既有磨光强收敛给 φU_n→φu 及 D(φU_n)→φv+(Dφ)u，均为实际 L² 类的强收敛。对有界可测 w,dw 的真实 L² 代表 W,DW，假设其原全部紧支光滑测试分布身份，将 φU_n 代入并取强极限，得到 D(wu)=wv+(dw)u。此证明仅需 u 的该一个方向弱导数，无光滑代表、全梯度或边界条件输入。

IsWeakMultiplierDerivative 直接定义为原实际 Lebesgue 积分的分布恒等式；在有限测度域，BoundedMultiplier.toLp 由真实a.e.界供应，并证明其与原 IsWeakSpatialDerivative 等价。最终 mul_weakCoefficient 将该真实弱系数条件接入，完成 W¹,∞ 系数与L²弱状态的乘积规则。有限受限测度由原有界域满足；不假定系数 C∞ 或存在光滑延拓，也不把目标乘积公式作为输入。下一阶段仍须迭代有限阶弱系数链，证明实际一般阶算子公式及严格降阶交换子，完整 A.1 尚未完成。


## T223 — 有限阶弱有界系数的完整 Leibniz 与 Sobolev 乘法

基线 `a3993a7a580ebab556f2a780ecb0ac3f81942390`；原稿 `paper/main.tex:2624–2635`。一模块9声明（5定理、3定义、1结构）；AUXILIARY、17/26。

BoundedWeakCoefficient S n 记录原有界可测系数及截至 n 阶的全部真实有界分布导数；其链条件仅在 |l|<n 时要求 D_i a_l=a_(i::l)，由所有原紧支光滑测试的积分身份表达。列表长度超过 n 的存储项无任何导数要求且不参与 ≤n 阶公式；没有把有限 W^(n,∞) 偷换为无限光滑。truncate 只缩小真实链的阶数。

在原有限测度开域上，对任意原 Hⁿ 弱射流，逐项用 T222 的真实弱系数乘积法则，得到完整 derivativeSplits 列表展开的下一阶分布身份。分裂列表保留全部重复项、交叉项和自然二项式重数，长度守恒保证每次调用的系数和状态导数都仍在 n 阶以内。

若已给同零阶乘法值的 Hⁿ 状态，则弱导数唯一性逐阶识别其全部词字段为真实展开。更进一步，使用已证弱混合导数交换及列表置换归纳，证明展开与词排序无关；由此按原 Sym 索引装配真实 Hⁿ jet，内部证明其完整弱链及零阶值等于 a_[]u。连续性由每个原词字段、实际有界乘子和有限和的连续性给出；得到完整弱 Hⁿ 图范数上的真实乘法 CLM，绝非仅赋予目标字段名义上的身份。

所得结论不要求输入乘后状态存在、不要求系数经典导数、Lipschitz代表或域外延拓。原论文有界域满足有限测度；n=0 时弱链为空而得到实际L²乘法。该阶段供应后续一般系数算子的有限 Leibniz 展开基础，未声称已经识别原关联算子的实际微分表达式或完成其严格降阶交换子界。


## T224 — 一般弱系数微分表达式与原关联算子的身份

基线 `7413b28a97681bcf834d35701a7ca878ebac1b99`；原稿 `paper/main.tex:2618–2635`。两模块15声明（13定理、2定义）；AUXILIARY、17/26。

先对真实有限分布导数链逐次分部积分。原紧支光滑 wordTest 的拼接及方向交换由实际光滑混合导数证明，使结果精确为 (-1)^|l| 的测试导数配对。每个 coefficientDifferentialTerm 是原 derivativeSplits(l) 全列表之和 Σ(D^p1 a)D^(p2++r)u，对应实际 D^l(aD^r u)。长度约束 |l|+|r|≤n 保证所有真实系数与状态导数存在；本批内部用 T222 的真实弱乘法供应下一阶分布身份，而非将公式假设为真。

完整 coefficientDifferentialOperator 对所有 |α|,|β|≤m 求和 (-1)^|α| D^α(aαβD^βu)，系数仅为真实2m阶有界弱系数链。将每项真实分部积分配对、原对称坐标字段与 canonical coordinateVector 精确识别，两个符号因子消去，得到与原完整 coefficientJetForm 的测试身份。所有非对角、零阶和低阶项均保留。

该身份通过原 H₀ᵐ 是全部紧支光滑测试的 Hᵐ 闭包，以及原形式与L²配对的连续性，延伸到全部 H₀ᵐ 测试。对任意 u∈H²ᵐ 且原零阶值∈H₀ᵐ，真实Hilbert能量成员由截断jet构造；由原闭对称coercive形式模型的完整关联图等价，得到原算子域成员及算子值等于上述微分表达式。对任意已有原域成员及同零阶H²ᵐ jet，原domain_le内部供应H₀ᵐ资格，利用实际嵌入单射识别同一域成员，无新增边界或光滑状态限制。

最后仅在原一向正则性输入 D(A)⊆H²ᵐ 下，结合上面的反向构造得到 D(A)=H²ᵐ∩H₀ᵐ，并给原 canonical domainSobolevJet 的实际算子公式。没有证明或冒称一般椭圆正则性：该包含关系本来就在 Proposition A.1 的原域假设中，结论明确保留。原graph估计亦尚未在此使用。下一阶段须将允许光滑权的严格降阶Leibniz余项应用于已识别的同一原算子，才完成A2交换子。


## T225 — 一般弱系数原算子的允许权统一交换子界

基线 `03f8c203f00dc90f126a44f9200c5ac56f645752`；原稿 `paper/main.tex:2633–2635` 与 ass:localization。一模块11声明（9定理、2定义）；AUXILIARY、17/26；完整A.1的统一原接口整合仍待。

在T224已识别的真实原微分表达式上，将每个系数项的差精确写为 Σ(D^p1 a)[D^(p2++β)u−wD^(p2++β)v]。这里w与有界系数的真实L²乘法交换、线性映射与完整有限列表和交换，未去除原分裂重数。所有状态词阶数均≤2m。每项范数由实际系数界乘该词差界控制，累加所有原αβ和全部分裂项定义固定的 coefficientOperatorBound；原符号(−1)^|α|的绝对值为1。

取v=ξu、wξ=1，T220真实弱Leibniz余项使每个词差的无权导数主项严格相消，剩余≤2^(2m)J lowerParameterNorm(q,u)。该 lower 只含j=0,…,2m−1，精确保留 q^(2m−j)‖D^ju‖。系数原W^(2m,∞)仅通过真实有限导数的有界乘子及固定有限和进入；没有将其换为光滑系数、输入目标交换子界或保留最高2m阶状态项。

原固定profile给真实ξ=q^(−τ)exp(−qηρ)和全族统一相对导数J>0。取 C=(1+coefficientOperatorBound)2^(2m)J>0，先于全部q≥1、τ、|η|=1、允许乘子和状态选择。由u.value=w v.value内部得到v=ξu，因此最终差界适用于所有同值原弱状态。无T、网格或权绝对sup界进入C；全部τ成立，包含原任意固定有限τ_*。

用T224原域等式和T217真实光滑乘法保持H²ᵐ及H₀ᵐ，证明原关联算子的完整域保持性。最终 higherCoefficient_allowed_commutator 只需原SmoothOnClosure及有界开域、真实有限弱系数、原对称/coercivity和原一向H²ᵐ域资格；内部给允许权域保持，并以同一原域成员canonicaljet识别实际Az−wAv，得到上述lower范数界。以−τ、−η应用同一定理即涵盖逆权域保持，未加强ρ为域外光滑延拓。一般椭圆正则性仍作为原假设，不宣称已证明。接下来将这些结论与已验收A3上下界装配进原AllowedWeightData/AllowedFamily及A1接口，再对完整Proposition A.1验收。


## T226 — 一般阶系数 Proposition A.1 原接口装配

基线 `f616d5d02bde9bd06cc719a33a727b40c5d44675`；原稿 `paper/main.tex:2615–2654` 与 `333–376` 的 A1–A3。三模块7定理，目标完整 P022；在独立论文级验收前覆盖仍为17/26。

先通过原零阶嵌入的单射性，识别真实 H₀ᵐ Hilbert 能量成员与其规范 weak jet；由此 scalarForm 恰是原全系数 coefficientJetForm，而非另造同名形式。T221 对实际能量成员给的统一加权下界通过该身份移至全 H₀ᵐ 原接口，权平方作用是两次真实 conformingWeight，所有中间成员由已证光滑乘法保持性供应。

higherCoefficient_allowed_data_uniform 选定 c,C,Ccomm 后，才量化原域资格 hD、任意 TimeWeight、全部 τ 和 |η|=1。原正/逆权保留同一 D(A)，hD 仅为 Proposition A.1 原域等式所含的一向 H²ᵐ 资格。交换子用实际 inverse-map 身份消去权与逆权，T224 将两次原算子值识别为实际系数微分表达式，再直接使用 T225 统一界。常数不依赖hD见证、T、qmax、τ或状态。完整 Fin(2m) 下阶和恰是原 q^(2m−j)‖D^jv‖，没有最高阶余项。

higherCoefficient_allowed_family_uniform 将 C 取为 max(C_lower,Σαβ‖aαβ‖∞上界)，保持原下界且同时覆盖T218实际全系数Cauchy–Schwarz上界。使用同一原profile的两个符号以及−τ，给 AllowedFamily 的全部字段。常数先于全部TimeWeight及τStar，实际上对全部实τ成立；因此原有限τStar及T统一性保留。逆权对V的保持性由全符号全τ的同一data直接覆盖，无单独假设。

FormSelfAdjoint 的 operator_adjoint_graph_iff 对任意真实CoerciveForm证明：所有域测试满足 ⟨Av,y⟩=⟨v,g⟩ 当且仅当 y 属于同一原域且Ay=g。这是实际无界算子及其Hilbert伴随的图完全相等，并非仅对称性。使用原已构造 (A+1) resolvent，先解 z=(A+1)⁻¹(g+y)，再测试 v=(A+1)⁻¹(y−z)，得到‖y−z‖²=0；反向由实际域对称性。无有限维、谱截断、或额外自伴前提。

最终 higherCoefficient_analytic_realization 接受原有界Lipschitz域、实际有限W²ᵐ∞全部系数、原对称/coercivity、原一向域资格和原完整Sobolev Hilbert图估计。有限受限体积内部由原域有界性生成。返回同一原D(A)=H₀ᵐ∩H²ᵐ、稠密域、闭图、非负性和上述完整自伴图身份，以及对应原graph估计与任意固定SmoothOnClosure profile的全族A2/A3。profile本身从原光滑函数构造，不要求额外有界可测profile输入；完整Hilbert图估计蕴含项目既有jet范数图估计是已证范数比较。

A1的闭稠密H₀ᵐ、实际有界对称coercive形式和完整关联图由T216/T218及OriginalForm直接构造；本批没有证明一般椭圆正则性，也未声称去除了原graph假设。原A1末句“In particular, D(A^(1/2))=V ...”中的谱平方根尚未单独构造；当前结论使用原闭形式及其完整正自伴关联图。独立验收应明确判断这是否足以作为原A1的等价形式接口；若要求字面平方根结论，须将该缺项保留，不能以主接口编译成功自行升P022。原文无修改。


## T227 — 实 Hilbert 正有界算子平方根的收敛构造

基线 `4728609fbece53cc6afcc9013b94592eb23ee87d`；原文A1:353的正平方根形式域身份之基础。1模块14声明（12定理、2定义）；AUXILIARY，原文17/26。

mathlib当前实Hilbert连续算子没有直接可用的完整连续函数演算实例；本批不增加复Hilbert、有限维、紧性或谱分解前提，而在真实实Banach代数内直接构造平方根。

定义标量 c₀=0，c_(n+1)=(1+c_n²)/2。递推证明0≤c_n≤1、单调；单调有界极限满足c=(1+c²)/2，因此c=1。对于任意实Banach代数元素‖X‖≤1，定义P₀=0，P_(n+1)=(X+P_n²)/2。完整归纳证明‖P_n‖≤c_n，并以非交换恒等式 p²−r²=p(p−r)+(p−r)r 证明‖P_n−P_m‖≤|c_n−c_m|。不误用任意p,r交换；所需乘积范数估计均真实成立。

标量收敛于是给实际算子范数中的Cauchy列，完备性构造真实极限P，‖P‖≤1，且P=(X+P²)/2。由此直接推出(1−P)²=1−X。全过程使用实际范数极限和乘法连续性，没有输入目标平方根或平方恒等式。

对实Hilbert空间上的正收缩R，以X=1−R。原IsPositive同时包含自伴和全部向量的非负二次型。Cauchy–Schwarz及‖R‖≤1给0≤⟨Rx,x⟩≤‖x‖²；真实自伴算子的Rayleigh范数刻画给‖1−R‖≤1。P_n逐次为自伴，闭性把自伴传至P；B=1−P自伴且⟨Bx,x⟩≥0，来自‖P‖≤1。其平方恰为R。对任意正R取K=max(1,‖R‖)，先对K⁻¹R构造正根，再以sqrt(K)缩放，得到真实正有界B且B²=R。所有零算子、零空间及非可逆情形均涵盖；无非法除零。

此阶段只构造任意实Hilbert正有界算子的真实正平方根。下一步将其用于原CoerciveForm的实际A⁻¹，证明sqrt(A⁻¹)的范围恰为原V，并把其逆定义为原正自伴A^(1/2)，核对完整组合域和范数身份。尚未在此完成原无界平方根域身份，亦未声称完整P022。


## T228 — 原闭形式的正自伴平方根及完整定义域/能量身份

基线 `4573638d5529914e0140c25f4dfe3689be92afaa`；原稿 `paper/main.tex:353` 的 A1 末句。三模块30声明（26定理、4定义），AUXILIARY；待把原H₀ᵐ值域身份和总接口接入后再重新审核完整P022。

对同一原CoerciveForm b，以已构造的零移位resolvent定义真实 R=A⁻¹=b.embed∘resolventEnergy(0)。原所有V测试身份给实际双线性配对，证明R正、自伴、单射，rangeR恰为原D(A)且稠密。resolventEnergy(0)在原Hilbert能量V中也稠密：对其范围的任意正交向量y，用原coercive形式的连续同构逆取w，再以所有H载荷配对推出embed(w)=0，真实嵌入单射推出w=y=0。没有输入原域或解的额外稠密性。

对任意正有界B满足B²=R，内部证明B单射及稠密，并从原形式测试精确得到 a(R_E f,R_E g)=⟨Bf,Bg⟩。coercivity给‖R_E f‖V≤c⁻¹/²‖Bf‖H。通过mathlib的真实有界线性延拓，将Bf↦R_E f延拓为L:H→V，且L(Bf)=R_E f。由B的真实稠密范围与连续性，将配对身份扩展为a(Lx,Ly)=⟨x,y⟩，同时embed(Lx)=Bx。

原形式有界性进一步给‖x‖H≤(1+‖a‖)‖Lx‖V，故L下有界且范围闭；原R_E范围稠密又包含于rangeL，因而L满射。于是rangeB=range(embed)=原V的实际H值域。这一步实际证明平方根范围资格，并非把目标H₀ᵐ域作为输入，也未只在原D(A)或光滑稠密子集上证明身份。

定义formSqrtDomain为原embed的完整范围，并以B的真实线性单射范围等价逆定义S:Dhalf→H。证明完整图身份 (x,f)∈graphS 当且仅当Bf=x。原H上的正性由⟨Sv,v⟩=⟨Sv,B Sv⟩≥0给出。对任意y,g，所有Dhalf测试的伴随等式等价于y=Bg：测试全部v=Bf，使用B自伴和H内积分离性；因此S的完整伴随图就是自身图，Dhalf由原embed稠密而稠密，不是仅声称对称。

组合图逐点刻画：x∈Dhalf且Sx∈Dhalf及S(Sx)=f，当且仅当B²f=x，当且仅当Rf=x，当且仅当(x,f)∈原graphA。因而S²=A同时包含完整组合域等式及原算子作用身份，绝非仅给某稠密子集的平方公式。对每个原能量成员v，由embed(L(S(embedv)))=embedv及嵌入单射得到L(S(embedv))=v，实际全空间配对身份给‖S(embedv)‖²=a(v,v)。

最终 exists_positive_form_square_root 在内部调用T227已构造的任意实Hilbert正有界算子平方根，供应R的真实B，再输出上述S、正性、完整自伴图、完整平方组合图以及全部原V的能量身份。没有将B、目标sqrt域、能量恒等式或第二表示定理作为新增输入；没有有限维、谱截断、紧嵌入、复化、额外光滑或额外正则性假设。原始b的Hilbert完备、稠密注入、有界对称coercive形式是唯一原数据。该结论直接清偿T226报告F1所要求的数学桥；下一阶段需要将range(embed)与OriginalForm.V在原值域中识别并装配完整一般系数命题，再由独立Agent判定P022。


## T229 — Proposition A.1 完整原陈述，包括平方根形式域身份

基线 `a914d2ede5d27b37e30708efaff64fdf1b783d2d`；原稿 `paper/main.tex:2615–2654`，原A1–A3在333–376。两模块4显式声明（3定理、1结构）。目标完整P022；独立验收之前仍为17/26。

OriginalForm.formSqrtDomain_eq 将T228原CoerciveForm平方根域range(embed)严格识别为同一原值空间V，依据既有conformingEmbed_range，未丢失原能量成员或改变边界。SquareRootData 在原V上直接记录实际线性算子Ahalf的非负性、完整无界伴随图、完整平方组合图等于同一原A图，以及每个v∈V的‖Ahalf v‖²=scalarForm(v,v)。域就是原V，稠密性由原OriginalForm.dense；伴随图量化所有原V测试，平方图量化全部H的x,f及完整中间域成员，不只给原A域上的单向公式。

exists_squareRootData 内部调用T228的真实正自伴平方根存在定理，用两个实际Submodule inclusion在已经相等的域之间转换。所有H值不变，正性、全伴随图和双向平方图直接无损转移；能量身份通过valueEquiv的满射和原scalarForm_value识别。因此没有把Ahalf或目标身份重新列作输入，也没有把sqrt(a(v,v))标量命名为算子平方根。

最终 higherCoefficient_spatial_operators 对原任意有界Lipschitz域、任意一般阶m、全αβ真实W²ᵐ∞弱系数矩阵、原对称及coercivity，保留原D(A)的H²ᵐ资格与原完整Sobolev Hilbert图估计输入，输出上述同一原A的完整平方根数据，同时输出T226的原域等式、稠密域、闭图、非负/自伴、图界和全允许族A2/A3。原形式确为全部系数实际积分，原V是全部紧支光滑测试的Hᵐ闭包H₀ᵐ；空间/形式基础由T216/T218供应。有界形式和表示定理已经实际证明，不额外假设同名目标接口。

对任意原固定SmoothOnClosure空间函数r，内部构造profile且value=r。统一c,C,Ccomm先于全部TimeWeight、τStar、时刻、符号、τ和全状态，因而原任意T>0及固定有限τStar保留；实际强于有限τ范围。A2覆盖V和D(A)正/逆权保持及原严格2m−1阶q幂交换子；A3覆盖同一完整系数形式的双向权上界和σ²测试下界。原A1完整Hilbert图估计明示为原假设；输出旧jet图界仅为已证范数比较，不冒称证明一般椭圆正则性。

T226独立报告F1要求的同一H上正自伴平方根、D(Ahalf)=V、Ahalf²=A含组合域、全V能量身份现在均在最终定理返回的SquareRootData中。该项数学桥依赖T227真实实Hilbert有界正根和T228真实逆根范围/能量构造，均没有新增有限维、谱截断、紧性、复Hilbert、光滑状态或额外正则性限制。原稿没有修改。P022是否可提升由独立Agent针对固定版本、该新返回字段及全部旧依赖做完整论文级验收决定。

## T230 / C246 — 真实光滑凸内域穷竭

一般有界有限半空间交使用实际指数和正则子水平集构造非空、单调、紧内含的 C∞ 凸穷竭；所有边界点真实导数非零。只供应几何，内域 H² 与统一二阶界尚未清偿，P023不提升。详见 [T230 分析](analysis/T230-smooth-exhaustion.md)。

## T231 / C247 — 指数和内域的真实解析边界坐标

实际隐函数定理及非零导数生成正反两向解析图；原内域/边界精确对应半空间/平面，每点真实图导数与逆图导数互逆。只完成光滑内域几何，弱方程坐标变换和边界H²分析仍待。详见 [T231 分析](analysis/T231-level-chart.md)。AUXILIARY、18/26。

## T232 / C248 — 原弱状态的全空间差商工具

真实 L² 平移与强卷积极限给全部弱方向链的步长统一差商界；实际伴随产生差商分部求和，仿射弱传输给与所有弱方向导数的交换。只在全空间原弱身份下使用，未假定一般域的零延拓保留二阶导数。详见 [T232 分析](analysis/T232-difference-quotient.md)。AUXILIARY、18/26，边界H²仍待。

## T233 / C249 — 局部差商有界推出真实弱导数及 H²

实际 C¹/L² 代表的差商经经典导数、可数 AE 身份与精确能量界强收敛；对全部紧支测试应用后，真实差商分部求和及 Riesz 表示给局部弱导数存在和同一范数界。对任意原 H¹ 梯度的仅 L² 延拓，局部一致差商界给同一原状态的完整 H² jet。没有假设跨边界高阶零延拓或目标导数存在。详见 [T233 分析](analysis/T233-difference-criterion.md)。AUXILIARY、18/26；实际 PDE 边界差商界仍待。

## T234 / C250 — 真正边界差商测试与半空间 H²

从 H¹₀ 原闭包证明切向差商及二次差商合法，原弱 PDE 实际测试给常数1的切向梯度差商界。切向测试强极限、混合测试交换及原 PDE 的法向项恢复给半空间全部 H¹₀ 弱解的真实 H² 提升、同一拉普拉斯方程与明确维数常数界。无目标二阶资格输入、无跨界 H² 零延拓。详见 [T234 分析](analysis/T234-dirichlet-difference.md)。AUXILIARY、18/26；变系数/曲边分析仍待。

## T235 / C251 — 真实变系数切向能量与原梯度分布界

真实有界 Lipschitz 系数的差商乘积公式与全部矩阵积分椭圆性，经合法 H¹₀ 二次差商测试给 κ⁻¹(‖f‖+ΣC_ij‖∇u‖) 的步长统一切向梯度界，并传到全部原分布测试。全/局域实际积分身份也已证明。当前要求真实全空间有界 Lipschitz 系数及全空间 AE 椭圆性；其曲边局部化构造和法向恢复仍待。详见 [T235 分析](analysis/T235-coefficient-difference.md)。AUXILIARY、18/26。

### T236 / C252 — actual normal recovery for variable elliptic coefficients

`VariableCoefficientNormalRecovery` derives D_r(a_rr D_r u) from the original divergence-form test equation and already proved tangential/mixed derivatives, then divides by the actual positive normal coefficient with its proved weak product rule. The final half-space theorem derives coefficient derivative bounds from Lipschitz constants and normal positivity from the original a.e. ellipticity; it constructs the same original u in H² with an explicit step-independent bound. Global bounded Lipschitz coefficients smooth on the half-space are explicit inputs. Nonlinear chart pullback, global chart-coefficient extension and uniform convex-domain regularity remain outstanding. AUXILIARY, coverage 18/26; see `analysis/T236-normal-recovery.md`.

### T237 / C253 — actual nonlinear graph coordinates

`NonlinearGraphShear` constructs the actual smooth graph shear and inverse from a smooth height invariant along the normal direction. It proves exact half-space/epigraph correspondence, actual unit Jacobian, full and restricted volume preservation, smooth test chain rules, normal-invariant actual slope multipliers, and actual L² quotient pullback/inverse/integral identities. Unit Jacobian and measure preservation are proved, not extra concrete-shear inputs. This does not yet construct original-boundary graphs or transport nonsmooth weak derivatives/PDEs. AUXILIARY, coverage 18/26; see `analysis/T237-graph-shear.md`.

### T238 / C254 — actual weak graph-coordinate chain rule

`GraphShearWeakTransport` derives the complete weak chain rule for the original nonsmooth state using all original distributional tests, the actual inverse test pullback and the bounded slope product with zero normal derivative. The full H¹ jet is constructed with exact value/gradient identities, complete graph-topology continuity, genuine H¹₀ closure preservation and explicit norm bounds. The domain is the actual preimage under the T237 measure-preserving nonlinear shear. H² transport and transformation of the original PDE/matrix remain pending; no conditional chain rule is counted as established. AUXILIARY, coverage 18/26; see `analysis/T238-graph-weak-transport.md`.

### T239 / C255 — full weak Hessian transport in both directions

`GraphShearHessianTransport` constructs all second weak derivatives of the actual graph pullback using T238 and true slope-derivative multipliers, with explicit bound (1+C)²‖D²u‖+(ΣB_i)‖Du‖. The inverse shear is the actual −ψ map with the same coefficient bounds; AE transport and weak-jet uniqueness recover H² of the exact original H¹ state from H² of its pullback. Global Lipschitz bounds B_i on the actual slopes are explicit geometry inputs. The original PDE matrix transformation and graph construction remain pending. AUXILIARY, coverage 18/26; see `analysis/T239-graph-hessian-transport.md`.

### T240 / C256 — actual graph elliptic coefficients and full weak equation

`GraphEllipticForm` constructs B_b ξ=ξ−ξ_r b and the genuine matrix a_ij=⟨B_b e_i,B_b e_j⟩ from b=Dψ. Full bilinear identities and the genuine inverse yield ellipticity (1+dC)⁻²; actual global smoothness, bound (1+dC)² and Lipschitz constant 2(1+dC)ΣB_i are derived from the stated height/slope qualifications. Actual L² inverse-gradient identities preserve the full H¹ energy, and inverse smooth tests transform the original weak Poisson equation for every test on the exact preimage domain, with actual RHS Pf. No H² or transformed PDE is assumed. Global graph construction, localization and convex-domain uniform control remain outstanding. AUXILIARY, coverage 18/26; see `analysis/T240-graph-elliptic-form.md`.

### T241 / C257 — original weak Dirichlet H² on actual graph domains

`GraphDomainRegularity` combines the actual matrix PDE, H¹₀ transport, half-space variable elliptic estimate and inverse H² transport. Concrete epigraph and hypograph theorems internally prove openness, exact upper/lower half-space preimages and tangential invariance; every original H¹₀ weak Poisson solution acquires a full H² jet with exact original H¹ truncation. Global smoothness and height/slope Lipschitz bounds remain explicit geometry inputs. No all-load existence on unbounded graphs or uniform convex-domain Hessian bound is claimed. Original local graph construction and localization remain pending. AUXILIARY, coverage 18/26; see `analysis/T241-graph-domain-regularity.md`.

### T242 / C258 — actual boundary cutoff and local change of domain

`BoundaryCutoffTransfer` constructs η times the true H¹ zero extension/restriction of the original H¹₀ state. Source/target agreement on the cutoff support supplies actual target H¹₀ closure and the full original-test weak equation with load ηE(f)−2Σ(D_iη)D_i v−Σ(D_i²η)v; no uncut zero-extension PDE or H² extension is assumed. On an open region where η=1, target H² restricts to the same original H¹ state. The final concrete epigraph/hypograph corollaries internally supply target regularity from T241. Actual boundary graph/cutoff construction, finite localization and convex-domain uniform control remain outstanding. AUXILIARY, coverage 18/26; see `analysis/T242-boundary-cutoff-transfer.md`.

### T243 / C259 — original regular boundary gives an actual coordinate height

`CoordinateLevelGraph` constructs x↦x+(g(x)−x_r)e_r, proves its exact normal/tangential coordinates and actual determinant D_rg, and selects r from the original nonzero gradient. The genuine inverse function theorem yields analytic inverse charts preserving all tangential coordinates. Resetting the normal coordinate gives a globally normal-invariant function ψ, analytic on an actual neighborhood, whose graph is precisely the original level there. The concrete exponential-sum exhaustion supplies all regularity inputs and level 1/2 internally. Correct sublevel-side identification and a globally smooth height with bounded first/second derivatives remain pending. AUXILIARY, coverage 18/26; see `analysis/T243-coordinate-level-graph.md`.

### T244 / C260 — actual global bounded smooth height extension

`SmoothGraphHeightExtension` constructs a genuine compact smooth local extension, then composes it with the actual tangential affine projection. The result is globally smooth and normal-invariant and agrees with the original local height near the boundary point. Actual compact derivative bounds and the mean-value theorem internally supply all height and slope Lipschitz constants; none are new inputs to the concrete original-boundary application. The original nonzero coordinate derivative and exact local level identities are retained. Correct sublevel-side identification, cutoff/finite localization and convex-domain uniform control remain pending. AUXILIARY, coverage 18/26; see `analysis/T244-smooth-height-extension.md`.

### T245 / C261 — true original sublevel side and local boundary H²

`SublevelGraphRegularity` proves strict coordinate-line comparison from the original actual normal derivative. Continuity, a convex ball and the actual graph-point preimage construct a neighborhood with exact epigraph/hypograph identity according to the derivative sign. A genuine compact smooth cutoff supplies both support directions for T242, giving H² of the same original H¹₀ weak Poisson state on the original domain intersected with a boundary ball. The final exponential-sum theorem internally supplies all graph, sign, cutoff and regularity inputs from the actual inner/frontier data. Global finite gluing and convex-domain uniform control remain pending. AUXILIARY, coverage 18/26; see `analysis/T245-sublevel-graph.md`.

### T246 / C262 — finite gluing gives genuine global smooth-inner-domain H²

`FiniteLocalH2Gluing` constructs a finite subordinate smooth partition, transfers all original tests into the local domains and proves their complete H¹ jet sum identity. The genuine local weak Hessian identities and L² cutoff contractions give a finite global distributional bound, hence the same original state has a complete global H² jet. Actual compact-closure subcovers combine interior and T245 boundary regularity; the final original exponential-sum domain theorem internally supplies all local geometry and proves its actual negative Laplacian equals the original f. This proves global H² membership on each bounded smooth inner domain; its partition bound is not exhaustion-uniform. Convex uniform control and the exhaustion passage remain pending. AUXILIARY, coverage 18/26; see `analysis/T246-finite-h2-gluing.md`.

### T247 / C263 — original classical normal and tangential Hessian identities

`LevelBoundaryHessian` differentiates the actual constant level-graph composition, proving Du=qDg and D²u[v,v]=qD²g[v,v] for every true tangent v. The second chain rule is derived for actual CLM-valued derivatives; its first-derivative remainder vanishes from the proved Dh=0 for h=u−qg. Actual convex open-segment approximation identifies every exponential-sum level 1/2 point with the original frontier, so the concrete theorem needs only true zero boundary values of a globally C∞ function. The actual Hessian of the original exponential sum is an explicit nonnegative square sum. No Sobolev boundary trace or density is inferred. Boundary flux integration, H² strong approximation and the exhaustion-uniform estimate remain pending. AUXILIARY, coverage 18/26; see `analysis/T247-level-boundary-hessian.md`.

### T248 / C264 — actual convex level-boundary flux

`Geometry.ConvexBoundaryFlux` connects the existing gradient vector and spatial Laplacian to actual first/second Fréchet derivatives. With N=∇g, p=‖N‖² and w_i=p e_i−N_i N, a full bilinear expansion proves ΣH(w_i,w_i)=p(p trace(H)−H(N,N)). Actual zero-boundary derivative identities then give p(Δu inner(∇u,N)−D²u[∇u,N])=q²ΣD²g[w_i,w_i]. The final original exponential-inner-domain theorem supplies all identities, regularity and convex Hessian positivity internally from original boundary zero values and original geometry. No sign assumption on q or extra flux hypothesis; both actual flux and Laplacian are C∞. Classical AUXILIARY only, 18/26; integrated identity, strong H² boundary approximation, uniform estimate and original-polytope limit remain pending. See `analysis/T248-convex-boundary-flux.md`.

### T249 / C265 — actual weighted Hessian integration

`Spatial.WeightedHessianIdentity` proves two actual whole-space integration-by-parts identities for a genuine compactly supported C∞ weight η and arbitrary global C∞ u,g. The full ordered Hessian square sum satisfies ∫η[(Δu)²−Σij(DiDju)²]=∫κ F(u,g) whenever the true derivative identity Dη=−κDg holds; F is exactly T248's original flux. All product-rule weight terms, mixed derivative order, signs, finite sums and integrability are checked. The same weight identity gives ∫κ‖∇g‖²=∫ηΔg. The actual level cutoffs and their chain rule, layer limits, strong H² boundary approximation and uniform estimates remain pending. AUXILIARY18/26. See `analysis/T249-weighted-hessian-identity.md`.

### T250 / C266 — actual smooth level cutoff and layer

`Geometry.SmoothLevelCutoff` defines actual ηε=transition((a−g−ε)/ε), κε=transition'((a−g−ε)/ε)/ε. It proves global C∞, 0≤η≤1, κ≥0, exact Dη=−κDg, both closed plateau derivative zeros, full support inclusions tsuppη⊆{g≤a−ε} and tsuppκ⊆{a−2ε≤g≤a−ε}, genuine compactness when closure{g<a} is compact, and pointwise indicator convergence for every positive εn→0. Substitution into T249 internally supplies all weight/derivative qualifications for both exact integrals. ε>0 is explicit for all geometric and positivity uses; no boundary measure-zero hypothesis. Classical AUXILIARY18/26; layer bounds/limits, uniform Hessian estimate and strong H² approximation remain pending. See `analysis/T250-smooth-level-cutoff.md`.

### T251 / C267 — classical convex uniform Hessian estimate

`Spatial.ClassicalConvexHessian` proves the actual thin-level-layer positivity from the compact bad-set maximum, mass bound ∫κ‖∇g‖²≤∫S|Δg|, and dominated convergence ∫ηεnF→∫S F with the genuine indicator domination. Original boundary flux≥0 and Dg≠0 give weighted defect≥−δM for small ε; successive ε→0 and δ→0 yield ∫S full ordered HessianSq(u)≤∫S(Δu)². The final `halfspaceSmoothInner_classical_hessian_bound` internally supplies all geometry and flux data from the actual bounded halfspace intersection, a real inner point and actual classical frontier zero values. Constant exactly1, uniform in inner-domain index; globally C∞ u remains explicit. AUXILIARY18/26: boundary-preserving strong H² approximation, transfer to the original weak state and polytope exhaustion still pending. See `analysis/T251-classical-convex-hessian.md`.

### T252 / C268 — full H² strong transport by the actual graph shear

`Spatial.StrongH2GraphTransport` constructs a unique weak-jet lift of an actual scalar L² continuous linear map after genuine target Sobolev membership is proved. Its graph is the closed value equality set in the complete full Sobolev product topology. Applied to T239's actual H² graph pullback, this yields full H² continuity, exact actual value/AE identities, original H¹ truncation, true H¹₀ preservation and real smooth-test compatibility. The generic existence input is internally supplied in the concrete shear theorem; no target H² qualification is newly assumed. This is fixed-chart continuity only, not an exhaustion-uniform estimate. Actual boundary-preserving strong density remains pending; AUXILIARY18/26. See `analysis/T252-strong-h2-graph-transport.md`.

### T253 / C269 — actual box approximation in the complete H² topology

`Spatial.BoxStrongH2Density` reconstructs actual Euclidean L² fields from all scalar components and transfers their strong limits into the full weak-jet graph topology. The actual restriction of global smooth all-order jets has the precise first/second coordinate representatives. Applying this to the existing box zero-boundary approximation gives globally compact smooth functions with exact original frontier zero values, true H¹₀ membership of every approximant and full H² strong convergence to the same original H²∩H¹₀ jet. No H²₀ condition or general-domain density is assumed. Curved-boundary localization/gluing and weak uniform-estimate transfer remain pending. AUXILIARY18/26; see `analysis/T253-box-strong-h2-density.md`.

### T254 / C270 — genuine H²∩H¹₀ topology and continuous boundary cutoff transfer

`Spatial.StrongH2CutoffTransfer` proves the actual H²∩H¹₀ subspace closed and Banach, then lifts fixed actual scalar cutoff maps by target weak-jet uniqueness and the full Sobolev closed-graph theorem. Target H² membership comes from T242's actual localized weak equation with internally supplied original negative Laplacian, not an assumed Hessian. The explicit generic target regularity is supplied for actual boxes, both global graph sides and original smooth inner domains. Full H¹ truncation, true H¹₀, AE values, full H² strong continuity and actual global smooth-product compatibility are preserved. Actual domain agreement on {η≠0} identifies true frontiers, so box zero-boundary approximants transfer with true target zero values to the exact cutoff-transferred state. No uniform norm or uncut limit identity is claimed. Compact support/one cutoffs and curved-boundary density still remain; AUXILIARY18/26. See `analysis/T254-strong-h2-cutoff-transfer.md`.

### T255 / C271 — same-state compact half-space and interior strong approximation

`Spatial.CompactHalfspaceDensity` proves that actual double cutoff transfer returns the same whole H² jet when ηu=u a.e. Compact value support and a genuine cutoff-one condition internally supply that identity. For both actual coordinate half-spaces it constructs a positive-side-length box whose normal face is the boundary plane and a true compact smooth cutoff from a ball covering the arbitrary compact support. Coordinate bounds prove both domain-support agreements; prior tangential invariance supplies actual weak regularity. The final theorem thus constructs global compact smooth zero-frontier, genuine H¹₀ approximants converging in full H² to the original compactly supported H²∩H¹₀ state, with no box/cutoff/density input. A positive-dimensional full-space variant also constructs interior compact approximation. Curved inverse transport and finite gluing remain pending. AUXILIARY18/26; see `analysis/T255-compact-halfspace-density.md`.

### T256 / C272 — actual compact graph-domain strong H² approximation

`Spatial.CompactGraphDensity` constructs the actual inverse shear as a full H² continuous map with exact values, both whole-jet inverse identities and true H¹₀ preservation. Actual global smooth compositions, including boundary-crossing functions, agree with these full jets. Compact value support pulls back to a genuine compact set; T255's same-state half-space approximation then returns through the actual inverse. Every resulting global compact smooth function vanishes on the entire original frontier, remains in true H¹₀ and converges in full H² to the same original state. Both concrete graph sides supply their openness and exact half-space preimages internally; height/slope qualifications remain explicit. Fixed-chart continuity is not a uniform exhaustion estimate. Original-domain finite gluing and weak uniform control remain pending. AUXILIARY18/26; see `analysis/T256-compact-graph-density.md`.

### T257 / C273 — complete strong zero-boundary density on the original smooth inner domains

`Spatial.FiniteStrongH2Density` proves actual nested cutoff recovery of precisely ηu, constructs outer cutoffs and both local interior/graph models, and combines their real global smooth approximants by a genuine finite subordinate smooth partition. The actual localized H² jets sum exactly to the original state; full H² strong convergence, true H¹₀ membership and all actual frontier zero values survive finite summation. Compact closure supplies the finite cover internally. The final exponential-sum inner-domain theorem supplies all regular analytic boundary geometry from the original bounded finite half-space data, an actual inner point and d>0. It assumes no density or approximant data. Weak uniform Hessian control and the original polytope exhaustion remain pending. AUXILIARY18/26; see `analysis/T257-finite-strong-h2-density.md`.

### T258 / C274 — actual weak convex Hessian bound uniform in the exhaustion

`Spatial.WeakConvexHessian` identifies genuine weak smooth-jet components and negative Laplacian with their actual classical representatives, bounds every symmetric component square by the full ordered classical Hessian sum, and passes the resulting norm inequality through full H² strong density. For every original H²∩H¹₀ state on an actual exponential-sum inner domain, ||D²u||²≤N_d||−Δu||², where N_d=card(Sym(Fin d,2)); the corresponding norm bound uses sqrt(N_d). All classical and density inputs are internally supplied from original bounded half-space geometry, an actual inner point and d>0. The constant is independent of inner-domain index and all charts/partitions. Original-polytope exhaustion and the full analytic package remain pending. AUXILIARY18/26; see `analysis/T258-weak-convex-hessian.md`.

### T259 / C275 — genuine original convex polytope regularity and operator domain

`Spatial.FiniteHalfspaceRegularity` constructs actual weak solutions on a shifted nonempty smooth exhaustion of any original nonempty bounded finite strict half-space intersection. True inner H² lifts and the dimension-only uniform Hessian bound feed the genuine original-domain exhaustion theorem. Actual weak Dirichlet uniqueness recovers the entire given original H¹ state. Poincaré/gradient bounds then yield the full H² estimate K||f||; the original form-operator domain is exactly H²∩H¹₀ and its canonical jet has a positive graph bound. No regularity, approximating solution, exhaustion or uniform-bound premise remains in the concrete result. It applies in all positive dimensions, including original d=2,3. The full Corollary A.2 analytic package still awaits assembly/review. AUXILIARY18/26; see `analysis/T259-finite-halfspace-regularity.md`.

### T260 / C276 / P023 — original Corollary A.2, complete spatial analytic realization

`Spatial.DirichletAnalyticRealization` packages the genuine original Dirichlet operator's full positive self-adjoint square root and energy on H¹₀, exact H²∩H¹₀ operator domain, dense domain, closed graph, nonnegativity, full adjoint-graph equality and positive H² graph estimate. For every fixed original smooth spatial weight it constructs the actual identical profile and chooses constants before all original TimeWeight objects and τStar values, supplying the complete signed AllowedFamily. Concrete arbitrary nonempty bounded finite half-space domains (in particular d=2,3) and all positive-dimensional boxes internally supply regularity; no elliptic or density premise remains. This is the full original A1–A3 claim, pending fixed-source independent PAPER acceptance. It does not claim A4/Proposition A.3. See `analysis/T260-dirichlet-analytic-realization.md`.

## T261 / C277 / P011 — original convex-polytope P1 numerical realization

`finite_halfspace_p1_realization` supplies the complete original Proposition 6.1 numerical data on every nonempty bounded convex polytope represented by finite strict halfspaces, 0<d≤3. Actual T259 Dirichlet H² domain inclusion is internal. Full original P1 space, L² projection/inclusion, exact Galerkin stiffness, ambient L² load, real L²(ω) control and restricted weights are preserved. The exact existing full-P1 construction supplies its proved projected weighted-test witness Π_h(σ²z) and derivative; the generic assembly's hD is no longer an input to the concrete endpoint. Uniform constants precede all graded shape-regular meshes, time weights/grids and states; error scales Ch/Ch²/0 and only h*qmax≤δ remain. Both signs/all allowed powers persist. Independent PAPER acceptance is required for P011; this does not claim P024 or downstream general-domain CE/control.

## T262 / C278 — curved smooth-inner heat integral identity

The true Gaussian heat flux on each `halfspaceSmoothInner` boundary is nonpositive: actual analytic-level zero data yield the gradient multiple and time derivative zero, the unnormalized flux is `2 D_N L a² ‖N‖²`, and actual convex support gives the sign. Compact cutoff IBP and a real shrinking-layer/dominated-convergence argument prove the full divergence integral sign, without a surface Gauss hypothesis. Actual bounded-domain product integrability/Fubini and periodic time-flux cancellation then prove `halfspaceSmoothInner_smooth_heat_carleman_inequality`, bulk≤weighted original heat residual, coefficient one for every inner index. Smooth periodic core and true boundary zero data are explicit. Uniform quantitative absorption, C² weights and weak-state/original-domain passage remain separate; AUXILIARY, no P024 promotion.

## T263 / C279 — uniform inner-domain, two-sign, interval-C² heat estimate

`halfspaceSmoothInner_uniform_interval_C2_heat_both_signs` chooses the actual negative Gaussian spatial profile, λ, β, q_c and C using the fixed outer finite-halfspace domain and observation W, before every inner-domain index n. It covers every n containing the fixed center, all T>0, the original closed-interval C² q class with matching value/first/second endpoint derivatives, ε=±1 and all globally smooth periodic states vanishing on the actual curved inner frontier. Actual observation is over inner(n)∩W; W need not fit inside each inner domain. Genuine Gaussian absorption and gradient return, product-measure reflection, C² periodic smoothing and dominated integral limits are proved/reused with their correct quantifiers. Constants do not depend on curvature, n, T, q or state. Full weak-state/original-domain passage is not yet claimed; AUXILIARY, P024 pending.

## T264 / C280 — full weak inner-domain heat estimate

The three modules `Spatial/InnerGraphDensity`, `Spatial/DomainHeatIntegral`, and `Spatial/UniformInnerWeakHeat` extend T263 to every original periodic graph and weak trajectory on each actual smooth inner domain. Actual full H² strong density and regularity imply genuine operator-graph and periodic-core density; exact Fubini identities match the original weighted Bochner energies, weak gradient, heat residual and W observation. Continuity closes the same estimate. Common profile and constants precede all inner indices, T, original closed-interval C² weights, both signs and states. No density, approximation, or heat inequality premise remains in the concrete result. The only domain-index condition is that the chosen common center belongs to that inner domain. The final interval/trajectory statements require no arbitrary global q behavior. AUXILIARY: original-polytope exhaustion remains before P024 can be claimed; coverage 20/26.

## T265 / C281 — genuine strong exhaustion of original Dirichlet solves

`DirichletExhaustionStrong` proves exact energy orthogonality of the original weak solution minus the inner solution's H¹ zero extension, then best compact-test approximation and full-sequence strong H¹ convergence on increasing open exhaustions. `SubdomainLpLimit` proves actual zero-extension/restriction equals the domain indicator and converges strongly in original L², with genuine squared-norm domination. `InnerGraphLimit` constructs every inner original graph coefficient by the true coercive zero-shift resolvent of the restricted original operator load; values, weak gradients and operator loads converge in the original spaces. All geometry is supplied for shifted exponential inner domains. No H² zero-extension claim or additional density/regularity premise is introduced. AUXILIARY: periodic heat-energy limit remains before P024; 20/26 unchanged.

## T266 / C282 — actual weighted zero extension and periodic harmonic limits

`Spatial/SubdomainWeightedExtension` proves actual L² zero-extension CLM, multiplier/cutoff commutation and exact weighted time-square preservation for identical spatial profiles. `Continuous/HarmonicLpMap` gives actual harmonic Bochner continuity and CLM commutation. `Spatial/DirichletHarmonicFields` identifies all four original harmonic fields, including the genuine canonical weak gradient. `Spatial/DirichletHeatFields` packages values/weak time derivatives/operator fields/weak gradients in their original L² product, with actual zero extension, without asserting outer-domain operator membership. `Spatial/HarmonicDomainLimit` constructs actual inner periodic harmonics whose four fields converge strongly on an increasing open exhaustion, using T265's actual resolvent coefficient approximations. Fixed-T continuity bounds do not enter the uniform CE constant. AUXILIARY: finite-sum/dense closure and the original-domain CE remain; P024 not promoted, 20/26.

## T267 / C283 / P024 — full original weak periodic heat estimate

The actual four-field L² product has continuous original weighted left/right heat energies, exactly preserved by domain zero extension under a common spatial profile. The submodule of original periodic states approximable in these four fields is dense by the actual harmonic-state theorem. A uniform inner-domain estimate therefore passes to the entire original periodic graph with the same constant. This abstract inner-CE premise is discharged by T264 on a fixed tail of the actual smooth finite-halfspace exhaustion.

`finite_halfspace_weak_C2_heat_both_signs`, `finite_halfspace_weak_interval_C2_heat_both_signs`, and `finite_halfspace_original_weak_C2_heat_both_signs` cover the original domain and all weak periodic states, the original closed-interval C² q class including all endpoint identities, and both signs. One common Gaussian-minus-two spatial profile and β, qc, C are chosen before every period, q and state. No H² zero extension or membership of an extended inner state in the outer operator domain is asserted.

`finite_halfspace_heat_continuous_data` expresses the result in the actual continuous transfer interface, with the original Dirichlet model and heat differential family, exponents (3,1;3), and `IntervalQClass`. Together with the unchanged `box_heat_continuous_data`, it covers every domain of Proposition A.3 / Corollary A.2. The finite-halfspace theorem is stronger in dimension and observation inclusion than the original proposition; all original assumptions imply its premises. The profile's existing global smoothness and negativity lemmas are retained. Paper coverage P024 requires independent exact-version acceptance; full details in `analysis/T267-original-weak-heat.md`.

## T268 / C284 / P014–P015 — general-polytope physical observation and controls

The complete original-domain continuous heat estimate, actual finite-halfspace H² graph regularity and the actual bounded Lipschitz charts supply the analytic inputs of the existing conforming transfer theorem. The genuine full P1 numerical data supply all original N1–N5 inputs internally. `finite_halfspace_p1_physical_load_carleman` retains the original h^(-4/5)/dt^(-2/5) range and constants preceding every mesh, time weight and state.

`finite_halfspace_p1_physical_observation_control` uses the actual Galerkin stiffness, projected bounded potentials, actual regional control and its true adjoint. Its `PhysicalObservationControl` conclusion contains both the original relaxed adjoint inequality with exp(-2d0S) remainder and controls for every initial datum with exp(-d0S) terminal error. Original physical mesh/potential conditions and all T/M uniformity remain explicit. Together with the unchanged original Cartesian box observation and control declarations it targets Theorems 7.2 and 7.3. Whole-paper coverage is updated only after exact-version independent review; see `analysis/T268-physical-observation-control.md`.

## T269 / C285 / P017–P018 — original terminal-filtered results

The original full P1 physical estimate on bounded finite-halfspace domains now supplies `finite_halfspace_p1_filtered_observation_control`. With the actual Galerkin Rayleigh quotient and original spectral-gap conditions, it proves the exact 2C0 observation bound for all terminal states in F and supplies actual regional forward controls for every y0, with cost sqrt(2C0), exact vanishing of the orthogonal terminal F projection, and exp(-(1-θ)d0S) full terminal norm. The common C0 is enlarged before all meshes and F to cover the proved penalty constant; no F-invariance assumption is introduced. Together with the unchanged Cartesian filtered observation/control declarations this covers Theorem 7.5 and Corollary 7.6. Independent exact-version acceptance is required; see `analysis/T269-filtered-observation-control.md`.

## T270 / C286 / P021 — actual control convergence on all original realizations

The two transparent propositions `Physical.FiniteHalfspaceP1Refinement` and `Physical.FiniteHalfspaceP1NullLimits` state the full dependent-mesh conclusions without adding premises. Their proved theorems construct actual regional controls for a common sufficiently large tail along arbitrary independently vanishing spatial and time sequences, for the original fixed spacetime potential cell averages and L²-projected initial data. They retain all actual forward equations, uniform control/exponential terminal bounds, actual supported time-cell reconstructions and strong initial/terminal limits.

The final theorem supplies relative weak compactness and proves that every ambient weak accumulation point is the genuine extension of a regional L² control with the uniform bound. The same original state satisfies the full variational identity, the original V′ weak evolution, an H-continuous trace, initial value y0 and terminal value zero. All graph, density, support, endpoint and PDE facts come from the established actual general-domain limit theory, with no compactness/consistency/terminal-identity premise added. Together with the unchanged full Cartesian null-control-limit theorem this covers Corollary 7.9. Fixed-version independent acceptance and current-dependency reconciliation are required before final paper coverage is declared complete; see `analysis/T270-full-control-convergence.md`.

具名结果以外，v1 各条备注的 Lean 声明、几何范围和剩余推论见 [V1 remarks](analysis/V1-remarks.md)。
