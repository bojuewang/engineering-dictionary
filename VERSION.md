**Email:** bojue.math@gmail.com\
**Version:** 1.0.9\
**Last updated:** 2026-12-03 12:13:40

# Changelog

## v0.1.0

- Initialize bilingual core terminology and repository governance.
- Introduce proposed file naming, directory naming, and versioning protocols.
- Add templates for future entries and protocols.

- 整合跨领域核心词条, 分类及显式语义关系.
- 补充资源命名约定, 统一模板并记录基线核查结果.

## Unreleased

- 按 `AGENTS.md` 复核全仓文档与源码. 修正智能体入口的页首日期和文档中的加粗标记, 将初始化默认值移入配置, 并补齐 PowerShell 内嵌表达式中的源码检查. [工程重构报告](docs/validation/repository-refactoring.md)

- 在 `AGENTS.md` 建立首页元数据与自动分页规则. 统一工作树中 19 份 Markdown 的页首字段和日期格式, 同步文档规范, 修订规则与协议模板. 初始化脚本通过新建, 自定义邮箱, 旧页首迁移, 版本进位, 正文保留及重复运行检查. 当前分页产物的验收条件见 [TODO.md](TODO.md#等待条件).

- 在 `AGENTS.md` 建立工程代码质量规则, 为 PowerShell 初始化脚本提供可配置的文档地址和联系邮箱, 去除默认检出路径假设, 并新增解析器检查. 本地通过新建, 旧链接迁移, 自定义配置和重复运行回归. [工程重构报告](docs/validation/repository-refactoring.md)

- 将工程词典的对外接入协议统一为 `INTEGRATION.md`, 同步更新导航, 命名规则和项目初始化脚本.

- 统一全仓 Markdown 标题, 中文正文标点和术语格式, 修复外部项目指南与初始化脚本的公式章节引用.

- 将人类, 本仓库智能体和外部项目智能体的入口接入同一工作流程, 明确目标仓库, 规则来源, 执行步骤和验收证据.

- 文档页首的 `Last Updated` 改为记录当地日期和时间, 精确到秒. 后续已统一为仅记录日期. 文档修订版本每次更新加一, 低两位按十进制进位.

- 引入面向受众的文档架构, 智能体上下文入口及配套命名约定, 补充相关术语和核查记录.
- 从首页到各文档统一有向图, 并补齐全部术语的分类图.

```mermaid
flowchart LR
    base["v0.1.0 公开基线"] --> next["Unreleased<br/>有向图与文档架构"]
```

## 2026-12-03 文档结构迁移

- 根目录收敛为五份 Markdown. 架构, 规范和核查报告迁入 `docs/`. 原路线图的待办归入 [TODO.md](TODO.md), 历史记录保留在本页.
- 原路线图记录首个公开版本 `v0.1.0` 已发布, 术语, 索引和命名约定可用. [基线核查](docs/validation/verification.md)
- 对外入口沿用 `INTEGRATION.md`. 迁移前的路线图与外部指南可通过 `git show d7c02c2:ROADMAP.md` 和 `git show d7c02c2:README__agents.md` 查阅.
- 本地核对根目录文件集合, Markdown 的 UTF-8 编码与 LF 换行, 相对链接的大小写与标题锚点, 以及 `git diff --check`. 初始化脚本通过新建与旧链接迁移试验, 并在再次运行时保留文件内容.
- 跟随默认分支的外部引用需改用新的规范路径. 固定在旧提交的引用仍可按该提交的路径查阅. 远程访问和图表的视觉显示待核查.
