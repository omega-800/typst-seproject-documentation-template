#import "../custom.typ": *

#set heading(outlined: false)

*Project name:* XXX

#instructions[
  #set par(first-line-indent: 0pt)
  A short abbreviated name for the proposed project. Should be one word with at
  most 20 characters in UpperCamelCase. Examples: BorrowApp, TimeTracker.
]

==== Team Members

+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))
+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))
+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))
+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))
+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))
+ FirstName LastName (#link("mailto:firstName.lastName@ost.ch", "firstName.lastName@ost.ch"))

==== Availabilities

#table(
  columns: 6,
  align: center,
  stroke: 0.5pt,
  fill: (x, y) => if y == 5 or y == 10 or y == 11 {
    rgb("#EFEFEF")
  },
  [Time slot], [Mon], [Tue], [Wed], [Thu], [Fri],
  [08h00-09h00], [XR], [XR], [XR], [XR], [XR],
  [09h00-10h00], [XR], [XR], [XR], [XR], [XR],
  [10h00-11h00], [XR], [XR], [XR], [XR], [XR],
  [11h00-12h00], [XR], [XR], [XR], [XR], [XR],
  [12h00-13h00], [XR], [XR], [XR], [XR], [XR],
  [13h00-14h00], [XR], [XR], [XR], [XR], [XR],
  [14h00-15h00], [XR], [XR], [XR], [XR], [XR],
  [15h00-16h00], [XR], [XR], [XR], [XR], [XR],
  [16h00-17h00], [XR], [XR], [XR], [XR], [XR],
  [17h00-18h00], [XR], [XR], [XR], [XR], [XR],
  [18h00-19h00], [XR], [XR], [XR], [XR], [XR],
)

#instructions[
  #par(first-line-indent: 0pt)[
    Please mark ALL time slots during which every team member can attend review
    meetings.
  ]

  #table(
    columns: (auto, 1fr),
    align: (center, left),
    stroke: 0.5pt,
    [XO], [Slot available online],
    [XR], [Slot available in Rapperswil],
    [XS], [Slot available in St. Gallen],
    [(XO)], [Slot available online, but not optimal],
    [(XR)], [Slot available in Rapperswil, but not optimal],
    [(XS)], [Slot available in St. Gallen, but not optimal],
    [-], [Slot not available],
  )

  Having a slot available on campus automatically implies that this slot is
  also available online. The more slots that are available, the more likely it
  is that you will get an optimal slot and coach assignment. You are required
  to have a minimum of 5 slots available, with at least 3 of these slots in
  person on campus, during regular working hours (08h-12h, 13h-17h) to be
  eligible to form a team.
]

==== Vision

#instructions[
  #set par(first-line-indent: 0pt)
  A short (1-2 paragraph) description of your project idea: the problem you
  want to solve, for whom, and why you think that this is important.
]

==== Proposed Realisation

#instructions[
  #set par(first-line-indent: 0pt)
  A short (1 paragraph) description of the technologies, languages and
  frameworks that you plan to use to realise your project. Your choices at
  this point are not binding, but need to be plausible.
]
