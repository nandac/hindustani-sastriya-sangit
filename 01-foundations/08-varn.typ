#import "../templates/index.typ": idx
#import "../templates/sangit.typ": parse-svar

== Movement of Notes (Varṇ)

The way notes are treated in singing or playing is called _varṇ_#idx("Varṇ"). There are four basic kinds, shown in Table @tab-varn.

// An example written in the book's notation; a comma separates two groups
#let svars(s) = s.split(", ").map(g => g.split(" ").map(n => parse-svar(n)).join(" ")).join[, ]

// A name followed by its Devanāgarī form, kept together on one line
#let named(name, deva) = box[#name #h(0.3em) #text(lang: "hi", deva)]

#figure(
  caption: [The four kinds of varṇ.],
)[#table(
  columns: 3,
  align: left + horizon,
  // Taller rows, so the dot above the upper Sā clears the row line
  inset: (x: 10pt, y: 7.5pt),
  table.header([*Varṇ*], [*Movement*], [*Example*]),
  named[Sthāyī][स्थायी], [A note repeated, with pauses between], svars("S S, R R"),
  named[Ārōhī][आरोही], [Ascending], svars("S R G M"),
  named[Avarōhī][अवरोही], [Descending], svars("#high[S] N D P"),
  named[Sañcārī][संचारी], [A mixture of ascent and descent], svars("S G R M G P"),
)] <tab-varn>

Patterns built from these movements, used to beautify a musical phrase, are called _alaṅkārs_#idx("Alaṅkār").
