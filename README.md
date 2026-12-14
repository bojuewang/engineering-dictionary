# Engineering Dictionary

这里记录我在工程与研究中希望重复使用的选择: 怎么命名产物, 怎么标记版本, 怎么写中文和公式. [词典](dictionary.md)用于速查容易混用的中英术语.

## 工程偏好

- [命名](conventions/naming.md): 如何命名文件, 目录和研究产物.
- [版本](conventions/versioning.md): 如何标识日常修订, 发布版和快照.
- [写作](conventions/writing.md): 中文术语, 数学公式和文档排版.

## 外部项目使用

直接链接需要的条目或约定. 例如, 只采用[文件命名](conventions/naming.md#路径), 不必采用写作格式. 目标项目自有约定优先, 不必复制指令或创建入口文件. 想沿用同一版约定时, 将链接固定到 Git 提交.

### 旧版引用

- `INTEGRATION.md` 已移除且不会自动跳转. 请把接入链接改到 [README.md 的外部项目使用](#外部项目使用).
- 旧词条链接 (包括 `dictionary/engineering-terms.md`) 可换成 [dictionary.md](dictionary.md) 并保留原锚点. 已删除的词条请改链到[提交 1675a89 的完整词典](https://github.com/bojuewang/engineering-dictionary/blob/1675a89afdee1201a1e6bc4f094f31fc62fecfab/dictionary.md), 同样保留原锚点.
- 仍在引用旧版 `protocols/`, `docs/` 或 `scripts/` 时, 可按[第一轮迁移表](https://github.com/bojuewang/engineering-dictionary/blob/1675a89afdee1201a1e6bc4f094f31fc62fecfab/INTEGRATION.md#从旧版迁移)更新, 或固定到[原始文档与脚本所在的提交 5117f4d](https://github.com/bojuewang/engineering-dictionary/tree/5117f4d69852452f2c9aa49e8415fcc1d25a12c5). 旧路径不会自动跳转.

维护者: [bojue.math@gmail.com](mailto:bojue.math@gmail.com)
