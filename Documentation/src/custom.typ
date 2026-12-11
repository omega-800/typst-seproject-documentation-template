// File containing the commands and definitions
// that are used throughout this project.

#let authors = (
  (name: "Georgiy Shevoroshkin", email: "georgiy.shevoroshkin@ost.ch"),
)
#let project-name = "XXX"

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


// Uncomment the following to make instructions appear in coloured boxes
// #let instructions = it => block(stroke: green + 2pt, grid(
//   box(fill: green, width: 100%, inset: (y: .5em, x: 1em),
//     text(white)[Instructions]
//   ),
//   box(fill: green.lighten(60%), width: 100%, inset: 1em, it),
// ))

// Uncomment the following to make instructions appear in colour.
// #let instructions = text.with(fill: blue)

// Get a git version description roughly using the idea in
// https://blog.wxm.be/2013/08/20/automated-git-commit-number-in-latex.html
// Note that the file that is included needs to be generated before the document is built.
// Refer to the makefile for further details.
#let git-description = read("gitDescription.tmp")

#let offset-for(part) = {
  query(heading.where(level: 2))
    .filter(h => h.outlined)
    .map(h => counter(heading).at(h.location()).first())
    .filter(p => p < part)
    .len()
}

#let display-numbers(cur) = {
  let part = cur.at(0, default: 0)
  let chsec = cur.at(1, default: 0)
  let sec = cur.at(2, default: 0)
  let sub = cur.at(3, default: 0)
  (
    part: part,
    chapter: offset-for(part) + chsec,
    section: sec,
    subsection: sub,
  )
}

#let display-page = (n, ..) => context {
  let parts = query(heading.where(level: 1, outlined: true))
  let fp = if parts.len() == 0 {
    0
  } else {
    counter(page).at(parts.first().location()).first()
  }
  if n < fp {
    numbering("i", n)
  } else {
    numbering("1", n - fp + 1)
  }
}

#let book(body) = {
  set page(
    paper: "a4",
    margin: (x: 3.25cm, y: 5cm),
    numbering: display-page,
    number-align: center + bottom,
  )

  set text(
    font: "Libertinus Serif",
    size: 11pt,
  )

  set par(
    first-line-indent: 1.5em,
    justify: true,
  )

  set list(indent: 1.5em, marker: (text(1.8em, baseline: .1em)[•], [--]))
  set enum(indent: 1.5em)

  show table: block.with(breakable: false)

  set heading(numbering: "1.1")

  show heading.where(level: 1): it => {
    set text(
      size: 26pt,
      weight: "bold",
      top-edge: 1em,
      bottom-edge: 2em,
    )
    set par(leading: 1.5em)
    if it.outlined {
      context {
        let n = display-numbers(counter(heading).get())
        page[
          #set align(center + horizon)
          #text(24pt)[Part #numbering("I", n.part)]

          #it.body
        ]
      }
    } else {
      block(breakable: false, it.body)
      v(1em)
    }
  }

  show heading.where(level: 2): it => {
    set text(
      size: 26pt,
      weight: "bold",
      top-edge: 1em,
      bottom-edge: 2em,
    )
    set par(leading: 1em)
    if it.outlined {
      context {
        let n = display-numbers(counter(heading).get())
        [
          #pagebreak()
          #text(24pt)[Chapter #numbering("1", n.chapter)] \
          #it.body
          #v(1em)
        ]
      }
    } else {
      block(breakable: false, it.body)
      v(1em)
    }
  }

  show heading.where(level: 3): it => context {
    set text(size: 16pt, weight: "bold")
    let n = display-numbers(counter(heading).get())
    block(above: 1.5em, below: 1em, breakable: false)[
      #numbering("1.1", n.chapter, n.section) #h(1em) #it.body
    ]
  }

  show heading.where(level: 4): it => context {
    set text(size: 12pt, weight: "bold")
    let n = display-numbers(counter(heading).get())
    block(below: 1em, breakable: false)[
      #it.body
    ]
  }

  show outline.entry: it => {
    let lvl = it.element.level
    context {
      let n = display-numbers(counter(heading).at(it.element.location()))
      let num = if lvl == 1 {
        numbering("I", n.part)
      } else if lvl == 2 {
        numbering("1", n.chapter)
      } else if lvl == 3 {
        numbering("1.1", n.chapter, n.section)
      } else {
        numbering("1.1.1", n.chapter, n.section, n.subsection)
      }

      let weight = if lvl <= 2 { "bold" } else { "regular" }
      let pageNum = display-page(
        counter(page).at(it.element.location()).first(),
      )

      let indent = if lvl == 1 or lvl == 2 { 0em } else if (lvl == 3) {
        1.5em
      } else { 3.5em }

      block(
        inset: (left: indent),
        above: if lvl == 1 { 2em } else if lvl == 2 { 1.5em } else { .5em },
        below: if lvl == 1 { 1.5em } else { .5em },
        text(weight: weight)[
          #num #h(1em) #it.element.body #if lvl > 2 {
            box(width: 1fr, repeat(
              [.],
              // justify: true,
              gap: .5em,
            ))
          } else { h(1fr) } #pageNum
        ],
      )
    }
  }

  body
}
