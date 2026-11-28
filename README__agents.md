**Email:** bojue.math@gmail.com\
**Version:** 1.0.5\
**Last Updated:** 2026-11-28 18:40:13

# Engineering Dictionary for AI agents

本仓库为工程协作与研究提供双语术语、资源命名与版本协议，以及记录验收证据时可复用的结构。本文提供项目上下文和查找路径。操作要求见 [AGENTS.md](AGENTS.md)。

## 外部项目使用

### 根据工程字典更新

在目标项目中打开 Codex，并让该项目的 `AGENTS.md` 链接到本节。首次接入时，可以在消息中附上本页路径或链接。之后可直接发出「根据工程字典更新」。

收到这句话时，直接检查并按需更新当前项目根目录的 `README.md` 和 `AGENTS.md`。

- `README.md` 提供项目简介和导航，`AGENTS.md` 记录操作规则。缺失时补齐，以项目已有内容为依据。
- 已有 `README__agents.md` 时，按需更新其中的智能体上下文和导航。缺失时，只有确实需要独立说明项目背景、目录关系或阅读顺序时才创建。项目使用独立上下文文档时，从 `AGENTS.md` 链接到该文档。
- 更新已有文件时，保留项目正文和仍适用的规则，补齐页首与导航。项目已采用的工程词典规则以对应协议为准，将冲突的旧规则改为协议引用。按文档修订规则更新实际改动文件的版本和时间。
- 核对文件名大小写、UTF-8、相对链接及锚点，并报告改动。其他项目文件按用户指定的范围处理。

### 可选的 PowerShell 脚本

需要手动运行脚本时，在其他项目的根目录运行初始化脚本，如需新建 `README.md`，用 `-Summary` 传入一句项目简介。`-Target` 默认为当前目录，也可以指定一个已存在的项目根目录。[初始化脚本](scripts/init-project-docs.ps1)

```powershell
& "$env:USERPROFILE\engineering-dictionary\scripts\init-project-docs.ps1" -Summary '记录各主题的数学读书笔记。'
```

脚本按仓库约定的大小写生成 `README.md`、`AGENTS.md` 和 `README__agents.md`，填写初始版本和当地时间，并加入相对导航链接。对于已有项目，在项目根目录运行同一个脚本。现有 `README.md` 时可省略 `-Summary`。脚本保留原有正文，补齐页首、导航和协议引用，并按照修订规则更新实际改动的文档。若原有规则与工程词典冲突，例如仍按日期更新修订版本，请审查并移除过时条款。

### 按任务查阅协议

在调用项目的 `AGENTS.md` 中声明采用哪些工程词典规则。以调用项目为工作目录，按任务直接读取下表中的文件或章节。调用项目的 `AGENTS.md` 负责记录本项目的目录结构、工具约定和适用例外。

| 任务 | 查阅入口 |
| --- | --- |
| 新建或重命名文件 | [文件命名协议](protocols/file-naming.md) |
| 新建或重命名目录 | [目录命名协议](protocols/directory-naming.md) |
| 新增文档或调整页首 | [文档布局](SPECIFICATION.md#document-layout) |
| 更新文档修订版本 | [文档修订版本](protocols/versioning.md#document-revision-version) |

同一台电脑上可优先读工程词典的本地副本，例如 PowerShell 下的 `$env:USERPROFILE\engineering-dictionary`。本地副本不可用时，可读取 GitHub 上对应的文件。需要团队或 CI 使用同一版规则时，将引用链接固定到同一个提交。[GitHub 上的工程词典](https://github.com/bojuewang/engineering-dictionary)

例如，`booklets` 可在自己的 `AGENTS.md` 中写入「修改文档页首或更新修订版本时，读取工程词典的文档布局和文档修订版本章节。」规则细节随所引用的工程词典版本维护。

## 建议阅读顺序

1. 从 [README.md](README.md) 了解项目用途，再看[架构](ARCHITECTURE.md)和[规范](SPECIFICATION.md)。
2. 从[分类索引](dictionary/taxonomy.md)找到权威词条。以[术语表](dictionary/engineering-terms.md)中的英文标题和中文定义为准，通过[语义关系](dictionary/semantic-relationships.md)理解关联概念。
3. 按任务查[文件](protocols/file-naming.md)、[目录](protocols/directory-naming.md)、[资源命名](protocols/naming-conventions.md)、[版本](protocols/versioning.md)或[文档架构](protocols/documentation-architecture.md)协议。新增内容可从[词条模板](templates/term.md)和[协议模板](templates/protocol.md)起步。
4. 从[核查记录](VERIFICATION.md)区分已验证的证据和核查范围。用[路线图](ROADMAP.md)了解计划，用[变更日志](CHANGELOG.md)定位已记录的变动。

## 常用术语

把[需求](dictionary/engineering-terms.md#requirement)落实为可观察的[验收条件](dictionary/engineering-terms.md#acceptance-criterion)。核查时把[验证](dictionary/engineering-terms.md#verification)结果与[证据](dictionary/engineering-terms.md#evidence)关联起来。阅读文档时区分[受众](dictionary/engineering-terms.md#audience)、[上下文](dictionary/engineering-terms.md#context)和[指令](dictionary/engineering-terms.md#instruction)。

## 仓库总览

```mermaid
flowchart LR
    root["README__agents.md"] --> terms["dictionary/"]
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
    governance --> architecture["ARCHITECTURE.md"]
    governance --> specification["SPECIFICATION.md"]
    governance --> agents["AGENTS.md"]
    governance --> roadmap["ROADMAP.md"]
    governance --> changelog["CHANGELOG.md"]
    governance --> verification["VERIFICATION.md"]
    git --> attrs[".gitattributes"]
    git --> ignore[".gitignore"]
```

箭头表示导航入口，连到同一层的分支可按任务选择。图例见[有向图约定](SPECIFICATION.md#directed-diagrams)。

## 当前状态与限制

初始公开基线、待发布改动及协议状态分别见[变更日志](CHANGELOG.md)和各协议的状态字段。真实任务试用、采用决定、许可证、兼容性承诺与维护职责仍见[路线图](ROADMAP.md)。已有证据及其覆盖边界见[核查记录](VERIFICATION.md)。
