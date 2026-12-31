#import "../templates/index.typ": idx

== Movement of Notes (Varṇ)

The way notes are treated in singing or playing is called _varṇ_#idx("Varṇ"). There are four basic kinds, shown in Table @tab-varn.

// A name followed by its Devanāgarī form, kept together on one line
#let named(name, deva) = box[#name #h(0.3em) #text(lang: "hi", deva)]

#figure(
  caption: [The four kinds of varṇ.],
)[#table(
  columns: 3,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Varṇ*], [*Movement*], [*Example*]),
  named[Sthāyī][स्थायी], [A note repeated, with pauses between], [Sā Sā, Rē Rē],
  named[Ārōhī][आरोही], [Ascending], [Sā Rē Ga Ma],
  named[Avarōhī][अवरोही], [Descending], [Sā Ni Dha Pa],
  named[Sañcārī][संचारी], [A mixture of ascent and descent], [Sā Ga Rē Ma Ga Pa],
)] <tab-varn>

Patterns built from these movements, used to beautify a musical phrase, are called _alaṅkārs_#idx("Alaṅkār").
