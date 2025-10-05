\ProvidesClass{si200-mini-review}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% Load document class <article> 
% a4paper -> Use A4 Paper (Default: US Letter)
\LoadClass[a4paper]{article}%

% -------------------------------- %
% Load package <indentfirst> : Indent paragraph after section
\RequirePackage{indentfirst}%

% -------------------------------- %
% Load package <fontspec> : Select font
\RequirePackage{fontspec}

% Use times new roman as main font
\setmainfont{Times New Roman}

% -------------------------------- %
% Load Package <hyperref> : Hyperlinks for ref/cite/toc
% hidelinks -> Hide box of hyperlinks
\PassOptionsToPackage{hidelinks}{hyperref}
\RequirePackage{hyperref}

% Set title and author of PDF
\hypersetup{pdftitle=\@title}
\hypersetup{pdfauthor=\@author}

% -------------------------------- %
% Load Package <geometry> : Set margin of page
\RequirePackage{geometry}

% Set left/right/top/bottom margin of page
\geometry{left=3.18cm,right=3.18cm,top=2.54cm,bottom=2.54cm,footnotesep=0.8cm}

% Set global page style to "plain"
\pagestyle{empty}

% -------------------------------- %
% Load Package <setspace> : Set line stretch
\RequirePackage{setspace}

% Set the stretch to 1.5 to imitate word template
\setstretch{1.5}

% -------------------------------- %
% Load Package <enumitem> : Define enum/item like environment
\RequirePackage{enumitem}

% Define environment enumquestion for question
\newlist{enumquestion}{enumerate}{1}
\setlist[enumquestion]%
{%
    label=\arabic*.,%
    wide,%
    leftmargin=0pt,%
    itemindent=0pt,%
    labelwidth=-10pt,%
    labelsep=10pt,%
    partopsep=0pt,%
}%

% -------------------------------- %
% Command to set student id
\NewDocumentCommand{\studentid}{m}{\NewDocumentCommand{\@studentid}{}{#1}}

% Comamnd \maketitle
\NewCommandCopy{\maketitleold}{\maketitle}
\RenewDocumentCommand{\maketitle}{}%
{{%
    \centering%
    
    Mini Review over \@title%

    Author: \@author, Student ID: \@studentid%
    
    ~\par%
}}%

% Command \makenotice
\NewDocumentCommand{\makenotice}{m}%
{%
    ~\par%

    \noindent For each question, no less than 100 words is preferred.%

    ~\par%

    \noindent Words Count: #1%

    ~\par%
}

% -------------------------------- %
% Use enumquestion to show a signle item
\NewDocumentCommand{\show@question}{mm}%
{%
    \begin{enumquestion}[start=#1]%
        \item #2%
    \end{enumquestion}%
}%

% Environment of each question
\NewDocumentEnvironment{Question}{m+b}%
{%
    \ifnumequal{#1}{1}{\show@question{1}{What is the research problem, and what is the significance of the research?}}{}%
    \ifnumequal{#1}{2}{\show@question{2}{What is state-of-the-art research status of the research problem?}}{}%
    \ifnumequal{#1}{3}{\show@question{3}{Describe the methodology of the paper, and describe the advantage of the proposed method over state-of-the-art.}}{}%
    \ifnumequal{#1}{4}{\show@question{4}{What is the conclusion? On what way can one can possibly improve the performance of the method.}}{}%
    \ifnumequal{#1}{5}{\show@question{5}{What is the inspiration of the paper to your own research, like on writing, on theory development, on experimental design, or on research idea etc.?}}{}%
    
    #2%

    ~\par%
}{}%