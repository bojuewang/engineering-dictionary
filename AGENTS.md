**Email:** bojue.math@gmail.com\
**Version:** 1.1.6\
**Last updated:** 2026-12-03 12:13:05

# 内部 AI 智能体指令

## 工作命令

先阅读适用的作用域指令. 每项工作命令均按 [README 中的工作流程](README.md#工作命令)执行. 确认目标检出目录, 已有修改, 交付物和验收条件. 查阅适用规则后, 在该目录内完成获授权的工作并运行适用的检查. 报告改动路径, 实际检查结果以及尚未验证的验收条件.

## 跨仓库接入协议

- 本地和远程会话均从工作所在仓库的 `AGENTS.md` 开始. 本文件规定本仓库内的工作流程.
- [INTEGRATION.md](INTEGRATION.md) 规定外部项目如何使用工程词典. 此链接供接入任务按需查阅. 内部任务从本文件和适用的作用域指令开始.
- 使用, 导入, 引用或接入其他仓库的资源前, 必须找到并阅读该仓库的 `INTEGRATION.md`. 若文件缺失或无法读取, 在继续接入前报告该限制.

## Cross-Repository Integration Protocol (Encapsulation)

- `AGENTS.md` defines the internal operational protocol of the current repository.
- `INTEGRATION.md` defines the external integration contract of a repository.
- When working within the current repository, do not load its `INTEGRATION.md` unless integration-related work requires it.
- Before consuming, importing, referencing, or integrating resources from another repository, agents MUST locate and read that repository's `INTEGRATION.md`.
- If the integration contract is missing or inaccessible, report this limitation before proceeding with integration.

## 维护规则

1. 进行结构调整前, 阅读 [README.md](README.md), [architecture.md](docs/architecture.md) 和 [specification.md](docs/specification.md). 操作指令以本文件及适用的作用域指令为准.
2. 优先使用已有术语. 区分标准定义, 通用惯例和仓库自定规则. 禁止编造引用或将本仓库规则称为国际标准.
3. 以英文标识符为准, 为词典术语提供简洁的中文对应词. 统一拼写, 通过链接关联相关概念, 避免重复定义.
4. 新增词条和协议时使用相应模板, 填写实质内容, 避免只留空白占位项.
5. 遵循命名和版本管理协议. 外部生态有明确约定时, 按其要求执行.
6. 保留用户已有的工作. 未经授权, 禁止批量重命名或删除文件, 覆盖无关修改, 提交, 发布或推送.
7. 修改后, 核对内部相对链接, 术语一致性, 命名和 UTF-8 编码. 报告修改的路径, 实际执行的检查和待决事项. 禁止声称执行过实际未运行的检查.
8. 遵循[文档元数据与分页协议](#文档元数据与分页协议)及[文档布局](docs/specification.md#document-layout). 更新文档时按[文档修订版本规则](protocols/versioning.md#document-revision-version)递增版本.
9. 创建或编辑 Markdown 时, 新增和改写的中文正文遵循[中文写作与术语格式](docs/specification.md#中文写作与术语格式). Markdown 各级标题使用普通文本, 不用反引号包裹. 从其他工作目录处理本仓库时, 也遵循这些规则.

## 文档元数据与分页协议

每次创建或更新文档时, 用实际修改的当地日期和时间填写 `Last updated`, 格式为 `YYYY-MM-DD HH:mm:ss`, 使用 24 小时制, 精确到秒.

1. 分页文档仅在第一页左上角显示三行元数据, 依次为 `Email: <email_address>`, `Version: <version>`, `Last updated: <YYYY-MM-DD HH:mm:ss>`. 使用权威邮箱, 文档修订版本与实际修改的当地日期和时间. 缺失值须向维护者核实, 禁止编造. 元数据区禁止添加字段, 装饰或冗余说明.
2. 每一页右上角均自动显示 `x/xx`, 其中 `x` 为当前页码, `xx` 为总页数. 禁止硬编码页码或总页数, 禁止在页脚重复分页.
3. 统一字体, 对齐, 间距和页边距. 元数据采用紧凑的字体和行距, 视觉层级低于标题和正文. 省去多余的页眉, 页脚, 边框和装饰.
4. 在权威源中集中维护每份文档的元数据, 由可复用的模板, 样式或宏读取并排版. LaTeX, PDF, Word 及其他分页输出均适用. 改动须落实到权威源和生成器, 再重新生成受影响的产物. 保留正文及数学结果.
5. 新增或修改分页生成流程时, 验收至少覆盖单页和多页输出. 核对元数据与权威源一致, 检查每页页码与实际总页数, 并逐页检查元数据位置, 页脚及版式. 将已验证的改动记录在 [VERSION.md](VERSION.md), 将未解决的问题记录在 [TODO.md](TODO.md).

## 工程代码质量

以下规则永久适用于本仓库已有和新增的源代码, 包括脚本, 自动化, 计算实验, 测试和配置相关代码. 实现, 重构, 审查和验收均须执行. 未经用户明确授权, 禁止削弱, 移除, 改释或绕过这些规则.

- 禁止硬编码应由配置, 调用者, 运行环境或计算结果提供的值. 这包括绝对文件系统路径, 机器和用户设置, 密钥与凭据, 环境依赖值, 业务和实验参数, 阈值, 模型标识符, 计算资源设置, 以及重复且无明确含义的字面值. 按需使用配置文件, 环境变量, 参数, 依赖注入或推导值. 集中维护共享配置, 避免无必要的抽象. 有语义依据的数学常量, 算法不变量, 语言要求的字面值和明确的测试夹具允许保留. 真正的不变量在有助于理解或复用时使用命名常量. 密钥与凭据不得入库.
- 禁止说明性, 描述性, 装饰性或冗余的源代码注释. 用明确的命名, 类型, 签名, 数学记号, 小函数和清晰的接口表达意图. 禁止用文档字符串代替清晰实现. 将有价值的推导, 设计依据, 算法说明和实现说明记入 `docs/`.
- 法律要求保留的声明, shebang, 编译器指令和工具必需的标注可以保留. 使用例外时在 `docs/` 记录位置和必要性. PowerShell 的 shebang 和 `#requires` 由检查脚本识别. 其他必要例外按适用文件和指令精确配置.
- 保持外部仓库, 第三方依赖和受保护资源只读. 修改生成文件时更新权威生成器. 核查采用语言感知的自动检查和人工审查. 新增源代码语言时同步扩展适用的验证. 本地入口和覆盖范围见[工程重构报告](docs/validation/repository-refactoring.md).

## 维护流程

```mermaid
flowchart TB
    read["读取目标仓库入口及适用的作用域指令"] --> scope["确认目标, 任务, 交付物和验收条件"]
    scope --> checkout["确认检出目录和已有修改"]
    checkout --> rules["查阅任务适用规则"]
    rules --> edit["执行获授权的修改并保留已有工作"]
    edit --> check["运行适用检查并核对验收条件"]
    check --> report["报告改动路径, 检查结果和未验证事项"]
```
