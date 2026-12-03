**Email:** bojue.math@gmail.com\
**Version:** 1.0.8\
**Last updated:** 2026-12-03 12:32:41

# Architecture

```mermaid
flowchart LR
    taxonomy["分类索引"] -->|索引| glossary["权威词条"]
    relationships["概念关系"] -->|引用| glossary
    protocols["工作协议"] -->|引用| glossary
    templates["模板"] -->|遵循| spec["文档规范"]
```

- [`dictionary/`](../dictionary/) 保存权威定义, 分类索引和关系. 一个概念只定义一次, 其他文档链接到词条.
- [`protocols/`](../protocols/) 保存工作规则. [`templates/`](../templates/) 保存对应的可复制格式.
- 根目录提供项目入口. `docs/` 保存架构, 规范和核查证据, `scripts/` 保存项目文档初始化脚本. 实际用例或工具有明确需求时再独立存放.

移动词条时更新引用. 词条与协议格式见 [Specification](specification.md).

## Audience-oriented documentation architecture

[README.md](../README.md) is the human entry point. [AGENTS.md](../AGENTS.md) is the operational entry point for agents working in this repository. An agent in an external project starts at the target project's instruction file and reads the [Engineering Dictionary integration contract](../INTEGRATION.md) before using its resources. Internal agents consult the local integration contract only when the task requires it. The README links to both entry files, and the integration contract links back to the README for navigation. All three paths lead to shared sources and the same [work command workflow](../README.md#工作命令).

Each fact, rule, plan, or verification claim has one authoritative home. Audience-specific documents summarize what readers need to get started and link to the owner for details. Update the owner first when information changes, then check the affected links and summaries. See the [responsibility and ownership rules](specification.md#audience-oriented-documentation-architecture).
