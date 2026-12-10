// File containing the commands and definitions
// that are used throughout this project.

// Custom commands

#let todo = it => box(fill: red.transparentize(80%))[
  *TODO:*

  #it
]

// The following command indicates that its content consists of instructions
// Even if it does not do anything, it is still a good idea to keep instructions
// within the `instruction` tag to separate them from the rest of the text. One
// could then typeset them differently, or choose to remove them form the
// document by changing the command definition
#let instructions = it => it

// Uncomment the following command to remove all instructions
// #let instructions = it => []

% Uncomment the following to make instructions appear in coloured boxes
% Note: The changes within `\instruction` are not visible in latexdiff when they are typeset in this way
% \usepackage{tcolorbox}
% \newcommand{\instructions}[1]{
%     \begin{tcolorbox}[sharp corners, colback=green!30, colframe=green!80!blue, title=Instructions]
%         #1
%     \end{tcolorbox}
% }

% Uncomment the following to make instructions appear in colour.
% Note: The changes within `\instructions` are not visible in latexdiff when they are typeset in this way
% \newcommand{\instructions}[1]{ { \color{blue} #1 } }

% Get a git version description roughly using the idea in
% https://blog.wxm.be/2013/08/20/automated-git-commit-number-in-latex.html
% Note that the file that is included needs to be generated before the document is built.
% Refer to the makefile for further details.
\IfFileExists{../gitDescription.tmp}
{\newcommand{\gitDescription}{\input{../gitDescription.tmp}}}
{\newcommand{\gitDescription}{Not available}}

% Note: Importing hyperref must be done towards the end since it
% redefines many macros
%
% Note:
%  The following packages must be imported *before* hyperref:
%
%  The following packages must be imported *after* hyperref:
%    amsrefs, geometry
\usepackage{hyperref}

\usepackage{geometry}

% options for package geometry (influences writable area on page)
% \geometry{a4paper, top=2cm, bottom=2cm}

#let book(body) = {
  set page(
    paper: "a4",
    margin: (inside: 30mm, outside: 25mm, top: 25mm, bottom: 25mm),
  )

  set text(
    font: "Libertinus Serif",
    size: 11pt,
  )

  set par(
    first-line-indent: 1.5em,
    spacing: 0.65em,
  )

  set heading(numbering: "1.1")

  show heading.where(level: 1): it => if it.outlined {
    page[
      #set text(size: 24pt, weight: "bold")
      #set align(center + horizon)
      Part #counter(heading).display()

      #it.body
    ]
  } else { it }
  show heading.where(level: 2): it => if it.outlined {
    [
      #set text(size: 16pt, weight: "bold")
      Chapter #counter(heading).display() \
      #it.body
    ]
  } else { it.body }

  outline()

  body
}
