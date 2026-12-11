// Template for SE Project software documentation
// (c) Georgiy Shevoroshkin 2026

#import "./custom.typ": authors, book, project-name
#show: book

#set document(
  author: authors.map(a => a.name),
  date: datetime.today(),
  title: project-name,
  description: "SE Project",
)

#include "title-page.typ"
#page[
  #set align(horizon)
  #outline(title: "Contents")
]
#include "instructions.typ"

#context {
  counter(heading).update(0)
}

= Management Summary

#include "./01_management-summary/management-summary.typ"

= Product Documentation

#include "./02_product-documentation/01_requirements.typ"
#include "./02_product-documentation/02_domain-analysis.typ"
#include "./02_product-documentation/03_architecture.typ"
#include "./02_product-documentation/04_quality-measures.typ"

= Project Documentation

== Initial Project Proposal

#include "./03_project-documentation/01_project-proposal.typ"
#include "./03_project-documentation/02_project-plan.typ"
#include "./03_project-documentation/03_time-tracking-report.typ"
#include "./03_project-documentation/04_personal-reports.typ"

= Appendix

#include "./04_appendix/01_meeting-minutes.typ"
#include "./04_appendix/02_ai-usage-declaration.typ"
#include "./04_appendix/03_bibliography.typ"
