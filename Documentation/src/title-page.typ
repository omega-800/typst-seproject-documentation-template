#import "./custom.typ": *

#page(numbering: none, margin: 2.75cm)[
  #align(center + horizon)[
    #box(stroke: 0.6pt, inset: .8em)[
      #text(size: 26pt)[Documentation Template]
    ]

    #text(size: 16pt)[SE Project\ Documentation]

    #text(size: 26pt)[ProjectName]

    Semester: Spring 20XX
    #v(.5cm)
    #image("resources/se-project-logo.png", height: 5cm)
    #v(.5cm)
    Version: XX.XX \
    Date: #datetime.today().display("[day].[month].[year]") \
    Git Version: #git-description
    #v(.5cm)
    #table(
      columns: (auto, auto),
      align: (right, left),
      stroke: none,
      [*Project Team:*], [FirstName LastName],
      [], [FirstName LastName],
      [], [FirstName LastName],
      [], [FirstName LastName],
      [], [FirstName LastName],
      [], [FirstName LastName],
      [], [],
      [*Project Advisor:*], [FirstName LastName],
    )
    #v(1cm)
    School of Computer Science \
    OST Eastern Switzerland University of Applied Sciences
  ]
]
