% SUSTITUTO LOCAL de mjest.cls, solo para previsualizar y medir extension.
% NO es la clase oficial de MJEST (esa se obtiene al abrir la plantilla en Overleaf).
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mjest}[2026/12/04 shim]
\DeclareOption{review}{}
\DeclareOption*{}
\ProcessOptions\relax
\LoadClass[10pt,twocolumn,a4paper]{article}
\RequirePackage[a4paper,top=22mm,bottom=20mm,left=17mm,right=17mm,columnsep=6mm,headsep=6mm]{geometry}
\RequirePackage{newtxtext,newtxmath}
\RequirePackage{etoolbox,graphicx,amsmath,booktabs,siunitx,threeparttable,multirow,subcaption,algorithm,algpseudocode,lastpage,url}
\RequirePackage[table]{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[font=small,labelfont=bf]{caption}
\RequirePackage{titlesec}
\definecolor{mjblue}{RGB}{20,50,100}
\titleformat{\section}{\sffamily\bfseries\large\color{mjblue}}{\thesection.}{0.5em}{}
\titleformat{\subsection}{\sffamily\bfseries\normalsize\color{mjblue}}{\thesubsection.}{0.5em}{}
\titlespacing*{\section}{0pt}{1.6ex plus .5ex}{0.8ex}
\titlespacing*{\subsection}{0pt}{1.2ex plus .4ex}{0.5ex}
\makeatletter
\newcommand\articletype[1]{\def\mj@type{#1}}
\newcommand\volume[1]{\def\mj@vol{#1}}\newcommand\issue[1]{\def\mj@iss{#1}}
\newcommand\pubyear[1]{\def\mj@year{#1}}\newcommand\pages[1]{\def\mj@pages{#1}}
\newcommand\doi[1]{\def\mj@doi{#1}}\newcommand\issn[1]{\def\mj@issn{#1}}
\newcommand\manuscriptid[1]{}\newcommand\received[1]{\def\mj@rec{#1}}
\newcommand\revised[1]{\def\mj@rev{#1}}\newcommand\accepted[1]{\def\mj@acc{#1}}
\newcommand\published[1]{\def\mj@pub{#1}}
\newcommand\shorttitle[1]{\def\mj@st{#1}}\newcommand\shortauthors[1]{\def\mj@sa{#1}}
\def\mj@authors{}\def\mj@affs{}
\newcommand\addauthor[3][]{\ifx\mj@authors\@empty\else\g@addto@macro\mj@authors{, }\fi\g@addto@macro\mj@authors{#2\textsuperscript{#1}}}
\newcommand\addaffiliation[2]{\g@addto@macro\mj@affs{\textsuperscript{#1}#2\par}}
\newcommand\corresponding[1]{\def\mj@corr{#1}}
\newcommand\keywords[1]{\def\mj@kw{#1}}
\newsavebox\mj@absbox
\renewenvironment{abstract}{\begin{lrbox}{\mj@absbox}\begin{minipage}{\dimexpr\textwidth-4mm}\small\setlength\parindent{0pt}}{\end{minipage}\end{lrbox}\global\setbox\mj@absbox\box\mj@absbox}
\renewcommand\maketitle{\twocolumn[{%
  {\color{mjblue}\rule{\textwidth}{6mm}}\par\vspace{-5mm}
  {\color{white}\sffamily\footnotesize\hspace{2mm}MJEST\hfill\mj@type\hspace{2mm}}\par\vspace{1mm}
  {\sffamily\scriptsize Vol.~\mj@vol, No.~\mj@iss\ (\mj@year), \mj@pages\quad DOI: \mj@doi\hfill ISSN: \mj@issn}\par\vspace{4mm}
  {\sffamily\bfseries\LARGE\raggedright\@title\par}\vspace{3mm}
  {\large\mj@authors\par}\vspace{1.5mm}
  {\footnotesize\mj@affs\textsuperscript{*}Autor de correspondencia: \mj@corr\par}\vspace{1mm}
  {\scriptsize Received: \mj@rec\quad Revised: \mj@rev\quad Accepted: \mj@acc\quad Published: \mj@pub\par}\vspace{2mm}
  \colorbox{gray!10}{\usebox\mj@absbox}\par\vspace{1mm}
  {\small\textbf{Keywords:} \mj@kw\par}\vspace{1mm}
  {\color{mjblue}\rule{\textwidth}{0.4pt}}\vspace{4mm}}]
  \thispagestyle{plain}}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\sffamily\scriptsize\mj@sa}\fancyhead[R]{\sffamily\scriptsize\mj@st}
\fancyfoot[R]{\sffamily\scriptsize Página \thepage\ de \pageref*{LastPage}}
\renewcommand\headrulewidth{0.3pt}
\newenvironment{nomenclature}{\section*{Nomenclatura}\small\begin{tabular}{@{}ll@{}}}{\end{tabular}}
\newcommand\backmatter{\section*{Declaraciones}\small}
\newcommand\statement[2]{\par\noindent\textbf{#1.} #2\par\smallskip}
\newenvironment{biography}[2]{\par\noindent\textbf{#2} }{\par}
\makeatother
