**Email:** bojue.math@gmail.com\
**Version:** 1.1.5\
**Last updated:** 2026-12-03

# Engineering Dictionary integration

## Purpose

工程词典为外部项目提供双语工程术语, 命名与版本协议, 文档规范和可复用模板.

## Public Interface

按任务采用[术语表](dictionary/engineering-terms.md), [工作协议](protocols/), [文档规范](docs/specification.md)或[模板](templates/). 协议的采用状态见各文件的 `Status` 字段.

## Entry Points

在外部项目工作时, 先读调用方仓库的 `AGENTS.md` 和适用的作用域指令, 使用工程词典资源前阅读本协议. 可通过调用方提供的引用或工程词典首页定位本协议. [工程词典首页](README.md) · [按任务查阅协议](#按任务查阅协议)

## Data Schema

术语以英文标题作为查阅标识, 并提供中文对应词和中文定义. 文档使用 UTF-8 Markdown, 数学记号遵循规范中的显示规则. [词条格式](docs/specification.md#dictionary-entries) · [公式显示规则](docs/specification.md#display)

## Dependencies

需要能读取所采用修订版的工程词典文档. 可访问本地检出副本或 GitHub. 可选的初始化脚本需要 PowerShell 和对目标目录的写入权限.

## Usage Protocol

在任务范围内选用所需资源. 更新目标项目文档时, 按[外部项目使用](#外部项目使用)执行.

## Constraints

同一任务采用同一修订版的规范和协议, 并遵循工作所在仓库的适用指令与授权范围. 接入协议缺失或无法读取时, 在继续接入前报告该限制.

## Validation

核对实际采用的修订版, 文件名大小写, 相对链接和章节锚点. 交付时记录规则来源, 执行的检查及其结果. [工作命令](README.md#工作命令)

## 外部项目使用

### 根据工程字典更新

从目标仓库启动智能体. 本地和远程会话都先读目标仓库根目录的 `AGENTS.md` 和适用的作用域指令. 在目标项目的 `AGENTS.md` 中引用本节. 首次接入时, 可随「根据工程字典更新」附上本节的可读取链接或检出路径. 若目标项目尚无 `AGENTS.md`, 先查阅已有项目规则, 再在获授权的范围内建立入口.

远程环境需要可读写的目标项目副本和可读取的工程词典规则. 优先使用目标项目指定的修订版, 并在同一任务中使用同一修订版的规范和协议. 交付时记录目标仓库和实际采用的规则来源. 规则链接无法读取时, 尝试已提供的其他来源. 如果仍无法获取必要规则, 报告受影响的操作.

收到这句话时, 按[工作命令](README.md#工作命令)确认目标, 执行和验收. 检查并按需更新目标项目根目录的 `README.md` 和 `AGENTS.md`, 在 `AGENTS.md` 中保留本节入口和适用协议引用, 供后续会话读取.

- `README.md` 提供项目简介和导航, `AGENTS.md` 记录操作规则. 缺失时补齐, 以项目已有内容为依据.
- 在目标项目的 `README.md` 中检查入口流程图. 缺失时按项目架构绘制, 已有时按实际阅读路径更新. [设计项目入口流程图](#设计项目入口流程图)
- 在目标项目的 `INTEGRATION.md` 记录其对外提供的资源, 接入条件和核查方式, 并在目标项目的 `README.md` 中链接该文件. 在目标项目的 `AGENTS.md` 中记录跨仓库读取规则.
- 更新已有文件时, 保留项目正文和仍适用的规则, 补齐页首与导航. 项目已采用的工程词典规则以对应协议为准, 将冲突的旧规则改为协议引用. 按文档修订规则更新实际改动文件的版本和日期.
- 本次更新按两节规范处理新增或修改的内容, 并在目标项目的 `AGENTS.md` 中加入引用, 供后续编辑查阅. [中文写作与术语格式](docs/specification.md#中文写作与术语格式) · [公式显示规则](docs/specification.md#display)
- 核对文件名大小写, UTF-8, 相对链接及锚点, 并报告改动. 其他项目文件按用户指定的范围处理.

### 设计项目入口流程图

工程词典首页的第一张图可作为阅读路径示例. 目标项目根据自己的读者, 智能体入口和共享资料设计节点与分支. [工程词典首页](README.md) · [有向图约定](docs/specification.md#directed-diagrams)

1. **查明实际入口和资料归属.** 从目标项目的 `README.md`, `AGENTS.md`, 适用的作用域指令和现有架构资料出发, 确认读者从哪里开始, 完成常见任务需要找到哪些规则, 产物或核查记录.
2. **画出符合项目结构的阅读路径.** 在目标项目的 `README.md` 简介后放置 Mermaid 流程图. 人类路径从项目首页进入, 智能体路径从目标项目的 `AGENTS.md` 进入. 标明必读步骤, 按需查阅和普通导航. 跨仓库时, 分别标明调用方 `AGENTS.md` 与资源提供方 `INTEGRATION.md` 所属的仓库. 让各类读者都能定位任务所需的共享资料. 节点使用实际存在的文件, 目录或章节, 箭头按标签表达阅读要求或导航方向. 在图旁提供可点击的普通链接.
3. **逐条走查并维护.** 选一个项目常见任务, 分别从人类和智能体入口走到所需资料. 核对图中节点, 箭头方向, 文件名大小写, 相对链接和章节锚点, 并在可用的 Markdown 预览中检查 Mermaid 显示. 项目入口, 目录结构或资料归属变化时, 同步检查图和图旁链接.

例如, 数学笔记项目的人类路径可以由首页通往主题索引和对应笔记, 智能体路径可以由 `AGENTS.md` 通往符号约定和同一组笔记. 有复现实验的项目则可以让人类从首页查找结果和核查记录, 让智能体从 `AGENTS.md` 进入适用的实验指令, 再定位运行入口和对应的核查记录. 具体节点以目标项目的实际文件为准.

### 可选的 PowerShell 脚本

从工程词典检出运行初始化脚本, 将脚本路径赋给 `$initializerPath`. 使用默认参数时, 脚本从同一目录读取配置文件. 在目标项目的根目录执行下列命令. 如需新建 `README.md`, 用 `-Summary` 传入一句项目简介. 也可用 `-Target` 指定已存在的目标项目目录. [初始化脚本](scripts/init-project-docs.ps1) · [默认配置](scripts/project-docs-defaults.psd1)

```powershell
& $initializerPath -Summary '记录各主题的数学读书笔记.'
```

脚本按仓库约定的大小写生成 `README.md`, `AGENTS.md` 和 `INTEGRATION.md`, 填写初始版本和当地日期, 并加入相对导航链接和外部项目入口. 对于已有项目, 在项目根目录运行同一个脚本. 现有 `README.md` 时可省略 `-Summary`. 脚本保留原有正文, 补齐页首, 导航和协议引用, 并按照修订规则更新实际改动的文档. 若原有规则与工程词典冲突, 例如仍按日期更新修订版本, 请审查并移除过时条款.

### 按任务查阅协议

在调用项目的 `AGENTS.md` 中声明采用哪些工程词典规则. 以调用项目为工作目录, 按任务直接读取下表中的文件或章节. 调用项目的 `AGENTS.md` 负责记录本项目的目录结构, 工具约定和适用例外.

| 任务 | 查阅入口 |
| --- | --- |
| 新建或重命名文件 | [文件命名协议](protocols/file-naming.md) |
| 新建或重命名目录 | [目录命名协议](protocols/directory-naming.md) |
| 新增文档或调整页首 | [文档布局](docs/specification.md#document-layout) |
| 更新文档修订版本 | [文档修订版本](protocols/versioning.md#document-revision-version) |
| 编写或修改中文正文 | [中文写作与术语格式](docs/specification.md#中文写作与术语格式) |
| 编写或修改数学公式 | [公式显示规则](docs/specification.md#display) |

同一台电脑上可优先读工程词典的本地副本, 例如 PowerShell 下的 `$env:USERPROFILE\engineering-dictionary`. 本地副本不可用时, 可读取 GitHub 上对应的文件. 需要团队或 CI 使用同一版规则时, 将引用链接固定到同一个提交. [GitHub 上的工程词典](https://github.com/bojuewang/engineering-dictionary)

例如, `booklets` 可在自己的 `AGENTS.md` 中写入「修改文档页首或更新修订版本时，读取工程词典的文档布局和文档修订版本章节。」规则细节随所引用的工程词典版本维护.

## 建议阅读顺序

1. 从 [README.md](README.md) 了解项目用途, 再看[架构](docs/architecture.md)和[规范](docs/specification.md).
2. 从[分类索引](dictionary/taxonomy.md)找到权威词条. 以[术语表](dictionary/engineering-terms.md)中的英文标题和中文定义为准, 通过[语义关系](dictionary/semantic-relationships.md)理解关联概念.
3. 按任务查[文件](protocols/file-naming.md), [目录](protocols/directory-naming.md), [资源命名](protocols/naming-conventions.md), [版本](protocols/versioning.md)或[文档架构](protocols/documentation-architecture.md)协议. 新增内容可从[词条模板](templates/term.md)和[协议模板](templates/protocol.md)起步.
4. 从[核查记录](docs/validation/verification.md)区分已验证的证据和核查范围. 用[路线图](TODO.md)了解计划, 用[变更日志](VERSION.md)定位已记录的变动.

## 常用术语

把[需求](dictionary/engineering-terms.md#requirement)落实为可观察的[验收条件](dictionary/engineering-terms.md#acceptance-criterion). 核查时把[验证](dictionary/engineering-terms.md#verification)结果与[证据](dictionary/engineering-terms.md#evidence)关联起来. 阅读文档时区分[受众](dictionary/engineering-terms.md#audience), [上下文](dictionary/engineering-terms.md#context)和[指令](dictionary/engineering-terms.md#instruction).

## 仓库总览

```mermaid
flowchart LR
    root["INTEGRATION.md"] --> terms["dictionary/"]
    root --> protocols["protocols/"]
    root --> templates["templates/"]
    root --> governance["维护与发布"]
    root --> git["Git 配置"]
    terms --> taxonomy["taxonomy.md"]
    taxonomy --> glossary["engineering-terms.md"]
    taxonomy --> relations["semantic-relationships.md"]
    protocols --> filenames["file-naming.md"]
    protocols --> directories["directory-naming.md"]
    protocols --> naming["naming-conventions.md"]
    protocols --> versions["versioning.md"]
    protocols --> docs["documentation-architecture.md"]
    templates --> term["term.md"]
    templates --> protocol["protocol.md"]
    governance --> architecture["docs/architecture.md"]
    governance --> specification["docs/specification.md"]
    governance --> roadmap["TODO.md"]
    governance --> changelog["VERSION.md"]
    governance --> verification["docs/validation/verification.md"]
    git --> attrs[".gitattributes"]
    git --> ignore[".gitignore"]
```

箭头表示导航入口, 连到同一层的分支可按任务选择. 图例见[有向图约定](docs/specification.md#directed-diagrams).
