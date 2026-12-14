# 命名

同一实验的不同处理阶段默认放在同一目录, 用文件名区分, 如 `experiments/001/sensor-readings__raw.csv` 和 `experiments/001/sensor-readings__cleaned.csv`. 已有工具或项目按目录区分阶段时, 沿用其布局.

## 路径

### 无项目约定时的默认命名

- 仓库, 普通目录和文件主名用小写 ASCII 字母和数字, 单词间用 `-`. 只在需要区分字段时用 `__`. 不重复上级目录已经说明的信息.
- 同一组编号保持等宽, 如 `001`. 日期用 `YYYY-MM-DD`. 分发文件的版本字段保留点号, 如 `dataset__v1.0.0.zip`. [何时写入日期或版本](versioning.md)
- 扩展名反映实际格式, 如 `.csv` 或 `.tar.gz`.

### 格式和工具兼容

工具和生态要求优先, 如 `README.md`, `.gitignore`, `load_data.py`. 第三方资源保留原名. 跨平台路径避免只靠大小写区分同级名称, 避开空格, 控制字符, 末尾句点和 [Windows 保留字符及设备名](https://learn.microsoft.com/en-us/windows/win32/fileio/naming-a-file#naming-conventions). `NUL.txt` 也属于保留名.

## 标识符

源码遵循语言和项目惯例, 如 `load_data()` 或 `loadData()`. 改动公开名称前先检查调用方.

智能体和会话的显示名描述职责或任务, 长期引用用宿主提供的稳定标识. 实验, 数据集和证书也应有项目内稳定的标识. 把来源和关联记录放入[元数据](../dictionary.md#metadata), 不必塞进文件名.
