**Email:** bojue.math@gmail.com\
**Version:** 1.0.5\
**Last Updated:** 2026-11-30 00:28:02

# `Specification`

`Status` `Proposed`

## `Requirements`

```mermaid
flowchart LR
    content["仓库内容"] -->|词条| entries["词条格式与索引"]
    content -->|协议| protocols["状态、规则与核查"]
    content -->|图表| diagrams["有向图约定"]
```

### `Dictionary entries`

每个概念只有一个权威词条。依次写英文二级标题、`Chinese equivalent` 和中文定义，并在分类索引登记一次。用 `Related terms` 链接有用的关联。显式关系使用约定的名称和方向。[词条模板](templates/term.md) · [分类索引](dictionary/taxonomy.md) · [关系](dictionary/semantic-relationships.md)

### `Protocols`

按模板记录状态、范围、规则、例外、示例和核查方式。维护者审核后可由 `Proposed` 改为 `Adopted`。标为 `Deprecated` 时说明原因，附上已有的替代方案。[协议模板](templates/protocol.md)

### `Repository content`

引用外部标准时注明来源。文本用 `UTF-8`，内部链接用大小写准确的相对路径。命名遵循协议及其例外。提交前实际核对链接、编码和命名。[文件命名](protocols/file-naming.md) · [目录命名](protocols/directory-naming.md)

### `Directed diagrams`

- 使用 `Mermaid flowchart`。默认从左向右阅读。节点使用现有术语、文件名或步骤名。
- 实线箭头从来源指向目标。按图的用途标明归属、导航、步骤或语义关系。同一来源下的分支表示并列。平行对照使用无箭头虚线。
- 分类、定义和规则以正文为准。图旁保留普通链接供查阅全文。图表改动需核对节点、箭头方向和对应链接。

### `Document layout`

本仓库的 Markdown 文档在标题之前的左上角依次放置以下三行，加粗字段名。分页输出在每页左上角重复相同的页首。合并到术语表的词条沿用术语表的页首。

```markdown
**Email:** bojue.math@gmail.com\
**Version:** 1.0.0\
**Last Updated:** 2026-11-29 11:16:36
```

- `Email` 固定为 `bojue.math@gmail.com`。
- `Version` 使用 `MAJOR.MINOR.PATCH` 数字格式，从 `1.0.0` 开始。各字段按本仓库的[文档修订版本规则](protocols/versioning.md#document-revision-version)递增。
- `Last Updated` 记录文档实际最后修改的当地日期和时间，采用仓库约定 `YYYY-MM-DD HH:mm:ss`。时间使用 24 小时制，精确到秒。例如 `2026-11-28 09:15:42`。复制模板时，将占位符替换为实际日期和小时。

### 中文写作与术语格式

以下为本仓库的编辑约定, 也供采用本规范的项目使用. [规则来源](https://github.com/bojuewang/booklets/blob/main/AGENTS.md)

- 正文使用英文半角标点. 下列中文术语引号规则优先适用. 直接引文, 代码和公式保留原有标点与符号.
- 普通英文术语和缩写直接写在正文中, 例如 distance correlation 和 GFM. 文件名, 路径, 命令, 代码标识符及字段名使用 Markdown 行内代码格式, 例如 `dcor` 和 `rank_ic`.
- 中文关键词和需要加引号的中文术语使用直角引号 `「」`, 例如「动力波」和「参数估计」.
- 中英文并列时, 写作「距离相关」(distance correlation, `dcor`).

### GitHub Markdown 与数学公式

- 使用 GitHub Flavored Markdown (GFM) 语法编写 Markdown 文档. [GitHub Flavored Markdown 规范](https://github.github.com/gfm/)
- 数学公式沿用 LaTeX 记号和美元符号定界. 禁止使用带 `math` 标记的围栏代码块. [GitHub 公式文档](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

#### 定界符与换行

- 简单行内公式用单个美元符号定界, 例如 `$s=0$`. 在 GitHub 文件页阅读的 Markdown 中, 新写或修改的行内公式含下标 `_`, 星号 `*` 或其他可能与 Markdown 冲突的字符时, 使用美元符号加反引号的写法.

  ```markdown
  这里 $`|\alpha|_{\mathsf g^{-1}}`$ 是协向量的对偶范数.
  在平面直角坐标下, $`(dH)^{\sharp_\delta}=\nabla H`$.
  以 $`\mathrm{II}_{ij}=\langle X_{ij},N\rangle`$ 为约定.
  ```

- 独立公式使用 `$$` 定界, 起止定界符各占一行, 块前后留空行. 矩阵, 列向量和多行推导使用块公式. 矩阵和列向量的每一行在源码中单独写一行, 用 `&` 分列, 用 `\\` 换行.
- 换行时不加可选行距, 禁止使用 `\[4pt]` 或 `\\[4pt]` 这类写法.

  ```markdown
  $$
  D^2 b =
  \begin{pmatrix}
  0 & \alpha \\
  \alpha & 0
  \end{pmatrix}.
  $$
  ```

#### LaTeX 命令兼容性

- 行内公式和独立公式中的除法一律用 `\frac{分子}{分母}` 表示, 不使用斜杠 `/` 或除号 `\div` 表示除法.
- 行内公式和独立公式中的乘法通常用因子并置表示, 必要时用 `\,` 添加薄空格, 例如 `100\,f(x)`. 避免用程序代码中的星号 `*` 表示乘法.
- 公式内使用显式 LaTeX 命令书写可能与 Markdown 语法冲突的符号. 星号下标写作 `h_{\ast}`, 以免裸星号被解析为强调标记.
- 可伸缩花括号写作 `\left\lbrace ... \right\rbrace`, 范数写作 `\lVert ... \rVert`, 以免 Markdown 消耗标点前的反斜杠.
- GitHub 发布版的行内和块公式都避免使用 `\operatorname`, 本仓库的 GitHub 预览曾拒绝该宏. 用 `\mathop{\mathrm{diag}}` 和 `\mathop{\mathrm{div}}` 保留直立字形和算子间距.

  ```markdown
  $$
  \boxed{
  \partial_t h
  - \mathop{\mathrm{div}}_{\delta}\mathcal A_{\delta}(h,d(b+h))
  = r.
  }
  $$
  ```

#### 微分算子与微分方程记号

- gradient $\nabla$
- Hessian $\nabla^2$
- Laplacian $\Delta$
- differential $`df_p[v]`$
- derivative $\frac{\partial F}{\partial x}$, 满足 $`\langle\frac{\partial F}{\partial x},dh\rangle = dF_x[h]`$.
- time variable $t$
- space variable $`x = (x_1,...,x_n)`$
- partial derivative $`u_t`$, $`u_{xx}`$
- curvature $\kappa$
- fundamental form $`d^n f_p[h_1,...,h_n]`$

#### 核查

检查本次新增或修改的正文和公式. 核对术语、标点、定界符、下标和矩阵换行, 并在可用的 Markdown 预览中检查显示效果. 以 GitHub 为发布目标时, 在可访问的 GitHub 文件页确认公式渲染. 仅检查源码或本地预览时, 在交付中说明尚待完成的验证.

### `Audience-oriented documentation architecture`

为智能体提供独立项目上下文有实际价值时，可采用此模式。小型仓库可把背景保留在普通 README 中。复杂仓库可在上下文文档中链接到子系统各自的权威资料，并通过适用的作用域指令管理操作规则。本仓库对采用的模式作如下约定。

| 文档 | 受众 | 职责与信息所有权 |
| --- | --- | --- |
| [README.md](README.md) | 人类 | 项目描述与常用导航 |
| [README__agents.md](README__agents.md) | 外部项目智能体 | 查阅工程词典的接入方式和协议入口 |
| [AGENTS.md](AGENTS.md) | 智能体 | 必须或允许执行的操作、约束与必读资料 |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 共享 | 结构、组成和导航关系 |
| [SPECIFICATION.md](SPECIFICATION.md) | 共享 | 实现必须满足的要求与约束 |
| [VERIFICATION.md](VERIFICATION.md) | 共享 | 核查结果及支持结论的证据 |
| [ROADMAP.md](ROADMAP.md) | 共享 | 计划与待决事项 |
| [CHANGELOG.md](CHANGELOG.md) | 共享 | 已记录的变更 |

- 首页在简介后放置阅读路径图和普通链接。箭头表示导航。智能体入口必须直接链接上下文文档，上下文与首页均应提供共享来源的入口。
- 核查人类首页、本仓库智能体入口和外部项目智能体入口时, 逐条走通[工作命令](README.md#工作命令)的规则读取、实际操作和结果核查. 对外部项目, 检查目标项目的 `AGENTS.md` 是否引用[外部项目使用](README__agents.md#外部项目使用), 并确认执行环境可以读取引用版本.
- 独立上下文采用精确拼写的 `README__agents.md`，参见[文件命名例外](protocols/file-naming.md#exceptions)。
- 每项定义、规则或证据由其负责的文档维护。其他文档用简短摘要和相对链接引用。修改时核对相关摘要、链接和证据，避免多处文本产生不同结论。
- 核查文件名、角色边界、智能体入口、链接及锚点、图的语法与导航方向，以及结论能否追溯到证据。记录检查方式、结果和覆盖限制。[文档架构协议](protocols/documentation-architecture.md)
