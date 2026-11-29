**Email:** bojue.math@gmail.com\
**Version:** 1.0.1\
**Last Updated:** YYYY-MM-DD HH:mm:ss

# `Protocol name`

`Status` `Proposed`

将标题替换为英文协议名称。状态使用 `Proposed`、`Adopted` 或 `Deprecated` 中与实际情况对应的一个值。

按[文档排版规范](../SPECIFICATION.md#document-layout)将页首的 `YYYY-MM-DD HH:mm:ss` 替换为新文档实际最后修改的当地日期和时间。

```mermaid
flowchart LR
    status["Status"] --> scope["Scope"]
    scope --> rules["Rules"]
    rules --> exceptions["Exceptions"]
    exceptions --> examples["Examples"]
    examples --> verification["Verification"]
```

## `Scope`

说明协议适用的资源、角色或操作。

## `Rules`

依据[规范](../SPECIFICATION.md)说明要求、建议和可选项。注明规则来自本仓库约定、通行做法或可核实的外部标准。

## `Exceptions`

列出例外及其适用条件，或明确说明是否存在例外。

## `Examples`

给出符合规则的实例。在有助于理解时，同时给出违反规则的实例并说明原因。

## `Verification`

说明如何检查规则是否满足，以及各检查方法的适用范围。

说明执行者如何在目标项目中验证产物, 并指出可随交付附上的检查结果. [工作命令](../README.md#工作命令)
