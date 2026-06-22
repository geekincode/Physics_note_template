% quantum-notes.cls
% 物理笔记专用文档类
% 版本 1.0
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{physics-notes}[2024/01/01 Quantum Mechanics Notes Class]

% 基于 book 类
\LoadClass[12pt, a4paper, openany]{book}  % 添加openany选项，允许章节从任意页开始

% ========== 包加载 ==========
% 中文支持
\RequirePackage[UTF8]{ctex}

% 数学相关包
\RequirePackage{amsmath, amssymb, amsthm}
\RequirePackage{physics}  % 物理符号专用包
\RequirePackage{braket}   % Dirac符号
\RequirePackage{bm}       % 粗体数学符号

% 图形与颜色
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins, breakable, theorems}

% 页面布局
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{booktabs}
\RequirePackage{array}
% \RequirePackage{tikz}
% \usetikzlibrary{decorations.pathreplacing}

% 单位与超链接
\RequirePackage{siunitx}
\RequirePackage{hyperref}

% ========== 页面设置 ==========
\geometry{
    left=2.5cm,
    right=2.5cm,
    top=2.5cm,
    bottom=2.5cm,
    headheight=15pt
}

% ========== 颜色定义 ==========
\definecolor{qmblue}{RGB}{0, 100, 200}
\definecolor{qmgreen}{RGB}{0, 150, 100}
\definecolor{qmred}{RGB}{200, 50, 50}
\definecolor{qmyellow}{RGB}{255, 200, 0}
\definecolor{qmpurple}{RGB}{150, 0, 200}

% 盒子颜色
\definecolor{theorembg}{RGB}{240, 248, 255}  % 定理背景（浅蓝）
\definecolor{definitionbg}{RGB}{245, 255, 245}  % 定义背景（浅绿）
\definecolor{examplebg}{RGB}{254, 251, 237}  % 示例背景（浅黄）
\definecolor{importantbg}{RGB}{255, 240, 240}  % 重要背景（浅红）

% ========== 标题格式 ==========
% 章节标题
\titleformat{\chapter}[display]
    {\normalfont\huge\bfseries\color{qmblue}}
    {\chaptertitlename\ \thechapter}{20pt}{\Huge}
    
\titleformat{\section}
    {\normalfont\Large\bfseries\color{qmblue}}
    {\thesection}{1em}{}
    
\titleformat{\subsection}
    {\normalfont\large\bfseries\color{qmgreen}}
    {\thesubsection}{1em}{}
    
\titleformat{\subsubsection}
    {\normalfont\normalsize\bfseries\color{qmred}}
    {\thesubsubsection}{1em}{}

% 标题间距
\titlespacing*{\chapter}{0pt}{2ex}{1ex}
\titlespacing*{\section}{0pt}{2ex}{1ex}
\titlespacing*{\subsection}{0pt}{1.5ex}{0.5ex}
\titlespacing*{\subsubsection}{0pt}{1ex}{0.5ex}

% ========== 数学命令 ==========
% 常用符号
% 使用\providecommand代替\newcommand，避免重复定义错误
\providecommand{\diff}{\mathrm{d}}
\providecommand{\ee}{\mathrm{e}}
\providecommand{\ii}{\mathrm{i}}
% 检查\conj是否已定义，如果未定义则定义
\@ifundefined{conj}{\newcommand{\conj}[1]{\overline{#1}}}{}
% 使用\providecommand代替\newcommand，避免重复定义错误
\providecommand{\tr}{\mathrm{tr}}

% 量子力学专用命令
% 检查\expect是否已定义，如果未定义则定义
\@ifundefined{expect}{\newcommand{\expect}[1]{\langle #1 \rangle}}{}
% 检查\matrixel是否已定义，如果未定义则定义
\@ifundefined{matrixel}{\newcommand{\matrixel}[3]{\langle #1 | #2 | #3 \rangle}}{}
% 检查\norm是否已定义，如果未定义则定义
\@ifundefined{norm}{\newcommand{\norm}[1]{\left\| #1 \right\|}}{}
% 检查\abs是否已定义，如果未定义则定义
\@ifundefined{abs}{\newcommand{\abs}[1]{\left| #1 \right|}}{}

% 算符
% 检查是否已定义，如果未定义则定义
\@ifundefined{opH}{\newcommand{\opH}{\hat{H}}}{}
\@ifundefined{opP}{\newcommand{\opP}{\hat{P}}}{}
\@ifundefined{opX}{\newcommand{\opX}{\hat{X}}}{}
\@ifundefined{opL}{\newcommand{\opL}{\hat{L}}}{}
\@ifundefined{opS}{\newcommand{\opS}{\hat{S}}}{}
\@ifundefined{opJ}{\newcommand{\opJ}{\hat{J}}}{}
\@ifundefined{opA}{\newcommand{\opA}{\hat{A}}}{}
\@ifundefined{opB}{\newcommand{\opB}{\hat{B}}}{}

% 特殊态
% 检查是否已定义，如果未定义则定义
\@ifundefined{vacuum}{\newcommand{\vacuum}{\ket{0}}}{}
\@ifundefined{up}{\newcommand{\up}{\ket{\uparrow}}}{}
\@ifundefined{down}{\newcommand{\down}{\ket{\downarrow}}}{}

% ========== 定理环境 ==========
% 定义计数器 - 与章节关联
\newcounter{theorem}[section]
\newcounter{definition}[section]
\newcounter{example}[section]
\newcounter{exercise}[section]
\newcounter{postulate}[section]

% 定理样式
\newtcbtheorem[number within=chapter]{theorem}{定理}
    {%
        enhanced,
        breakable,
        colback=theorembg,
        colframe=qmblue,
        boxrule=1pt,
        arc=4pt,
        fonttitle=\bfseries,
        coltitle=black,
        description font=\mdseries,
        separator sign none,
        before upper={\parindent15pt}
    }{thm}

\newtcbtheorem[number within=chapter]{definition}{定义}
    {%
        enhanced,
        breakable,
        colback=definitionbg,
        colframe=qmgreen,
        boxrule=1pt,
        arc=4pt,
        fonttitle=\bfseries,
        coltitle=black,
        description font=\mdseries,
        separator sign none,
        before upper={\parindent15pt}
    }{def}

\newtcbtheorem[number within=chapter]{example}{示例}
    {%
        enhanced,
        breakable,
        colback=examplebg,
        colframe=qmyellow,
        boxrule=1pt,
        arc=4pt,
        fonttitle=\bfseries,
        coltitle=black,
        description font=\mdseries,
        separator sign none,
        before upper={\parindent15pt}
    }{ex}

\newtcbtheorem[number within=chapter]{postulate}{公理}
    {%
        enhanced,
        breakable,
        colback=importantbg,
        colframe=qmred,
        boxrule=2pt,
        arc=4pt,
        fonttitle=\bfseries\large,
        coltitle=black,
        description font=\mdseries,
        separator sign none,
        before upper={\parindent15pt}
    }{post}

\newtcbtheorem[number within=chapter]{exercise}{练习}
    {%
        enhanced,
        breakable,
        colback=white,
        colframe=qmpurple,
        boxrule=1pt,
        arc=4pt,
        fonttitle=\bfseries,
        coltitle=black,
        description font=\mdseries,
        separator sign none,
        before upper={\parindent15pt}
    }{exer}

% ========== 列表设置 ==========
\setlist[enumerate,1]{label=(\arabic*), leftmargin=*}
\setlist[enumerate,2]{label=\alph*., leftmargin=*}
\setlist[itemize,1]{label=$\bullet$, leftmargin=*}
\setlist[itemize,2]{label=$\circ$, leftmargin=*}

% ========== 页眉页脚 ==========
\pagestyle{fancy}
\fancyhf{}
\fancyhead[RO]{\textcolor{qmblue}{\nouppercase{\rightmark}}}
\fancyhead[LE]{\textcolor{qmblue}{\nouppercase{\leftmark}}}
\fancyfoot[CE]{\thepage}
\fancyfoot[CO]{\thepage}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

% ========== 超链接设置 ==========
\hypersetup{
    colorlinks=true,
    linkcolor=qmblue,
    citecolor=qmgreen,
    urlcolor=qmpurple,
    pdftitle={固体物理学笔记},
    pdfauthor={geekincode}
}

% ========== SI单位设置 ==========
\sisetup{
    inter-unit-product = \ensuremath{{}\cdot{}},
    per-mode = fraction,
    fraction-function = \frac
}

% ========== 自定义环境 ==========
% 重要公式盒子
\newenvironment{importantformula}
    {%
        \begin{tcolorbox}[
            enhanced,
            breakable,
            colback=importantbg,
            colframe=qmpurple,
            boxrule=2pt,
            arc=4pt,
            title=重要公式,
            fonttitle=\bfseries\large,
            coltitle=black,
            drop fuzzy shadow
        ]
    }
    {\end{tcolorbox}}

% 推导过程盒子
\newenvironment{derivation}
    {%
        \begin{tcolorbox}[
            enhanced,
            breakable,
            colback=white,
            colframe=gray!50,
            boxrule=0.5pt,
            arc=2pt,
            leftrule=3mm,
            left=2mm,
            right=2mm,
            top=1mm,
            bottom=1mm,
            overlay={
                \node[rotate=90, anchor=north west, font=\small\bfseries\color{gray!70}] 
                at (frame.north west) {推导};
            }
        ]
    }
    {\end{tcolorbox}}

% 笔记盒子
\newenvironment{note}
    {%
        \begin{tcolorbox}[
            enhanced,
            breakable,
            colback=yellow!5!white,
            colframe=yellow!50!black,
            boxrule=1pt,
            arc=4pt,
            leftrule=3mm,
            left=2mm,
            right=2mm,
            top=1mm,
            bottom=1mm,
            overlay={
                \node[rotate=90, anchor=north west, font=\small\bfseries\color{yellow!70!black}] 
                at (frame.north west) {笔记};
            }
        ]
    }
    {\end{tcolorbox}}

% ========== 标题页命令 ==========
\newcommand{\maketitlepage}[5]{%
    \begin{titlepage}
        \centering
        \vspace*{2cm}
        
        % 标题
        {\Huge \textbf{\textcolor{qmblue}{#1}}} \\[1cm]
        
        % 副标题（可选）
        \ifx&#2&%
        \else
            {\Large \textcolor{qmgreen}{#2}} \\[1cm]
        \fi
        
        % 作者信息
        {\large \textbf{作者：} #3} \\[0.5cm]
        
        % 课程信息
        {\large \textbf{课程：} #4} \\[0.5cm]
        
        % 教师信息
        {\large \textbf{教师：} #5} \\[1cm]
        
        % 日期
        {\large \today} \\[2cm]
        
        % Logo 位置（如需添加logo，取消注释下面两行）
        % \vfill
        % \includegraphics[width=0.2\textwidth]{logo.png}
        
        \vfill
        
        % 底部信息
        \rule{\textwidth}{0.5pt} \\
        % {\small 使用 quantum-notes.cls 文档类排版}
    \end{titlepage}
}

% ========== 目录设置 ==========
\AtBeginDocument{%
    \addtocontents{toc}{\protect\thispagestyle{empty}}
}