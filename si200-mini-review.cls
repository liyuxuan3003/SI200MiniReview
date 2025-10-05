\ProvidesClass{si200-mini-review}

% -------------------------------- %
% Load package <etoolbox> : Toolbox for class and package
\RequirePackage{etoolbox}
% Load package <xparse> : New way to define command and environment
\RequirePackage{xparse} 

% Load document class <article> 
% a4paper -> Use A4 Paper (Default: US Letter)
\LoadClass[a4paper]{article}%

% Load package <indentfirst>
% For indent the first paragraph after section
\RequirePackage{indentfirst}%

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

% -------------------------------- %
% Load Package <fancyhdr> : Adjust style of page header and footer
\RequirePackage{fancyhdr}

% Set global page style to "plain"
\pagestyle{plain}
% Clear the header and footer for pagestyle "plain"
\fancypagestyle{plain}{\fancyhf{}}

% -------------------------------- %
% Redefine \maketitle
\NewCommandCopy{\maketitleold}{\maketitle}
\RenewDocumentCommand{\maketitle}{}{Mini review}
