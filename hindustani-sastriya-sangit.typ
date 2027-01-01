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
  author: "Śrī Kedar Karat & Nandakumar Chandrasekhar",
  theme: classic,
  colors: (primary: primary),
  tufte: false,
  // Electronic PDF: no blank pages to force chapters onto right-hand pages
  // (set open-right to true for double-sided printing)
  config-options: default-config-options + (open-right: false),
  fonts: default-fonts,
  title-page: cover(
    subtitle: "Hindustani Classical Music",
    edition: "First Edition"
  ),
)

// 20 mm margins on every page after the cover
#set page(margin: 20mm)

// All headings semibold
#show heading: set text(weight: "semibold", hyphenate: false)
// Headings are never justified, which would stretch the gaps between words
#show heading: set par(justify: false)
// More room above level-three headings, much as LaTeX gives a subsubsection.
// The theme sets its own spacing, so the heading is wrapped in an outer block
#show heading.where(level: 3): it => block(above: 1.6em, below: 1.25em, sticky: true, it)

// All mathematics in STIX Two Math
#show math.equation: set text(font: "STIX Two Math", size: 1.1em)

// Captions a little smaller than the text, with a bold "Figure 1.1" or "Table 1.1"
#show figure.caption: set text(size: 9.5pt)
#show figure.caption: it => context {
  strong[#it.supplement #it.counter.display(it.numbering)]
  [: ]
  it.body
}

// Internal links, external links and cross-references in blue
#show link: set text(fill: blue)
#show ref: set text(fill: blue)
#show footnote: set text(fill: blue)

// Shared look for every table (cream header, brown text)
#show: table-style

// Front matter (roman page numbers): dedication, preface, note on transliteration, then contents
#show: front-matter

#include "copyright.typ"
#include "dedication.typ"
#include "preface.typ"
#include "transliteration-note.typ"

// No dot leaders between entries and page numbers
#set outline.entry(fill: none)
#tableofcontents
#listoffigures
#listoftables

// Main matter: each level-1 heading is a chapter
#show: main-matter
#show: chapter-pages

#include "01-foundations/01-foundations.typ"
#include "02-alankar/01-alankar.typ"
#include "03-sloka/01-sloka.typ"
#include "04-bhajan/01-bhajan.typ"

// Appendix
#show: appendix
#show: chapter-pages

#include "notation.typ"
#include "pronunciation.typ"
#include "gamakas.typ"
#include "carnatic-notes.typ"
#include "glossary.typ"

#bibliography("references.bib", full: true, title: [Bibliography], style: "ieee")

#heading(numbering: none)[Index]
#book-index()
