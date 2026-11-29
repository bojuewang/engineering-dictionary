**Email:** bojue.math@gmail.com\
**Version:** 1.0.1\
**Last Updated:** 2026-11-29 11:16:36

# `Term template`

```mermaid
flowchart LR
    name["规范英文标题"] --> chinese["Chinese equivalent"]
    chinese --> definition["简明定义"]
    definition -->|需要时| related["Related terms"]
    definition --> index["分类索引登记"]
```

将以下结构复制到术语表，并替换示例字段值和定义。[`Engineering terms`](../dictionary/engineering-terms.md) · [`Specification`](../SPECIFICATION.md#dictionary-entries)

```markdown
## `[Canonical English term]`

`Chinese equivalent` [中文对应词]

[用中文给出简洁、充分的定义。]
```

相关概念使用指向其标题的相对链接，可集中在定义后的 `Related terms` 段落。仅在有助于理解时补充区别或示例。引用外部标准时给出可核实的来源。新增词条后，在最相关的类别登记一次。[`Engineering taxonomy`](../dictionary/taxonomy.md)

执行新增词条命令时, 核对定义唯一、分类索引可跳转, 并在交付中记录结果. [工作命令](../README.md#工作命令)
