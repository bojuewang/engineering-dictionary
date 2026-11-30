**Email:** bojue.math@gmail.com\
**Version:** 1.0.8\
**Last Updated:** 2026-11-30 14:38:58

# Engineering Dictionary

工程词典为工程协作与研究提供双语术语, 命名与版本协议, 以及记录验收证据时可复用的模板. 从下方「开始工作」查看使用示例, 或按任务从「速查」进入对应词条和协议.

```mermaid
flowchart LR
    human["Human"] --> overview["README.md"]
    internal["Internal AI Agent"] --> instructions["AGENTS.md<br/>(Engineering Dictionary)"]
    external["External AI Agent"] --> target["AGENTS.md<br/>(Target Project)"]
    target --> guide["README__agents.md<br/>「外部项目使用」"]

    subgraph shared["Shared Source of Truth"]
        direction TB
        architecture["ARCHITECTURE.md"]
        specification["SPECIFICATION.md"]
        verification["VERIFICATION.md"]
        roadmap["ROADMAP.md"]
        changelog["CHANGELOG.md"]
        knowledge["Project Knowledge & Artifacts"]
    end

    overview --> shared
    instructions --> shared
    guide --> shared
```

箭头表示阅读与导航. 内部和外部按工作所在的仓库区分. 远程智能体在工程词典的检出副本中工作时, 同样读取本仓库的 `AGENTS.md`.

1. **人类**从本页了解工程词典是什么, 再按「开始工作」和「速查」学习如何使用. [`README.md`](README.md)
2. **内部 AI 智能体**在工程词典仓库内工作时, 先读本仓库根目录的 `AGENTS.md`, 查阅适用的作用域指令, 并按本页的「工作命令」执行和核查. [`AGENTS.md`](AGENTS.md) · [工作命令](#工作命令)
3. **外部 AI 智能体**在其他项目中使用工程词典时, 先读目标项目的 `AGENTS.md`, 再根据其中的引用查阅工程词典 `README__agents.md` 的「外部项目使用」一节, 了解接入方式, 并按任务查阅所采用版本的规范和协议. 首次接入时, 可以随任务附上该节的路径或链接. [外部项目使用](README__agents.md#外部项目使用) · [按任务查阅协议](README__agents.md#按任务查阅协议)

共享资料包括架构, 规范, 验证证据, 路线图, 变更日志和下方的术语与协议. [架构](ARCHITECTURE.md) · [规范](SPECIFICATION.md) · [验证证据](VERIFICATION.md) · [路线图](ROADMAP.md) · [变更日志](CHANGELOG.md)

## 开始工作

1. **对齐需求. ** 先写清楚要交付什么, 以及什么条件算通过. [Requirement](dictionary/engineering-terms.md#requirement) · [Acceptance criterion](dictionary/engineering-terms.md#acceptance-criterion)
2. **给产物命名. ** 如 `experiments/001/results.csv`, 目录说明实验编号, 文件说明内容. [命名示例教学](protocols/naming-conventions.md#naming-by-example) · [文件命名](protocols/file-naming.md) · [目录命名](protocols/directory-naming.md)
3. **验收并留证. ** 例如, 要求每个交易日恰好一条记录, 就核对日期集合并检查重复值, 保存检查结果. [Verification](dictionary/engineering-terms.md#verification) · [Evidence](dictionary/engineering-terms.md#evidence)

## 工作命令

1. 指定目标仓库, 任务, 交付物和验收条件. 人类从本页选用协议. 智能体先读目标仓库根目录的 `AGENTS.md` 及适用的作用域指令, 再按链接查阅规则.
2. 确认工作目录与已有修改. 在 Git 仓库可运行 `git rev-parse --show-toplevel` 和 `git status --short`. 查阅适用规则后, 在目标仓库执行获授权的修改并保留已有工作.
3. 实际运行适用的检查. 在 Git 仓库可运行 `git diff --check`, 并另外核对新增文件和任务的验收条件. 交付时记录改动路径, 检查结果和未验证事项.

| 执行者 | 可交办的工作命令 |
| --- | --- |
| 人类 | 在工程词典补充一个指定词条, 按模板更新术语表和分类索引, 检查定义唯一且索引可跳转. |
| 内部智能体 | 在工程词典补充一个指定词条. 先读 `AGENTS.md` 及适用的作用域指令, 按模板更新术语表和分类索引, 检查定义唯一且索引可跳转, 并报告结果. |
| 外部项目智能体 | 根据工程字典更新. 先读目标项目的 `AGENTS.md` 及适用的作用域指令, 再按外部指南更新目标项目文档. 核对页首, 链接和协议引用, 并报告目标仓库和采用的规则来源. 首次接入时随命令附上可读取的入口. [根据工程字典更新](README__agents.md#根据工程字典更新) |

[词条模板](templates/term.md) · [外部项目使用](README__agents.md#外部项目使用) · [核查记录](VERIFICATION.md)

## 速查

- **查或补术语**　[全部术语图](dictionary/taxonomy.md) · [完整词典](dictionary/engineering-terms.md) · [跨类别关系](dictionary/semantic-relationships.md) · [词条模板](templates/term.md)
- **统一团队约定**　[资源命名](protocols/naming-conventions.md) · [版本管理](protocols/versioning.md) · [协议模板](templates/protocol.md) · [文档架构协议](protocols/documentation-architecture.md)
