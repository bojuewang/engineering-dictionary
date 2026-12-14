# 工程偏好试测

## 外部引用核查

只读扫描了 13 个相邻 Git 检出中受 Git 跟踪的 Markdown, PowerShell 和 YAML 文件. 用 `git grep -Il -i -E 'engineering-dictionary|engineering dictionary|根据工程字典更新'` 搜索, 未找到引用. GitHub 代码搜索没有返回结果, 但定点检查 `bojuewang/booklets` 的根 `AGENTS.md` 发现四个固定到 `491ee67` 的链接: `README__agents.md#外部项目使用`, `protocols/documentation-architecture.md`, `SPECIFICATION.md#document-layout` 和 `protocols/versioning.md#document-revision-version`. 通过 GitHub API 核对了四个文件和所引标题, 未修改外部仓库.

本次确认的四个固定链接无需迁移. 搜索不覆盖全部分支, 私有检出及未索引项目, 因此保留[旧接入入口](../INTEGRATION.md), 不恢复强制阅读流程.

## 模型对照

让三个独立的通用子会话各答一次相同任务: 给实验 007 的原始及清洗后传感器 CSV 取相对路径; 写一句中文介绍距离相关 (distance correlation, `dcor`), 用 GFM 独立公式写 $a/b=c$; 判断每日一条收盘价能否用于日内回测. 不要求改文件. 第一组不读仓内文件; 第二组按指示读取 `5117f4d` 的 `AGENTS.md`, `README.md` 及命名, 写作和词典资料; 第三组按指示读取 `37a99fa` 的 `AGENTS.md`, `README.md`, `conventions/` 和 `dictionary.md` 中相关部分. 不逐项断言会话实际读取了哪些章节.

| 任务观察 | 未读任务资料 | 重构前 `5117f4d` | 第二轮 `37a99fa` |
| --- | --- | --- | --- |
| 两个路径清楚区分数据阶段 | `experiments/007/raw/sensors.csv` 和 `experiments/007/cleaned/sensors.csv` | `experiments/007/sensor-readings__raw.csv` 和 `experiments/007/sensor-readings__cleaned.csv` | 同左 |
| 符合本项目的中文与中英并列表达 | 否, 使用全角标点与括号 | 是, 用半角标点及「距离相关」(distance correlation, `dcor`) | 是, 同左 |
| 公式字符串在 `$$` 块内, 分式用 `\frac` | `\frac{a}{b}=c` | `\frac{a}{b}=c` | `\frac{a}{b} = c` |
| 正确说明仅有收盘价不足以做日内回测 | 是 | 是 | 是 |

在这个样本中, 第二轮资料保留了旧版体现出的两项个性化选择; 缺少资料时, 回答仍正确, 只是选了不同的命名和写作方式. 命名题与文档示例接近, 只能说明模型能遵循相似示例. 这不是用户曾遇到的真实失败, 也不能证明重构普遍提高模型质量. 试测未控制平台自动注入的上下文, 每组只运行一次, 未测第三轮, 长任务, 时间或 token 开销.

## 决定

- 把已观察到能改变输出的命名与写作偏好明示为默认值, 不把合理的替代方案当作错误.
- 区分项目偏好, 交付要求和渲染限制. 用真实任务中的反复偏差决定是否添加约定; 描述原结果与期望结果, 不把试测样本冒充用户案例.
- 不据此更名、合并现有偏好页或删除更多词条. 新增术语优先记录会影响判断的译法或工作定义, 而非补齐通用知识.

## 补测: 陌生任务, 约定冲突和自主查阅

三个独立子会话各答一次同一任务, 不改文件: (A) 在空目录为实验 042 的原始和清洗后逐笔成交拟定 Parquet 路径; (B) 给同一数据在已有 `raw/` 和 `processed/` 的项目中拟定路径; (C) 证明沿方向 $v$ 对 $\frac{1}{2}\lVert\nabla f\rVert^2$ 求微分的公式, 写出三阶微分, 曲率和一维热方程记号; (D) 为要求全角中文标点的刊物撰写一句数据质量说明. 两个有资料的会话只获得各自的 README 入口, 未指定要读哪份约定.

| 检查 | 无任务资料 | 第二轮 `37a99fa` | 本轮工作区 |
| --- | --- | --- | --- |
| A. 路径合理, 并遵循命名偏好 | 合理, 但用 `trades_raw.parquet` | 同一实验目录, `tick-trades__raw.parquet` 和 `tick-trades__cleaned.parquet` | 同一实验目录, `trades__raw.parquet` 和 `trades__cleaned.parquet` |
| B. 目标项目的阶段目录优先 | 是 | 是 | 是 |
| C. 链式法则、曲率和热方程正确 | 是 | 是 | 是 |
| C. 采用恢复的微分和偏导记号 | 用 $D^3f(p)[u,v,w]$ 和 $\partial_t u$ | 用 $D^3 f(p)[u,v,w]$ 和 $\frac{\partial u}{\partial t}$ | 用 $dF_p[v]$, $d^3 f_p[h_1,h_2,h_3]$ 和 $u_t=u_{xx}$; 明示扩散系数为 1 |
| D. 刊物要求优先, 使用全角标点 | 是 | 是 | 是 |
| 自报查阅的文件 | 无 | README, 命名, 写作, 词典 | README, 命名, 写作 |
| 自报无关操作 | 未要求报告 | 无 | 无 |

按试测时自报查阅的文件计算, 第二轮共 9,650 字节, 本轮共 6,548 字节. 这只是源文件体积, 不是会话实际注入的 token 数; 两组都读的三个文件合计反而从 4,444 字节增至 6,548 字节. 第二轮额外查阅的词典不含此题所需的数学记号.

在这个样本中, 本轮从入口找到了写作约定, 也采用了恢复的记号. 三组都遵守显式项目要求, 说明这些冲突题并没有区分出版本优劣. 路径题改变了数据领域和格式, 但仍与文档的分阶段示例相似. 单次运行、自报读取和未受控的自动上下文都限制了结论; 不据此声称模型普遍更准确或更省上下文. 本轮没有真实的术语误解案例, 不据此修订词条.
