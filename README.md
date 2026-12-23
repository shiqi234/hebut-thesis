# 河北工业大学学位论文 LaTeX 模板

适用于河北工业大学博士、学术硕士和专业硕士论文。排版依据研究生院 2024 年 9 月版《研究生学位论文写作指南》。本项目由同学维护，提交材料以研究生院和学院通知为准。 [河北工业大学研究生院发布页](https://yjs.hebut.edu.cn/xwgz/glwj3/xfwj/38471bdf947b4049b1ae3f4f1abf7748.htm)

**v1.2.0** 修正双面装订补白页，加入双语分图题。终稿前置材料顺序为原创性声明与版权授权说明 → AI 报备表 → 答辩委员会决议。 [研究生院学位授予工作通知](https://yjs.hebut.edu.cn/xwgz/tzgg2/e4805ef4b0b4423dbbc31f6d1cfd34a1.htm)

## Overleaf

1. 下载轻量 ZIP。在 Overleaf 选择 **New Project → Upload Project**，上传 ZIP。包内只有模板源码、示例和依赖文件，文件放在 ZIP 根目录。 [下载 Overleaf 轻量包](https://github.com/shiqi234/hebut-thesis/releases/download/v1.2.0/hebut-thesis-overleaf.zip)
2. 在项目设置中把 **Compiler** 改为 **XeLaTeX**，**Main document** 选 **main.tex**，TeX Live 选可用的较新版本。首次试编先用示例数据。 [Overleaf 上传项目说明](https://docs.overleaf.com/managing-projects-and-files/uploading-a-project) · [编译器设置](https://docs.overleaf.com/getting-started/recompiling-your-project/selecting-a-tex-live-version-and-latex-compiler)
3. 若显示 **Compile timeout**，先选择 **Stop on first error** 找到首个错误，必要时用 **Recompile from scratch** 清理旧缓存。加入大图或扫描件后若超时，可用 **Fast [draft]** 排查图像处理，或使用模板选项 `draftfront`，例如 `\documentclass[professional,draftfront]{hebutthesis}`。此选项使用文字封面与前置材料占位页，即使已经填入扫描件路径。 [Overleaf 超时排查](https://docs.overleaf.com/troubleshooting-and-support/fixing-and-preventing-compile-timeouts)

如果错误发生在上传阶段，请确认上传的是轻量源码 ZIP。彩色封面、正文大图、签字扫描件和本机字体可以最后加入本地项目。终稿编译前去掉 `draftfront`、恢复 Normal 编译，并逐页检查前置材料和字体。 [Overleaf 套餐和文件限制](https://docs.overleaf.com/getting-started/free-and-premium-plans/plan-limits)

## 编译和填写

本地解压源码后，在项目目录运行下列命令。模板使用 XeLaTeX 和 BibTeX。

```sh
latexmk -xelatex main.tex
```

1. 在 main.tex 的文档类选项中选择学位类型。`professional` 为专业硕士，`academic` 为学术硕士，`doctoral` 为博士。示例默认专业硕士。学术硕士和博士使用 `discipline`、`major`，专业硕士使用 `professional-category`、`professional-field`。
2. 在 `\hebutsetup` 中填入个人信息。`date-cover` 填中文年月，例如“二〇二六年十二月”。`date-cn` 和 `date-en` 分别控制中英文题名页。需要手动断行时，在 `title-print` 中用 `\\` 断行，另在 `title` 中保留完整题目供页眉使用。有合作导师时填写 `co-supervisor` 和 `co-supervisor-title`。使用 `funding-cn` 和 `funding-en` 填写资助项目，英文栏填完整的英文资助说明。
3. 替换中英文摘要、正文、成果和致谢中的示例。指南要求中文摘要 800–1000 字，原则上一页，关键词 3–8 个。图和附表清单、注释表和附录可按需要保留。
4. 将文献录入 references.bib，正文用 `\cite{文献键}` 引用。模板按指南指定的 GB/T 7714—2015 按首次引用顺序编号，以方括号上标显示，保留全部作者。可用花括号保护外文标题中专有名词与缩写的大小写。附录用示例里的 `hebutappendixreferences`、`\hebutappendixbibitem` 和 `\hebutappendixcite` 生成独立的 `[A1]` 等编号。

macOS 版本的 Microsoft Word 存在时，模板可以从应用中读取宋体、黑体、楷体、仿宋和 Cambria Math。Times New Roman 通过本机字体系统读取。其他系统优先按字体名查找。缺少规定字体时，模板会使用 Fandol、TeX Gyre Termes 或 Latin Modern 替代，换行可能随之变化。正式输出请使用具备规定字体的编译环境。

## 归档和打印

- 博士、学术硕士和专业硕士终稿都应填写附件 6。表内有“是／否”选项，由研究生和导师亲笔签字。将声明与授权、AI 报备表、专家签字的答辩决议分别保存为 PDF。 [研究生院通知](https://yjs.hebut.edu.cn/xwgz/tzgg2/e4805ef4b0b4423dbbc31f6d1cfd34a1.htm) · [附件 6（Word）](https://yjs.hebut.edu.cn/docs/2026-12/5a4bace2cde64a7290e1dbfc914b5319.docx) · [学校表格下载](https://yjs.hebut.edu.cn/xwgz/bgxz/xwsq/index.htm)
- 在 `\hebutsetup` 中依次填写 `declaration-pdf`、`ai-disclosure-pdf`、`decision-pdf`。路径相对于主文件，例如 `ai-disclosure-pdf = {local/ai-disclosure-signed.pdf}`。模板逐页插入并留无页码空白背面，空路径显示占位页。已有项目可替换 `hebutthesis.cls`，然后在自己的主文件中添加新字段。
- 学校通知要求备案时分别提交完整 PDF 和 Word 文件。LaTeX 模板生成 PDF，Word 版请按学院要求另行准备。 [研究生院通知](https://yjs.hebut.edu.cn/xwgz/tzgg2/e4805ef4b0b4423dbbc31f6d1cfd34a1.htm)
- 中英文题名页采用同样的单面安排。中文摘要起双面编排，各部分从奇数页开始。自动补入的空白页及单面材料的背页只参与计页，整页留白。前置内容页使用大写罗马数字，正文内容页使用 `-1-` 格式并加奇偶页眉。目录显示各条目的实际页码。
- 模板默认生成纯文字预览封面。正式装订请从学校下载对应类别的统一封面展开图，并按实测厚度排书脊。书脊的题名与作者采用仿宋四号，`\hebutspine` 可生成旋转文字。若印厂另制封面，可给文档类加 `nocover` 选项，从中文题名页开始输出。 [学校统一封面下载页](https://yjs.hebut.edu.cn/xwgz/glwj3/xfwj/38471bdf947b4049b1ae3f4f1abf7748.htm)

如果需要在 LaTeX 中叠印封面文字，在项目下新建 assets 目录，放入对应类型的学校 A4 封面底图。文件名分别为 cover-doctoral.pdf、cover-academic.pdf 和 cover-professional.pdf。底图应为统一封面的正面裁切，保留表格横线与标签，清空示例填写内容。编译后检查各字段与底图对齐。签字扫描件可放在 local 目录。

## 图、表和公式

在 `figure` 中把 `\hebutcaption{中文图题}{English caption}` 放在图后，在 `table` 中把同一命令放在表格前。题注只增加一次编号，图表清单取中文题注。可选参数 `[中文短题]` 控制清单显示。`\label` 放在题注之后。续图可在后一个图环境中使用 `\hebutcontinuedcaption{中文图题}{English caption}`。

### 分图

按写作指南第 2.2.9 节，在各分图左上角添加 `(a)`、`(b)` 等角标。在整个图下调用一次 `\hebutpanelcaption`，并在其后放一个 `\label`。命令依次接受图清单短题、中文分图名列表、英文分图名列表。两个列表按图中顺序填写相同数量的名称，以半角逗号分隔。名称本身含半角逗号时，用花括号包住整个名称。

```latex
\hebutpanelcaption{试验结果对比}
  {原始记录, {数据核对 A, B}}
  {Raw records, {Data checks A, B}}
\label{fig:comparison}
```

该图使用一个图号。正文中的题注形如“图1.1　（a）原始记录；（b）数据核对 A, B”和“Figure 1.1　(a) Raw records; (b) Data checks A, B”。图清单只出现“试验结果对比”。题注沿用五号宋体，西文和数字用 Times New Roman，行距为 1.25 倍，中文段前后均为 0 磅，英文段前为 0 磅、段后为 6 磅。

矢量图自带角标时，可直接用 `\includegraphics` 插图。也可以用模板已加载的 `graphicx` 在插图左上角加角标。在导言区加入下面的代码，然后在 `figure` 中用 `\panelimage{a}{figures/panel-a.pdf}`、`\panelimage{b}{figures/panel-b.pdf}` 插入两幅图。

```latex
\newsavebox{\panelimagebox}
\newcommand{\panelimage}[2]{%
  \sbox{\panelimagebox}{\includegraphics[width=.46\linewidth]{#2}}%
  \leavevmode\usebox{\panelimagebox}%
  \llap{\makebox[\wd\panelimagebox][l]{\hspace{3pt}%
    \raisebox{\dimexpr\ht\panelimagebox-\height-3pt\relax}[0pt][0pt]{%
      \normalfont\zihao{5}(#1)}}}%
}
```

### 表和公式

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

随附的 gbt7714 v3.1.2 采用 LPPL 1.3c 或后续版本。脚注逐页编号使用 bigfoot 的 perpage，采用 GPL-2.0 或后续版本。相关源码及许可信息见 [第三方依赖说明](THIRD-PARTY.md)。 [gbt7714](https://ctan.org/pkg/gbt7714) · [bigfoot](https://ctan.org/pkg/bigfoot)
