**Email:** bojue.math@gmail.com\
**Version:** 1.0.8\
**Last updated:** 2026-12-03

# Documentation architecture protocol

`Status` `Adopted`

## Scope

为人类和智能体共同参与的工程与研究仓库组织项目说明, 上下文, 操作指令和共享资料. 适用条件与职责见[规范](../docs/specification.md#audience-oriented-documentation-architecture).

## Rules

1. 从人类首页的实际使用场景出发, 保留项目介绍, 常用入口与共享资料链接.
2. 从 [README.md](../README.md) 显式链接 [INTEGRATION.md](../INTEGRATION.md), 供外部项目发现接入协议. 仓库内的操作义务写入 [AGENTS.md](../AGENTS.md) 和适用的作用域指令.
3. 按[唯一事实来源](../dictionary/engineering-terms.md#single-source-of-truth)维护共享资料. 改动要求时更新规范, 改动结果时更新对应核查记录, 并检查引用这些内容的摘要.
4. 使用准确的相对路径. 首页图标明必读步骤, 按需查阅和普通导航. 跨仓库路径注明各文件所属仓库, 必读步骤应无环. 首页图及旁边的链接应能从三个工作入口定位共享资料.

### 本仓库的组织与封装

- 本仓库根目录的 Markdown 文件遵循[文件命名协议](file-naming.md#exceptions). 支撑文档按职责置于子目录, 保留嵌套的智能体指令及其作用域.
- 内部工作先读取根目录的 `AGENTS.md` 及适用的作用域指令. 规划或继续工作时查阅 [TODO.md](../TODO.md), 需要历史或兼容性信息时查阅 [VERSION.md](../VERSION.md). 按任务更新待办, 在验证完成后追加版本记录. 修改历史记录须获用户明确授权.
- 修改 `AGENTS.md` 或 `INTEGRATION.md` 须获用户明确授权.
- 使用其他仓库的资源前, 先读取其 `INTEGRATION.md`. 接入方将资源提供方视为只读依赖, 仅通过声明的公共接口使用资源. 对外部仓库的必要修改须另获明确授权. 接入协议缺失或无法读取时, 在继续接入前报告限制.

## Exceptions

规模小且背景简明的仓库可用普通 README 提供上下文. 子系统可以保有自己的权威文档与作用域指令, 入口通过链接提供定位.

## Examples

本仓库的 [README.md](../README.md) 提供速查入口, [INTEGRATION.md](../INTEGRATION.md) 说明如何定位词条, 协议和核查记录. 例如, 命名约定的正式依据仍是[文件命名协议](file-naming.md), 三条阅读路径都可到达该协议.

## Verification

分别从首页, 本仓库的 `AGENTS.md` 和目标项目的 `AGENTS.md` 出发, 沿链接查找同一份规范和核查记录. 核查外部入口时, 在目标环境验证引用的修订版可读. 按[工作命令](../README.md#工作命令)执行代表性任务并记录产物和检查输出. 检查首页是否直接链接对外接入协议, 文件名和链接大小写是否准确, 图中的箭头是否符合阅读路径. 比对摘要与权威来源, 核对验证结论是否有对应证据, 并将范围, 方法与限制写入[核查记录](../docs/validation/verification.md).
