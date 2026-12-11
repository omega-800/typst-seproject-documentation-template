// Top-level .typ file for the standalone project proposal
// (c) Georgiy Shevoroshkin 2026

#import "custom.typ": *

#text(size: 26pt)[Project Proposal]

#v(0.5cm)

Date: #datetime.today().display("[day].[month].[year]") \
Git Version: #git-description

#include "03_project-documentation/01_project-proposal.typ"
