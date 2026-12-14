# 写作

## 中文写作与术语格式

中文正文用半角标点, 需要强调的中文术语用直角引号. 引文, 代码和公式保留原有符号. 英文术语直接写, 文件名, 命令和标识符用行内代码. 例如: 「距离相关」(distance correlation, `dcor`).

标题用普通文本. 一项信息只在一处维护, 其他地方用相对链接引用.

## 公式

GitHub Markdown 中行内公式用 `$s=0$`. 独立公式的 `$$` 各占一行, 块前后留空行. 矩阵逐行书写:

$$
D^2 b =
\begin{pmatrix}
0 & \alpha \\
\alpha & 0
\end{pmatrix}.
$$

- 分式用 `\frac{a}{b}`, 乘积并置, 可能误读时用 `\cdot`.
- 遇到 Markdown 转义冲突, 用 `h_{\ast}`, `\left\lbrace ... \right\rbrace` 和 `\lVert ... \rVert`. 渲染器不支持 `\operatorname` 时可用 `\mathop{\mathrm{diag}}`. 避免在矩阵换行后附加行距参数.
- [GitHub 数学表达式说明](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

## 分页导出

需要署名和修订信息时, 由模板读取来源数据, 只在首页左上角紧凑显示邮箱, 版本和更新时间. 每页右上角自动显示「当前页/总页数」, 页脚不重复. Word 可用 `PAGE` 和 `NUMPAGES` 字段, LaTeX 可用页计数和末页引用. 导出前更新字段或解析引用, 核对单页与多页结果.
