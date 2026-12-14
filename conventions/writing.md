# 写作

## 中文写作与术语格式

默认用半角标点, 需要强调的中文术语用直角引号. 英文术语直接写, 文件名, 命令和标识符用行内代码. 例如: 「距离相关」(distance correlation, `dcor`). 已有稿件或出版方另有体例时, 沿用其体例; 引文, 代码和公式保留原有符号.

标题用普通文本. 一项信息只在一处维护, 其他地方用相对链接引用.

## 公式

在 GitHub Markdown 中, 行内公式可写为 `$s=0$`. 独立公式默认将 `$$` 各放一行, 块前后留空行. 矩阵逐行书写:

$$
\nabla^2 b(p) =
\begin{pmatrix}
0 & \alpha \\
\alpha & 0
\end{pmatrix}.
$$

- 记号偏好: 分式用 `\frac{a}{b}`, 乘积并置, 可能误读时用 `\cdot`.
- 渲染兼容: 遇到 Markdown 转义冲突, 可用 `h_{\ast}`, `\left\lbrace ... \right\rbrace` 和 `\lVert ... \rVert`. 若渲染器不支持 `\operatorname`, 可用 `\mathop{\mathrm{diag}}`. 矩阵出现换行兼容问题时, 先移除附加的行距参数.
- [GitHub 数学表达式说明](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

## 微分算子与微分方程记号

以下是新写笔记的默认记号. 合作稿件或目标领域已有记号时, 沿用其约定.

| 对象 | 记号 |
| --- | --- |
| 梯度, Hessian 和 Laplacian | $\nabla f$, $\nabla^2 f$, $\Delta f$ |
| 一阶微分作用于方向 | $df_p[v]$ |
| 高阶微分作用于多个方向 | $d^n f_p[h_1,\ldots,h_n]$ |
| 时间与空间变量 | $t$, $x=(x_1,\ldots,x_n)$ |
| 时间一阶与空间二阶偏导数 | $u_t$, $u_{xx}$ (单一空间变量); 多维时用 $u_{x_i x_j}$ 指明分量 |
| 曲率 | $\kappa$; 有符号时注明约定 |

在标准欧氏坐标中, 上面的 Hessian 矩阵 $\nabla^2 b(p)$ 表示双线性微分 $d^2 b_p$. 若实值函数 $F$ 在 $x$ 可微, 把 $\frac{\partial F}{\partial x}$ 写成列向量时, 用标准内积配对: $\langle \frac{\partial F}{\partial x},h\rangle=dF_x[h]$. $d^n f_p$ 是多线性微分; 若用它定义某个基本形式, 另行说明取的是哪些切向分量, 法向投影或内积, 不把两者直接等同.

## 分页导出

没有既定模板且需要署名与修订信息时, 优先把邮箱, 版本和更新时间放在首页左上角, 页码放在每页右上角, 不在页脚重复.

如果交付物要求「当前页/总页数」, 由渲染器生成, 不手填. Word 可用 `PAGE` 和 `NUMPAGES` 字段, LaTeX 可用页计数和末页引用. 变更模板后, 核对单页与多页结果.
