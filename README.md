# 河北工业大学学位论文 LaTeX 模板

适用于河北工业大学博士、学术硕士和专业硕士论文。排版依据研究生院 2024 年 9 月版《研究生学位论文写作指南》。本项目由同学维护，提交材料以研究生院和学院通知为准。 [河北工业大学研究生院发布页](https://yjs.hebut.edu.cn/xwgz/glwj3/xfwj/38471bdf947b4049b1ae3f4f1abf7748.htm)

## 编译和填写

从 GitHub 下载 ZIP 并解压，在项目目录运行下列命令。模板使用 XeLaTeX 和 BibTeX，在 TeX Live 2026 上验证。Overleaf 可从 ZIP 新建项目，将主文档设为 main.tex、编译器设为 XeLaTeX，并选择较新的 TeX Live 版本。

```sh
latexmk -xelatex main.tex
```

1. 在 main.tex 的文档类选项中选择学位类型。`professional` 为专业硕士，`academic` 为学术硕士，`doctoral` 为博士。示例默认专业硕士。学术硕士和博士使用 `discipline`、`major`，专业硕士使用 `professional-category`、`professional-field`。
2. 在 `\hebutsetup` 中填入个人信息。`date-cover` 填中文年月，例如“二〇二六年十二月”。`date-cn` 和 `date-en` 分别控制中英文题名页。需要手动断行时，在 `title-print` 中用 `\\` 断行，另在 `title` 中保留完整题目供页眉使用。有合作导师时填写 `co-supervisor` 和 `co-supervisor-title`。使用 `funding-cn` 和 `funding-en` 填写资助项目，英文栏填完整的英文资助说明。
3. 替换中英文摘要、正文、成果和致谢中的示例。指南要求中文摘要 800–1000 字，原则上一页，关键词 3–8 个。图和附表清单、注释表和附录可按需要保留。
4. 将文献录入 references.bib，正文用 `\cite{文献键}` 引用。模板按指南指定的 GB/T 7714—2015 按首次引用顺序编号，以方括号上标显示，保留全部作者。可用花括号保护外文标题中专有名词与缩写的大小写。附录用示例里的 `hebutappendixreferences`、`\hebutappendixbibitem` 和 `\hebutappendixcite` 生成独立的 `[A1]` 等编号。

macOS 版本的 Microsoft Word 存在时，模板可以从应用中读取宋体、黑体、楷体、仿宋和 Cambria Math。Times New Roman 通过本机字体系统读取。其他系统优先按字体名查找。缺少规定字体时，模板会使用 Fandol、TeX Gyre Termes 或 Latin Modern 替代，换行可能随之变化。正式输出请使用具备规定字体的编译环境。

## 归档和打印

- 将亲笔签字的原创性声明和版权授权说明、学位论文答辩委员会决议书分别保存为 PDF。填写 `declaration-pdf` 和 `decision-pdf` 后会插入扫描件的所有页，每页配无页码的空白背面。留空时显示占位页。正式表格和答辩材料由研究生院及各学院提供。 [研究生院学位工作表格下载](https://yjs.hebut.edu.cn/xwgz/bgxz/xwsq/index.htm)
- 中英文题名页采用同样的单面安排。中文摘要起双面编排，前置部分使用大写罗马数字，正文起用 `-1-` 格式并加奇偶页眉。各部分默认从奇数页开始。
- 模板默认生成纯文字预览封面。正式装订请从学校下载对应类别的统一封面展开图，并按实测厚度排书脊。书脊的题名与作者采用仿宋四号，`\hebutspine` 可生成旋转文字。若印厂另制封面，可给文档类加 `nocover` 选项，从中文题名页开始输出。 [学校统一封面下载页](https://yjs.hebut.edu.cn/xwgz/glwj3/xfwj/38471bdf947b4049b1ae3f4f1abf7748.htm)

如果需要在 LaTeX 中叠印封面文字，在项目下新建 assets 目录，放入对应类型的学校 A4 封面底图。文件名分别为 cover-doctoral.pdf、cover-academic.pdf 和 cover-professional.pdf。底图应为统一封面的正面裁切，保留表格横线与标签，清空示例填写内容。编译后检查各字段与底图对齐。签字扫描件可放在 local 目录。

## 图、表和公式

在 `figure` 中把 `\hebutcaption{中文图题}{English caption}` 放在图后，在 `table` 中把同一命令放在表格前。题注只增加一次编号，图表清单取中文题注。可选参数 `[中文短题]` 控制清单显示。`\label` 放在题注之后。续图可在后一个图环境中使用 `\hebutcontinuedcaption{中文图题}{English caption}`。

用 `equation` 或 `align` 排公式。正文中按章生成 `(2.1)`，附录中生成 `(A1)`。用 `\eqref` 引用。三线表用 `\toprule`、`\midrule`、`\bottomrule`，模板已设定上下线与中线粗细。

跨页表用 `longtable`，重复表头和单位。下面的写法在数据跨页时自动输出续表题。

```latex
\begin{longtable}{lr}
  \caption{观测数据}\label{tab:observations}\\
  \caption*{Table \thetable\quad Observations}\\
  \toprule
  项目 & 数值（mm）\\
  \midrule
  \endfirsthead
  \caption*{表\thetable（续）\quad 观测数据}\\
  \caption*{Table \thetable\ (continued)\quad Observations}\\
  \toprule
  项目 & 数值（mm）\\
  \midrule
  \endhead
  \bottomrule
  \endfoot
  第一组 & 12.30\\
  第二组 & 12.55\\
\end{longtable}
```

## 许可证

本项目原创模板源码、示例和说明文档使用 [MIT 许可证](LICENSE)。学校统一封面及正式表格从学校网站获取，相关权利归其各自权利人。

随附的 gbt7714 v3.1.2 采用 LPPL 1.3c 或后续版本。脚注逐页编号使用 bigfoot 的 perpage，采用 GPL-2.0 或后续版本。相关源码及许可信息见 [third-party](third-party) 目录。 [gbt7714](https://ctan.org/pkg/gbt7714) · [bigfoot](https://ctan.org/pkg/bigfoot)
