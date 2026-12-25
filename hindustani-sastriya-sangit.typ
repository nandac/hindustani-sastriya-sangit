#import "@preview/bookly:5.3.1": *
#import "templates/chapter-page.typ": chapter-pages
#import "templates/colors.typ": primary
#import "templates/table-style.typ": table-style
#import "templates/cover.typ": cover
#import "templates/index.typ": book-index

#let default-fonts = (
  size: 11pt,
  body: "Noto Serif",
)

#show: bookly.with(
  title: "Hindustānī Śāstrīya Saṅgīt",
  author: "Nandakumar Chandrasekhar",
  theme: classic,
  colors: (primary: primary),
  tufte: false,
  // Electronic PDF: no blank pages to force chapters onto right-hand pages
  // (set open-right to true for double-sided printing)
  config-options: default-config-options + (open-right: false),
  fonts: default-fonts,
  title-page: cover(subtitle: "Hindustani Classical Music"),
)

// 20 mm margins on every page after the cover
#set page(margin: 20mm)

// All headings semibold
#show heading: set text(weight: "semibold")

// Internal links, external links and cross-references in blue
#show link: set text(fill: blue)
#show ref: set text(fill: blue)

// Shared look for every table (accent-coloured header, no borders)
#show: table-style

// Front matter (roman page numbers): dedication, preface, note on transliteration, then contents
#show: front-matter

#include "dedication.typ"
#include "preface.typ"
#include "transliteration-note.typ"

// No dot leaders between entries and page numbers
#set outline.entry(fill: none)
#tableofcontents

// Main matter: each level-1 heading is a chapter
#show: main-matter
#show: chapter-pages

// Only chapters are numbered; sections and subsections are not
#show heading.where(level: 2): set heading(numbering: none)
#show heading.where(level: 3): set heading(numbering: none)

#include "before-we-begin/before-we-begin.typ"
#include "alankar/00-alankar.typ"

// Appendix
#show: appendix
#show: chapter-pages
#show heading.where(level: 2): set heading(numbering: none)
#show heading.where(level: 3): set heading(numbering: none)

#include "pronunciation.typ"
#include "glossary.typ"

#heading(numbering: none)[Index]
#book-index()
