# Engineering Dictionary

这里记录通用知识不足以推断的工程与研究偏好: 怎么命名产物, 怎么标记版本, 怎么写中文和公式. [词典](dictionary.md)补充会改变工程判断的术语区别.

## 工程偏好

- [命名](conventions/naming.md): 如何命名文件, 目录和研究产物.
- [版本](conventions/versioning.md): 如何标识日常修订, 发布版和快照.
- [写作](conventions/writing.md): 中文术语, 公式与排版, 包括[微分算子和微分方程记号](conventions/writing.md#微分算子与微分方程记号).

## 外部项目使用

直接链接需要的条目或约定. 例如, 只采用[文件命名](conventions/naming.md), 不必采用写作格式. 目标项目自有约定优先, 不必复制指令或创建入口文件. 想沿用同一版约定时, 将链接固定到 Git 提交.

实际例子: `booklets` 的根 `AGENTS.md` 引用了四个工程词典链接, 都固定到同一历史提交. 见[外部引用核查](docs/preference-pilot.md#外部引用核查).

### 旧版引用

| 旧链接 | 迁移方式 |
| --- | --- |
| `INTEGRATION.md` | [旧入口](INTEGRATION.md)仍可用; 新链接指向[外部项目使用](#外部项目使用) |
| `protocols/file-naming.md`, `protocols/directory-naming.md` | [路径命名](conventions/naming.md#路径) |
| `docs/specification.md#中文写作与术语格式`, `docs/specification.md#display` | [中文写作](conventions/writing.md#中文写作与术语格式), [公式](conventions/writing.md#公式) |
| `docs/specification.md#document-layout` | 无通用 Markdown 页首要求; 分页输出按需参考[分页导出](conventions/writing.md#分页导出) |
| 更早的 `SPECIFICATION.md` | 中文, 公式和排版按上两行迁移; 其余章节可保留原链接的固定版本 |
| `protocols/versioning.md#document-revision-version` | 逐文件版本规则已废弃; 日常修订用 Git, 见[版本](conventions/versioning.md) |
| `scripts/init-project-docs.ps1` | 已移除, 无替代脚本; 直接引用[所需约定](#外部项目使用). [查看历史脚本](https://github.com/bojuewang/engineering-dictionary/blob/5117f4d69852452f2c9aa49e8415fcc1d25a12c5/scripts/init-project-docs.ps1) |

- 如果原词条锚点在[当前词典](dictionary.md)仍存在, 只需替换路径. 已删除的词条请固定到仍含该锚点的版本, 例如[第一轮的词典](https://github.com/bojuewang/engineering-dictionary/blob/1675a89afdee1201a1e6bc4f094f31fc62fecfab/dictionary.md).
- 第一轮的[迁移表](https://github.com/bojuewang/engineering-dictionary/blob/1675a89afdee1201a1e6bc4f094f31fc62fecfab/INTEGRATION.md#从旧版迁移)供历史参考, 部分目标已再次变更. 依赖旧版约定或脚本时, 可固定到[提交 5117f4d](https://github.com/bojuewang/engineering-dictionary/tree/5117f4d69852452f2c9aa49e8415fcc1d25a12c5). 已删除的路径不会自动跳转.

维护者: [bojue.math@gmail.com](mailto:bojue.math@gmail.com)
