**Email:** bojue.math@gmail.com\
**Version:** 1.0.2\
**Last Updated:** 2026-11-29 11:16:36

# Agent instructions

## Scope

These instructions apply throughout this repository unless a more specific instruction is explicitly established.

## Work commands

Start by reading [README__agents.md](README__agents.md) and the applicable scoped instructions. Follow the [README workflow](README.md#工作命令) for every work command. Confirm the target checkout, existing changes, deliverable, and acceptance criteria. Read the applicable rules, perform the authorized work in that checkout, and run the applicable checks. Report changed paths, observed results, and any acceptance conditions still unverified.

Use this entry point in local and remote sessions working on this repository. In another repository, start with that project's instructions and follow the [external project guide](README__agents.md#外部项目使用).

## Maintenance rules

1. Before structural changes, read [README.md](README.md), [ARCHITECTURE.md](ARCHITECTURE.md), and [SPECIFICATION.md](SPECIFICATION.md). Read [README__agents.md](README__agents.md) for project context and navigation before working in this repository. Operational instructions are established here and in applicable scoped agent instructions.
2. Use established terminology where available. Distinguish standard definitions, common conventions, and repository-defined rules. Do not invent citations or call local rules international standards.
3. Keep English identifiers canonical; provide concise Chinese equivalents for glossary terms. Use consistent spelling and link related concepts rather than duplicate definitions.
4. Use the templates for new entries and protocols; add substantial information rather than empty placeholders.
5. Follow the naming and versioning protocols. External ecosystem conventions take precedence where required.
6. Preserve existing user work. Do not rename/delete large sets of files, overwrite unrelated changes, commit, publish, or push without authorization.
7. For changes, check internal relative links, consistency of terms, naming, and UTF-8 text. Report modified paths, checks performed, and unresolved decisions. Do not claim checks that were not run.
8. Follow the [document layout](SPECIFICATION.md#document-layout). Put the fixed `Email` (`bojue.math@gmail.com`), the `MAJOR.MINOR.PATCH` `Version`, and the actual local modification date and time (`Last Updated`, `YYYY-MM-DD HH:mm:ss`) above the title in that order. Apply the [document revision rules](protocols/versioning.md#document-revision-version) on update. Replace date and time placeholders when copying templates.
9. When creating or editing Markdown, apply the [Chinese writing and terminology rules](SPECIFICATION.md#中文写作与术语格式) to new or changed Chinese prose and the [GitHub Markdown and math rules](SPECIFICATION.md#github-markdown-与数学公式) to new or changed Markdown and formulas. Follow the same rules when working on this repository from another working directory.

## 维护流程

```mermaid
flowchart LR
    read["查阅仓库规则"] --> edit["修改并保留用户工作"]
    edit --> check["核对链接、术语、命名与编码"]
    check --> report["报告改动与检查结果"]
```
