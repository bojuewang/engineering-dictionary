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
