**Email:** bojue.math@gmail.com\
**Version:** 1.1.4\
**Last updated:** 2026-12-03

# Engineering Dictionary

工程词典为工程协作与研究提供双语术语, 命名与版本协议, 以及记录验收证据时可复用的模板. 从下方「开始工作」查看使用示例, 或按任务从「速查」进入对应词条和协议.

```mermaid
flowchart LR
    human["Human"] --> overview["README.md"]
    internal["Internal AI Agent"] --> instructions["AGENTS.md<br/>(Engineering Dictionary)"]
    external["External AI Agent"] --> target["AGENTS.md<br/>(Target Project)"]
    target -->|使用工程词典前必读| guide["INTEGRATION.md<br/>(Engineering Dictionary)"]
    instructions -->|接入任务按需查阅| guide
    overview -->|导航| instructions
    overview -->|导航| guide

    subgraph shared["Shared Source of Truth"]
        direction TB
        architecture["docs/architecture.md"]
        specification["docs/specification.md"]
        verification["docs/validation/verification.md"]
        roadmap["TODO.md"]
        changelog["VERSION.md"]
        knowledge["Project Knowledge & Artifacts"]
    end

    overview --> shared
    instructions --> shared
    guide --> shared
```

「必读」标记使用资源前必须完成的阅读, 「按需查阅」由任务决定, 「导航」用于定位文档. 内部和外部按工作所在的仓库区分. 远程智能体在工程词典的检出副本中工作时, 同样读取本仓库的 `AGENTS.md`.

1. **人类**从本页了解工程词典是什么, 再按「开始工作」和「速查」学习如何使用.
2. **内部 AI 智能体**在工程词典仓库内工作时, 先读本仓库根目录的 `AGENTS.md`, 查阅适用的作用域指令, 并按本页的「工作命令」执行和核查. 本仓库的 `INTEGRATION.md` 仅在接入任务需要时查阅. [`AGENTS.md`](AGENTS.md) · [工作命令](#工作命令)
3. **外部 AI 智能体**在其他项目中使用工程词典时, 先读目标项目的 `AGENTS.md`, 使用工程词典资源前阅读工程词典的 `INTEGRATION.md`, 并按任务查阅所采用版本的规范和协议. 首次接入时, 可以随任务附上该节的路径或链接. [INTEGRATION.md](INTEGRATION.md) · [按任务查阅协议](INTEGRATION.md#按任务查阅协议)

架构, 规范与历史核查记录位于 `docs/`. 术语, 协议, 模板与初始化脚本分别位于 `dictionary/`, `protocols/`, `templates/` 和 `scripts/`. 根目录提供项目入口, 待办与版本记录. [架构](docs/architecture.md) · [规范](docs/specification.md) · [验证证据](docs/validation/verification.md) · [待办](TODO.md) · [版本记录](VERSION.md)

[项目文档初始化脚本](scripts/init-project-docs.ps1)可在现有项目中建立文档入口. [使用说明](INTEGRATION.md#可选的-powershell-脚本)

## 开始工作

1. **对齐需求. ** 先写清楚要交付什么, 以及什么条件算通过. [Requirement](dictionary/engineering-terms.md#requirement) · [Acceptance criterion](dictionary/engineering-terms.md#acceptance-criterion)
2. **给产物命名. ** 如 `experiments/001/results.csv`, 目录说明实验编号, 文件说明内容. [命名示例教学](protocols/naming-conventions.md#naming-by-example) · [文件命名](protocols/file-naming.md) · [目录命名](protocols/directory-naming.md)
3. **验收并留证. ** 例如, 要求每个交易日恰好一条记录, 就核对日期集合并检查重复值, 保存检查结果. [Verification](dictionary/engineering-terms.md#verification) · [Evidence](dictionary/engineering-terms.md#evidence)

## 工作命令

本仓库的目录约束与跨仓库只读规则见[本仓库的组织与封装](protocols/documentation-architecture.md#本仓库的组织与封装).

1. 指定目标仓库, 任务, 交付物和验收条件. 人类从本页选用协议. 智能体先读目标仓库根目录的 `AGENTS.md` 及适用的作用域指令, 再按链接查阅规则.
2. 确认工作目录与已有修改. 在 Git 仓库可运行 `git rev-parse --show-toplevel` 和 `git status --short`. 查阅适用规则后, 在目标仓库执行获授权的修改并保留已有工作.
3. 实际运行适用的检查. 在 Git 仓库可运行 `git diff --check`, 并另外核对新增文件和任务的验收条件. 交付时记录改动路径, 检查结果和未验证事项.

| 执行者 | 可交办的工作命令 |
| --- | --- |
| 人类 | 在工程词典补充一个指定词条, 按模板更新术语表和分类索引, 检查定义唯一且索引可跳转. |
| 内部智能体 | 在工程词典补充一个指定词条. 先读 `AGENTS.md` 及适用的作用域指令, 按模板更新术语表和分类索引, 检查定义唯一且索引可跳转, 并报告结果. |
| 外部项目智能体 | 根据工程字典更新. 先读目标项目的 `AGENTS.md` 及适用的作用域指令, 再按外部指南更新目标项目文档. 核对页首, 链接和协议引用, 并报告目标仓库和采用的规则来源. 首次接入时随命令附上可读取的入口. [根据工程字典更新](INTEGRATION.md#根据工程字典更新) |

[词条模板](templates/term.md) · [外部项目使用](INTEGRATION.md#外部项目使用) · [核查记录](docs/validation/verification.md)

运行 `./scripts/check-code-quality.ps1` 检查 PowerShell 源码. 审查配置来源和可读性时同时查阅[工程代码质量规则](AGENTS.md#工程代码质量). 初始化脚本支持通过 `-DictionaryBaseUri` 指定字典文档地址和通过 `-Email` 指定目标项目的页首联系邮箱. 参数和迁移方式见[工程重构报告](docs/validation/repository-refactoring.md#初始化脚本配置与迁移).

## 速查

- **查或补术语**　[全部术语图](dictionary/taxonomy.md) · [完整词典](dictionary/engineering-terms.md) · [跨类别关系](dictionary/semantic-relationships.md) · [词条模板](templates/term.md)
- **统一团队约定**　[资源命名](protocols/naming-conventions.md) · [版本管理](protocols/versioning.md) · [协议模板](templates/protocol.md) · [文档架构协议](protocols/documentation-architecture.md)
