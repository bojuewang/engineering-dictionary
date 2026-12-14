# 写作

## 中文写作与术语格式

默认用半角标点, 需要强调的中文术语用直角引号. 英文术语直接写, 文件名, 命令和标识符用行内代码. 例如: 「距离相关」(distance correlation, `dcor`). 已有稿件或出版方另有体例时, 沿用其体例; 引文, 代码和公式保留原有符号.

标题用普通文本. 一项信息只在一处维护, 其他地方用相对链接引用.

## 公式

在 GitHub Markdown 中, 行内公式可写为 `$s=0$`. 独立公式默认将 `$$` 各放一行, 块前后留空行. 矩阵逐行书写:

$$
D^2 b =
\begin{pmatrix}
0 & \alpha \\
\alpha & 0
\end{pmatrix}.
$$

- 记号偏好: 分式用 `\frac{a}{b}`, 乘积并置, 可能误读时用 `\cdot`.
- 渲染兼容: 遇到 Markdown 转义冲突, 可用 `h_{\ast}`, `\left\lbrace ... \right\rbrace` 和 `\lVert ... \rVert`. 若渲染器不支持 `\operatorname`, 可用 `\mathop{\mathrm{diag}}`. 矩阵出现换行兼容问题时, 先移除附加的行距参数.
- [GitHub 数学表达式说明](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

## 分页导出

没有既定模板且需要署名与修订信息时, 优先把邮箱, 版本和更新时间放在首页左上角, 页码放在每页右上角, 不在页脚重复.

如果交付物要求「当前页/总页数」, 由渲染器生成, 不手填. Word 可用 `PAGE` 和 `NUMPAGES` 字段, LaTeX 可用页计数和末页引用. 变更模板后, 核对单页与多页结果.
