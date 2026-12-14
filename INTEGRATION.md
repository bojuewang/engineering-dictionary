# 外部项目使用

直接引用需要的[词条](dictionary.md)或约定. 目标项目的规则优先, 不必复制本仓库的指令, 创建入口文件或运行脚本.

例如, 只采用文件命名时, 可以在项目说明中写:

> 实验数据按 Engineering Dictionary 的 `conventions/naming.md` 命名. 第三方数据保留原名.

把路径换成团队能访问的链接. 需要复现时, 将链接固定到同一 Git 提交, 并确认目标环境能打开对应章节.

## 从旧版迁移

旧路径没有自动重定向. 将引用中的路径替换如下:

| 原引用 | 新位置 |
| --- | --- |
| `dictionary/engineering-terms.md` | [词典](dictionary.md), 保留原英文词条锚点 |
| `dictionary/taxonomy.md`, `dictionary/semantic-relationships.md` | [词典](dictionary.md)中的分组和词条间链接 |
| `protocols/naming-conventions.md`, `protocols/file-naming.md`, `protocols/directory-naming.md` | [命名](conventions/naming.md) |
| `protocols/versioning.md` | [版本](conventions/versioning.md) |
| `docs/specification.md` 中的中文, 公式和分页规则 | [写作](conventions/writing.md) |
| `INTEGRATION.md#根据工程字典更新` 等旧操作入口 | [外部项目使用](#外部项目使用) |

新版不再规定项目文档结构, 逐文件版本号或页首. 已接入的项目可以保留自己的格式. 若旧脚本曾写入 `AGENTS.md`, 请检查其中的旧链接和强制指令. 仍依赖旧模板, 脚本或完整协议时, 可固定到[重构前的提交 5117f4d](https://github.com/bojuewang/engineering-dictionary/tree/5117f4d69852452f2c9aa49e8415fcc1d25a12c5).
