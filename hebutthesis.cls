\NeedsTeXFormat{LaTeX2e}[2021-06-01]
\ProvidesClass{hebutthesis}[2026/12/23 v1.2.0 Hebei University of Technology thesis]
\RequirePackage{iftex}
\RequireXeTeX

\def\hb@type{academic}
\def\hb@degree{硕士}
\def\hb@submissionen{Thesis Submitted to}
\def\hb@degreeen{The Master Degree in}
\newif\ifhb@professional
\newif\ifhb@cover
\newif\ifhb@draftfront
\hb@covertrue
\DeclareOption{academic}{\def\hb@type{academic}}
\DeclareOption{professional}{\def\hb@type{professional}\hb@professionaltrue}
\DeclareOption{doctoral}{%
  \def\hb@type{doctoral}\def\hb@degree{博士}%
  \def\hb@submissionen{Dissertation Submitted to}%
  \def\hb@degreeen{The Doctor Degree in}}
\DeclareOption{nocover}{\hb@coverfalse}
\DeclareOption{draftfront}{\hb@draftfronttrue}
\DeclareOption*{\ClassError{hebutthesis}{Unknown option \CurrentOption}{%
  Choose academic, professional or doctoral; nocover and draftfront are optional.}}
\ProcessOptions\relax
\LoadClass[a4paper,twoside,openright,UTF8,fontset=none]{ctexbook}

\RequirePackage[a4paper,left=27mm,right=27mm,top=34mm,bottom=25mm,
  headheight=19bp,headsep=11.332bp,footskip=3mm]{geometry}
\RequirePackage{amsmath,unicode-math}
\RequirePackage{graphicx,eso-pic,pdfpages}
\RequirePackage{booktabs,longtable,caption}
\RequirePackage{fancyhdr,titletoc,enumitem}
\RequirePackage[perpage]{footmisc}
\RequirePackage{gbt7714}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}

% Prefer installed fonts, then the fonts available inside Word for macOS.
% Do not copy or redistribute the font files.
\def\hb@wordfonts{/Applications/Microsoft Word.app/Contents/Resources/DFonts/}
\IfFontExistsTF{Times New Roman}{%
  \setmainfont{Times New Roman}%
}{\IfFileExists{\hb@wordfonts times.ttf}{%
  \setmainfont[Path=\hb@wordfonts,BoldFont=timesbd.ttf,
    ItalicFont=timesi.ttf,BoldItalicFont=timesbi.ttf]{times.ttf}%
}{\IfFontExistsTF{texgyretermes-regular.otf}{%
  \setmainfont[BoldFont=texgyretermes-bold.otf,ItalicFont=texgyretermes-italic.otf,
    BoldItalicFont=texgyretermes-bolditalic.otf]{texgyretermes-regular.otf}%
  \ClassWarningNoLine{hebutthesis}{Times New Roman not found; using TeX Gyre Termes}%
}{%
  \setmainfont[BoldFont=lmroman10-bold.otf,ItalicFont=lmroman10-italic.otf,
    BoldItalicFont=lmroman10-bolditalic.otf]{lmroman10-regular.otf}%
  \ClassWarningNoLine{hebutthesis}{Times New Roman not found; using Latin Modern Roman}%
}}}
\IfFileExists{\hb@wordfonts SimSun.ttf}{%
  \setCJKmainfont[Path=\hb@wordfonts,AutoFakeBold=1.6]{SimSun.ttf}%
  \newfontface\hb@numberfont[Path=\hb@wordfonts]{SimSun.ttf}%
}{\IfFontExistsTF{SimSun}{%
  \setCJKmainfont[AutoFakeBold=1.6]{SimSun}%
  \newfontface\hb@numberfont{SimSun}%
}{%
  \setCJKmainfont[BoldFont=FandolSong-Bold.otf]{FandolSong-Regular.otf}%
  \newfontface\hb@numberfont{FandolSong-Regular.otf}%
  \ClassWarningNoLine{hebutthesis}{SimSun not found; using FandolSong}%
}}
\newcommand\hb@CJKfamily[4]{%
  \IfFileExists{\hb@wordfonts#3}{%
    \setCJKfamilyfont{#1}[Path=\hb@wordfonts,AutoFakeBold=1.6]{#3}%
  }{%
    \IfFontExistsTF{#2}{%
      \setCJKfamilyfont{#1}[AutoFakeBold=1.6]{#2}%
    }{%
      \setCJKfamilyfont{#1}[AutoFakeBold=1.6]{#4}%
      \ClassWarningNoLine{hebutthesis}{#2 not found; using #4}%
    }%
  }%
}
\hb@CJKfamily{zhhei}{SimHei}{SimHei.ttf}{FandolHei-Regular.otf}
\hb@CJKfamily{zhkai}{KaiTi}{Kaiti.ttf}{FandolKai-Regular.otf}
\hb@CJKfamily{zhfs}{FangSong}{Fangsong.ttf}{FandolFang-Regular.otf}
\newcommand\songti{\CJKfamily{\CJKrmdefault}}
\newcommand\heiti{\CJKfamily{zhhei}}
\newcommand\kaishu{\CJKfamily{zhkai}}
\newcommand\fangsong{\CJKfamily{zhfs}}
\IfFileExists{\hb@wordfonts Cambria.ttc}{%
  \setmathfont[Path=\hb@wordfonts,FontIndex=1]{Cambria.ttc}%
}{\IfFontExistsTF{Cambria Math}{%
  \setmathfont{Cambria Math}%
}{%
  \setmathfont{latinmodern-math.otf}%
  \ClassWarningNoLine{hebutthesis}{Cambria Math not found; using Latin Modern Math}%
}}

% Word sizes are in PostScript points. In the samples, 12 pt text at 1.25
% spacing measures about 19.5 pt from baseline to baseline.
\newcommand\hb@smallfour{\fontsize{12bp}{19.5bp}\selectfont}
\newcommand\hb@four{\fontsize{14bp}{22.75bp}\selectfont}
\newcommand\hb@three{\fontsize{16bp}{26bp}\selectfont}
\newcommand\hb@smalltwo{\fontsize{18bp}{23.4bp}\selectfont}
\newcommand\hb@two{\fontsize{22bp}{35.75bp}\selectfont}
\newcommand\hb@five{\fontsize{10.5bp}{17.0625bp}\selectfont}
\linespread{1}
\renewcommand\normalsize{%
  \@setfontsize\normalsize{12bp}{19.5bp}%
  \abovedisplayskip=6bp\relax
  \belowdisplayskip=6bp\relax
  \abovedisplayshortskip=6bp\relax
  \belowdisplayshortskip=6bp\relax
  \let\@listi\@listI
}
\renewcommand\footnotesize{\@setfontsize\footnotesize{9bp}{11.7bp}}
\AtBeginDocument{%
  \normalsize\setlength\parindent{2\ccwd}\setlength\parskip{0pt}%
  \setlength\topskip{12bp}%
}
\raggedbottom

\ctexset{
  chapter = {
    name={第,章},number=\chinese{chapter},aftername=\hspace{\ccwd},
    format=\centering\normalfont\heiti\hb@smalltwo,
    beforeskip=36.5bp,afterskip=40.5bp,afterindent=true,fixskip=true
  },
  section = {
    aftername=\hspace{\ccwd},format=\normalfont\heiti\hb@three,
    beforeskip=12bp,afterskip=12bp,afterindent=true
  },
  subsection = {
    aftername=\hspace{\ccwd},format=\normalfont\songti\bfseries\hb@four,
    beforeskip=6bp,afterskip=6bp,afterindent=true
  },
  subsubsection = {
    aftername=\hspace{\ccwd},format=\normalfont\songti\hb@smallfour,
    beforeskip=6bp,afterskip=6bp,afterindent=true
  }
}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}
\AddToHook{cmd/section/before}{\if@nobreak\vskip12bp\relax\fi}

% Metadata and scan import. An empty filename selects the printable placeholder.
\ExplSyntaxOn
\clist_map_inline:nn
  {title,title-print,title-en,author,author-en,student-id,student-category,college,
   discipline,major,major-en,professional-category,professional-field,
   supervisor,supervisor-title,supervisor-en,co-supervisor,co-supervisor-title,
   date-cover,date-cn,date-en,funding-cn,funding-en,
   declaration-pdf,ai-disclosure-pdf,decision-pdf}
  {
    \tl_new:c {g_hb_#1_tl}
    \keys_define:nn {hebut} {#1 .tl_gset:c = {g_hb_#1_tl}}
  }
\NewDocumentCommand \hebutsetup {m} {\keys_set:nn {hebut}{#1}}
\cs_new:Npn \hbdata #1 {\tl_use:c {g_hb_#1_tl}}
\cs_new:Npn \hbdatanonempty #1 {\tl_if_empty:cF {g_hb_#1_tl}}
\cs_new:Npn \hbifdataempty #1 {\tl_if_empty:cTF {g_hb_#1_tl}}
\cs_new:Npn \hbtitleprint
  {\tl_if_empty:cTF {g_hb_title-print_tl} {\hbdata{title}} {\hbdata{title-print}}}
\cs_generate_variant:Nn \regex_extract_once:nnNTF {nvNTF}
\cs_new_protected:Npn \hbcoverdate #1#2#3
  {
    \tl_if_empty:cF {g_hb_date-cover_tl}
      {
        \regex_extract_once:nvNTF
          {\A \s* ([〇零一二三四五六七八九十]+) 年 \s*
            ([一二三四五六七八九十]+) 月 \s* \Z}
          {g_hb_date-cover_tl} \l_tmpa_seq
          {
            \hb@coverdatepart{#1}{#3}{\seq_item:Nn \l_tmpa_seq {2}}
            \hb@coverdatepart{#2}{#3}{\seq_item:Nn \l_tmpa_seq {3}}
          }
          {
            \ClassError{hebutthesis}{Invalid~date-cover}
              {Use~a~Chinese~year~and~month,~for~example~二〇二六年六月.}
          }
      }
  }
\cs_new_protected:Npn \hbscans #1
  {
    \int_step_inline:nn {\XeTeXpdfpagecount "#1"}
      {
        \includepdf[pages={##1},pagecommand={\thispagestyle{empty}}]{#1}
        \hb@blankpage
      }
  }
\ExplSyntaxOff

\newcommand\hb@university{河北工业大学}
\newcommand\hb@universityen{Hebei University of Technology}
\newcommand\hb@schoolheading{\hb@university\hb@degree 学位论文}

% Front and body mirror the folio to the outer edge.
\newcommand\hb@foliofont{\normalfont\fontsize{10.5bp}{12bp}\selectfont}
\newcommand\hb@setfolios[1]{%
  \def\@oddfoot{\hb@foliofont\hfil#1}%
  \def\@evenfoot{\hb@foliofont#1\hfil}%
}
\newcommand\ps@hebutfront{%
  \let\@oddhead\@empty\let\@evenhead\@empty
  \hb@setfolios{\thepage}%
}
\fancypagestyle{hebuthead}{%
  \fancyhf{}%
  \fancyhead[CO]{\hb@foliofont\songti\hb@schoolheading}%
  \fancyhead[CE]{\hb@foliofont\songti\hbdata{title}}%
  \renewcommand\headrulewidth{1.44bp}%
  \renewcommand\headrule{%
    \hrule height 1.44bp\kern 1.44bp\hrule height 1.44bp\kern -4.32bp
  }%
  \renewcommand\footrulewidth{0pt}%
}
\newcommand\ps@hebutbody{\ps@hebuthead\hb@setfolios{-\thepage-}}
\let\ps@plain\ps@hebutbody
% Binding blanks advance the page counter without printing a header or footer.
\newcommand\hb@blankpage{\null\thispagestyle{empty}\clearpage}
\renewcommand\cleardoublepage{%
  \clearpage
  \ifodd\c@page\else\hb@blankpage\fi
}
\let\hb@bookmainmatter\mainmatter
\renewcommand\mainmatter{%
  \hb@bookmainmatter
  \pagestyle{hebutbody}%
  \ctexset{chapter/pagestyle=hebutbody}%
}
\AtBeginDocument{\pagestyle{empty}\hypersetup{pageanchor=false}}

% Absolute positioning is confined to the three fixed-format title sheets.
\newcommand\hb@place[4]{%
  \AddToShipoutPictureFG*{\AtPageUpperLeft{%
    \put(\LenToUnit{#1},\LenToUnit{-#2}){%
      \makebox(0,0)[lt]{\parbox[t]{#3}{\setlength\parindent{0pt}#4}}%
    }%
  }}%
}
\newcommand\hb@endsheet{\hbox{}\thispagestyle{empty}\clearpage\hb@blankpage}

\newcommand\hb@covervalue[4]{%
  \AddToShipoutPictureFG*{\AtPageUpperLeft{%
    \put(\LenToUnit{#1},\LenToUnit{-#2}){%
      \makebox[0pt][c]{\kaishu #3#4}%
    }%
  }}%
}
\newcommand\hb@coverdatepart[3]{%
  % Save the extracted number now, before the regular expression scratch is reused.
  \expanded{\noexpand\hb@covervalue{#1}{#2}{\noexpand\hb@smallfour}{#3}}%
}
\newcommand\hb@coverpage{%
  \ifhb@draftfront
    \hb@plaincover
  \else
    \IfFileExists{assets/cover-\hb@type.pdf}{\hb@artcover}{\hb@plaincover}%
  \fi
  \hb@endsheet
}
\newcommand\hb@plaincover{%
  \hb@place{20mm}{38mm}{170mm}{\centering\heiti\hb@two\hb@university\par}%
  \hb@place{20mm}{60mm}{170mm}{%
    \centering\heiti\hb@smalltwo
    \ifhb@professional 专业学位硕士\else\hb@degree\fi 学位论文\par
  }%
  \hb@place{20mm}{105mm}{170mm}{\centering\songti\bfseries\hb@two\hbtitleprint\par}%
  \hb@place{20mm}{165mm}{170mm}{%
    \centering\kaishu\hb@four\renewcommand\arraystretch{1.4}%
    \begin{tabular}{@{}p{34mm}p{60mm}@{}}
      学院 & \hbdata{college}\\
      \ifhb@professional
        专业学位类别 & \hbdata{professional-category}\\
        专业学位领域 & \hbdata{professional-field}\\
      \else
        学科专业 & \hbdata{major}\\
      \fi
      论文作者 & \hbdata{author}\\
      指导教师 & \hbdata{supervisor}\space\hbdata{supervisor-title}\\
      \hbdatanonempty{co-supervisor}{%
        合作指导教师 & \hbdata{co-supervisor}\space\hbdata{co-supervisor-title}\\}%
    \end{tabular}\par
  }%
  \hb@place{20mm}{249mm}{170mm}{\centering\kaishu\hb@smallfour\hbdata{date-cover}\par}%
  \hb@place{20mm}{275mm}{170mm}{\centering\songti\hb@five 排版预览封面\par}%
}
\newcommand\hb@artcover{%
  \AddToShipoutPictureBG*{\AtPageLowerLeft{%
    \includegraphics[width=\paperwidth,height=\paperheight]{assets/cover-\hb@type.pdf}%
  }}%
  \hb@place{12mm}{49mm}{186mm}{\centering\songti\bfseries\hb@two\hbtitleprint\par}%
  \ifhb@professional
    \hb@covervalue{152.1mm}{210.4mm}{\hb@four}{\hbdata{college}}%
    \hb@covervalue{152.1mm}{222.9mm}{\hb@four}{\hbdata{professional-category}}%
    \hb@covervalue{152.1mm}{235.4mm}{\hb@four}{\hbdata{professional-field}}%
    \hb@covervalue{152.1mm}{247.9mm}{\hb@four}{\hbdata{author}}%
    \hb@covervalue{152.1mm}{260.5mm}{\hb@four}{\hbdata{supervisor}\space\hbdata{supervisor-title}}%
    \hbdatanonempty{co-supervisor}{%
      \hb@covervalue{152.1mm}{267mm}{\hb@four}{\hbdata{co-supervisor}\space\hbdata{co-supervisor-title}}}%
    \hbcoverdate{151mm}{174.7mm}{275.1mm}%
  \else
    \hb@covervalue{147.5mm}{220.8mm}{\hb@four}{\hbdata{college}}%
    \hb@covervalue{147.5mm}{233.4mm}{\hb@four}{\hbdata{major}}%
    \hb@covervalue{147.5mm}{245.9mm}{\hb@four}{\hbdata{author}}%
    \hb@covervalue{147.5mm}{258.4mm}{\hb@four}{\hbdata{supervisor}\space\hbdata{supervisor-title}}%
    \hbdatanonempty{co-supervisor}{%
      \hb@covervalue{147.5mm}{265mm}{\hb@four}{\hbdata{co-supervisor}\space\hbdata{co-supervisor-title}}}%
    \hbcoverdate{146.6mm}{170.5mm}{274.1mm}%
  \fi
}
\newcommand\hb@cnpair[4]{#1 & #2 & #3 & #4\\}
\newcommand\hb@titlepagecn{%
  \hb@place{20mm}{27mm}{170mm}{\songti\hb@five 编号：\underline{\makebox[32mm]{\hbdata{student-id}}}}%
  \hb@place{20mm}{61mm}{170mm}{\centering\heiti\hb@three\hb@schoolheading\par}%
  \hb@place{20mm}{82mm}{170mm}{\centering\songti\bfseries\hb@two\hbtitleprint\par}%
  \hb@place{24mm}{163mm}{162mm}{%
    \songti\hb@smallfour
    \setlength\tabcolsep{0pt}\renewcommand\arraystretch{1.38}%
    \begin{tabular}{@{}p{37mm}p{44mm}p{35mm}p{46mm}@{}}
      \hb@cnpair{论文作者：}{\hbdata{author}}{学生类别：}{\hbdata{student-category}}
      \ifhb@professional
        \hb@cnpair{专业学位类别：}{\hbdata{professional-category}}%
                    {专业学位领域：}{\hbdata{professional-field}}
      \else
        \hb@cnpair{学科门类：}{\hbdata{discipline}}{学科专业：}{\hbdata{major}}
      \fi
      \hb@cnpair{指导教师：}{\hbdata{supervisor}}{职称：}{\hbdata{supervisor-title}}
      \hbdatanonempty{co-supervisor}{%
        \hb@cnpair{合作指导教师：}{\hbdata{co-supervisor}}%
                    {职称：}{\hbdata{co-supervisor-title}}}%
    \end{tabular}\par
  }%
  \hb@place{20mm}{251mm}{170mm}{\centering\heiti\hb@three\hbdata{date-cn}\par}%
  \hbdatanonempty{funding-cn}{%
    \hb@place{13mm}{275mm}{184mm}{\songti\hb@smallfour 资助项目：\hbdata{funding-cn}\par}}%
  \hb@endsheet
}
\newcommand\hb@titlepageen{%
  \hb@place{13mm}{34mm}{184mm}{%
    \centering\hb@four
    \hb@submissionen\par\hb@universityen\par for\par
    \hb@degreeen\par\hbdata{major-en}\par
  }%
  \hb@place{13mm}{101mm}{184mm}{\centering\bfseries\hb@two\hbdata{title-en}\par}%
  \hb@place{13mm}{158mm}{184mm}{\centering\hb@four By\par\hbdata{author-en}\par}%
  \hb@place{13mm}{201mm}{184mm}{\centering\hb@four Supervisor: \hbdata{supervisor-en}\par}%
  \hb@place{13mm}{246mm}{184mm}{\centering\hb@four\hbdata{date-en}\par}%
  \hbdatanonempty{funding-en}{%
    \hb@place{13mm}{274mm}{184mm}{\hb@five\hbdata{funding-en}\par}}%
  \hb@endsheet
}
\NewDocumentCommand\hebutdeclarationheading{m}{%
  \par\vspace{20bp}{\centering\songti\bfseries\fontsize{16bp}{20bp}\selectfont #1\par}%
  \nobreak\vspace{20bp}%
}
\newcommand\hb@scanorsheet[2]{%
  \ifhb@draftfront
    #2\hb@endsheet
  \else
    \hbifdataempty{#1}{#2\hb@endsheet}{%
      \IfFileExists{\hbdata{#1}}{\hbscans{\hbdata{#1}}}{%
        \ClassError{hebutthesis}{Scan file '\hbdata{#1}' not found}{%
          Correct the file path in the #1 key, or leave it empty for a placeholder.}}}%
  \fi
}
\NewDocumentCommand\makehebutfrontpages{}{%
  \clearpage
  \pagenumbering{gobble}\pagestyle{empty}%
  \hypersetup{pageanchor=false,pdftitle={\hbdata{title}},pdfauthor={\hbdata{author}}}%
  \ifhb@cover\hb@coverpage\fi
  \hb@titlepagecn
  \hb@titlepageen
  \hb@scanorsheet{declaration-pdf}{%
    \IfFileExists{assets/declaration.tex}{%
      {\songti\fontsize{12bp}{20bp}\selectfont\input{assets/declaration.tex}\par}%
    }{%
      \hebutdeclarationheading{原创性声明与学位论文版权使用授权说明}%
      \noindent 此页为排版占位。请从研究生院下载并亲笔签署正式表格，将扫描件的 PDF 路径填入 declaration-pdf。\par}}%
  \hb@scanorsheet{ai-disclosure-pdf}{%
    \hebutdeclarationheading{河北工业大学研究生AI工具使用情况报备表}%
    \noindent 此页为排版占位。请填写研究生院通知附件 6，由研究生和导师签字后，
    将报备表 PDF 路径填入 ai-disclosure-pdf。\par}%
  \hb@scanorsheet{decision-pdf}{%
    \hebutdeclarationheading{学位论文答辩委员会决议书}%
    \noindent 此页为编译示例。归档时在 decision-pdf 填入正式扫描件路径。\par}%
  \@mainmatterfalse
  \pagenumbering{Roman}\hypersetup{pageanchor=true}%
  \pagestyle{hebutfront}\ctexset{chapter/pagestyle=hebutfront}%
}
\NewDocumentCommand\hebutspine{}{%
  {\rotatebox{-90}{\fangsong\hb@four\hbdata{title}\hspace{2\ccwd}\hbdata{author}}}%
}

% The abstract, contents and optional lists are outside the table of contents.
\newcommand\hb@preface[2]{%
  \cleardoublepage\pdfbookmark[0]{#1}{hebut.#2}%
  \chapter*{#1}%
}
\NewDocumentCommand\hebutabstract{m +m}{%
  \hb@preface{摘\hspace{2\ccwd}要}{abstract-cn}%
  #2\par\medskip
  \noindent\textbf{关键词：}#1\par
}
\NewDocumentCommand\hebutabstracten{m +m}{%
  \hb@preface{\texorpdfstring{\normalfont\rmfamily ABSTRACT}{ABSTRACT}}{abstract-en}%
  #2\par\medskip
  \noindent\textbf{Key words:} #1\par
}
\newcommand\hb@toclabel{\contentspush{\thecontentslabel\hspace{\ccwd}}}
\newcommand\hb@tocpage{%
  \titlerule*[.55pc]{.}\normalfont\hb@smallfour
  \contentspage[-\,\thecontentspage\,-]%
}
\contentsmargin{32bp}
\titlecontents{chapter}[0pt]{\normalfont\heiti\hb@smallfour}{\hb@toclabel}{}{\hb@tocpage}
\titlecontents{section}[24bp]{\normalfont\songti\hb@smallfour}{\hb@toclabel}{}{\hb@tocpage}
\titlecontents{subsection}[48bp]{\normalfont\songti\hb@smallfour}{\hb@toclabel}{}{\hb@tocpage}
\titlecontents{figure}[0pt]{\normalfont\songti\hb@smallfour}
  {\contentspush{图\thecontentslabel\hspace{\ccwd}}}{}{\hb@tocpage}
\titlecontents{table}[0pt]{\normalfont\songti\hb@smallfour}
  {\contentspush{表\thecontentslabel\hspace{\ccwd}}}{}{\hb@tocpage}
\renewcommand\tableofcontents{%
  \hb@preface{目\hspace{2\ccwd}录}{contents}\@starttoc{toc}%
}
\NewDocumentCommand\hebutlistoffiguresandtables{}{%
  \hb@preface{图和附表清单}{figures-and-tables}%
  \section*{图清单}\@starttoc{lof}%
  \section*{表清单}\@starttoc{lot}%
}
\NewDocumentEnvironment{hebutsymbols}{}{%
  \hb@preface{注释表}{symbols}%
  \begin{description}[leftmargin=27mm,labelwidth=24mm,labelsep=3mm,font=\normalfont,
    itemsep=0pt,parsep=0pt,topsep=0pt]%
}{\end{description}}

% Page-local circled footnotes. The mark is superscript only within the prose.
\newcommand\hb@circledglyph[2]{%
  {\hb@numberfont
   \iffontchar\font\numexpr#1\relax
     \char\numexpr#1\relax
   \else
     \normalfont\textcircled{\scriptsize#2}%
   \fi}%
}
\newcommand\hb@circled[1]{%
  \ifnum#1<21 \hb@circledglyph{"245F+#1}{#1}%
  \else\ifnum#1<36 \hb@circledglyph{"323C+#1}{#1}%
  \else\ifnum#1<51 \hb@circledglyph{"328D+#1}{#1}%
  \else \textcircled{\scriptsize#1}\fi\fi\fi
}
\renewcommand\thefootnote{\protect\hb@circled{\arabic{footnote}}}
\long\def\@makefntext#1{%
  \normalfont\songti\footnotesize\parindent=0pt\relax
  \noindent\@thefnmark\space #1%
}

% A bilingual caption advances the float counter once and records the Chinese
% title in the list. Unnumbered continuation captions reuse the same label.
\DeclareCaptionFont{hebutfive}{\normalfont\songti\hb@five}
\DeclareCaptionLabelFormat{hebut}{#1#2}
\DeclareCaptionLabelSeparator{hebut}{\hspace{\ccwd}}
\captionsetup{font=hebutfive,labelformat=hebut,labelsep=hebut,
  justification=centering,singlelinecheck=false,skip=0pt}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}
\AddToHook{cmd/@floatboxreset/after}{\hb@five\centering}
\AddToHook{env/longtable/begin}{\hb@five}
\setlength\heavyrulewidth{1.5bp}
\setlength\lightrulewidth{1bp}
\setlength\cmidrulewidth{1bp}
\newcommand\hb@englishcaption[1]{{\centering\hb@five\noindent #1\par}}
\NewDocumentCommand\hebutcaption{o m m}{%
  \ifx\@captype\hb@table
    \par\vspace{6bp}%
    \IfNoValueTF{#1}{\caption{#2}}{\caption[#1]{#2}}%
    \hb@englishcaption{Table \thetable\hspace{\ccwd}#3}%
  \else
    \IfNoValueTF{#1}{\caption{#2}}{\caption[#1]{#2}}%
    \hb@englishcaption{Figure \thefigure\hspace{\ccwd}#3}\vspace{6bp}%
  \fi
}

% Expand just the panel formatting before passing the titles to \caption.
\ExplSyntaxOn
\seq_new:N \l__hebut_panels_cn_seq
\seq_new:N \l__hebut_panels_en_seq
\tl_new:N \l__hebut_panels_cn_tl
\tl_new:N \l__hebut_panels_en_tl
\msg_new:nnn { hebutthesis } { panels-outside-figure }
  { Use~\token_to_str:N \hebutpanelcaption~inside~a~figure~environment. }
\msg_new:nnn { hebutthesis } { panel-list-title }
  { Supply~a~nonempty~short~title~for~the~list~of~figures. }
\msg_new:nnn { hebutthesis } { panel-count }
  { Supply~at~least~two~panel~names,~with~the~same~number~in~Chinese~and~English. }
\msg_new:nnn { hebutthesis } { empty-panel }
  { Panel~names~must~not~be~empty. }

\cs_new_protected:Npn \__hebut_print_panel_caption:nnn #1#2#3
  { \hebutcaption[#1]{#2}{#3} }
\cs_generate_variant:Nn \__hebut_print_panel_caption:nnn { nVV }

\cs_new_protected:Npn \__hebut_format_panel_caption:n #1
  {
    \tl_clear:N \l__hebut_panels_cn_tl
    \tl_clear:N \l__hebut_panels_en_tl
    \seq_map_indexed_inline:Nn \l__hebut_panels_cn_seq
      {
        \tl_put_right:Nx \l__hebut_panels_cn_tl
          {
            \int_compare:nNnT {##1} > {1} {；}
            （\int_to_alph:n {##1}）\exp_not:n {##2}
          }
      }
    \seq_map_indexed_inline:Nn \l__hebut_panels_en_seq
      {
        \tl_put_right:Nx \l__hebut_panels_en_tl
          {
            \int_compare:nNnT {##1} > {1} {;~}
            (\int_to_alph:n {##1})~\exp_not:n {##2}
          }
      }
    \__hebut_print_panel_caption:nVV
      {#1} \l__hebut_panels_cn_tl \l__hebut_panels_en_tl
  }

\NewDocumentCommand \hebutpanelcaption { m m m }
  {
    \str_if_eq:eeTF { \cs_if_exist_use:N \@captype } {figure}
      {
        \tl_if_blank:nTF {#1}
          { \msg_error:nn { hebutthesis } { panel-list-title } }
          {
            \seq_set_split:Nnn \l__hebut_panels_cn_seq {,} {#2}
            \seq_set_split:Nnn \l__hebut_panels_en_seq {,} {#3}
            \bool_lazy_or:nnTF
              { \int_compare_p:n { \seq_count:N \l__hebut_panels_cn_seq < 2 } }
              {
                \int_compare_p:n
                  { \seq_count:N \l__hebut_panels_cn_seq != \seq_count:N \l__hebut_panels_en_seq }
              }
              { \msg_error:nn { hebutthesis } { panel-count } }
              {
                \seq_if_in:NnTF \l__hebut_panels_cn_seq {}
                  { \msg_error:nn { hebutthesis } { empty-panel } }
                  {
                    \seq_if_in:NnTF \l__hebut_panels_en_seq {}
                      { \msg_error:nn { hebutthesis } { empty-panel } }
                      { \__hebut_format_panel_caption:n {#1} }
                  }
              }
          }
      }
      { \msg_error:nn { hebutthesis } { panels-outside-figure } }
  }
\ExplSyntaxOff

\def\hb@table{table}
\NewDocumentCommand\hebutcontinuedcaption{m m}{%
  \ContinuedFloat
  \ifx\@captype\hb@table
    \par\vspace{6bp}%
    \caption*{表\thetable（续）\hspace{\ccwd}#1}%
    \hb@englishcaption{Table \thetable\space (continued)\hspace{\ccwd}#2}%
  \else
    \caption*{续图\thefigure\hspace{\ccwd}#1}%
    \hb@englishcaption{Figure \thefigure\space (continued)\hspace{\ccwd}#2}\vspace{6bp}%
  \fi
}
\numberwithin{equation}{chapter}
\renewcommand\thefigure{\thechapter.\arabic{figure}}
\renewcommand\thetable{\thechapter.\arabic{table}}

\newcommand\hb@backchapter[2]{%
  \chapter*{#1}\addcontentsline{toc}{chapter}{#2}%
}
\gbtsetup{maxbibnames=0,uppercasefamily=false,bibfinaland=false,
  sentencecasetitle=true,sentencecasejournal=false,sentencecasebooktitle=false,
  emphbooktitle=false,emphjournal=false,bibpunct=half,align=left,
  sort=true,compress=true,mincompress=2,inline=false}
\renewcommand\bibrangedash{-}
\renewcommand\bibname{参考文献}
\renewcommand\bibsection{\hb@backchapter{\bibname}{\bibname}}
\renewcommand\bibfont{\normalfont\songti\hb@five}
\setlength\bibsep{0pt}
\AtBeginDocument{\bibliographystyle{gbt7714-2015-numeric}}

\AddToHook{cmd/appendix/after}{%
  \ctexset{chapter={name={附录,},number=\Alph{chapter}}}%
  \renewcommand\thefigure{\thechapter\arabic{figure}}%
  \renewcommand\thetable{\thechapter\arabic{table}}%
  \renewcommand\theequation{\thechapter\arabic{equation}}%
}
\newlist{hbappendixlist}{enumerate}{1}
\setlist[hbappendixlist]{label={[\thechapter\arabic*]},ref={\thechapter\arabic*},
  widest=99,align=left,leftmargin=*,labelsep=.33em,itemsep=0pt,parsep=0pt,topsep=0pt}
\NewDocumentEnvironment{hebutappendixreferences}{}{%
  \section*{附录参考文献}\hb@five\begin{hbappendixlist}%
}{\end{hbappendixlist}}
\NewDocumentCommand\hebutappendixbibitem{m}{\item\label{hebut.appendixref.#1}}
\NewDocumentCommand\hebutappendixcite{m}{\textsuperscript{[\ref{hebut.appendixref.#1}]}}

\newcounter{hebutpublication}
\NewDocumentEnvironment{hebutpublications}{}{%
  \hb@backchapter{攻读学位期间所取得的相关科研成果}{攻读学位期间所取得的相关科研成果}%
  \setcounter{hebutpublication}{0}\hb@five
}{\par}
\NewDocumentCommand\hebutpublicationcategory{m}{%
  \par\stepcounter{hebutpublication}%
  \noindent{\hb@smallfour\bfseries（\arabic{hebutpublication}）#1\par}\nobreak
}
\NewDocumentEnvironment{hebutacknowledgments}{}{%
  \hb@backchapter{致\hspace{2\ccwd}谢}{致谢}\fangsong\hb@smallfour
}{\par}
\endinput
