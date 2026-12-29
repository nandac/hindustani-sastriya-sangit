#import "../templates/index.typ": idx
#import "../templates/sangit.typ": parse-svar, komal, kan, meend, oscillate
#import "../templates/icons.typ": icon
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink

#let maroon = rgb("#7b1e2b")
#let teal = rgb("#12636b")
#let gold = rgb("#b7791f")
#let purple = rgb("#5e2a55")

// One colour for each of today's ornaments
#let hues = (maroon, teal, purple, rgb("#b4530f"), rgb("#1f4e79"), rgb("#b03a5b"), rgb("#3e6b3a"))

// A number in a filled circle
#let badge(n, color) = box(baseline: 30%, circle(radius: 0.8em, fill: color, inset: 0pt,
  align(center + horizon, text(size: 0.85em, weight: "bold", fill: white)[#n])))

// Let these tables run over a page break, without splitting a row
#show figure: set block(breakable: true)
#show table.cell: set block(breakable: false)

== Ornaments of the Notes

A note in Indian music is rarely sung plain. It may be touched, joined to its neighbour by a glide or gently shaken, and these graces give a rāg much of its character. In this sense the word _alaṅkār_, meaning “ornament”, also refers to the decoration of a note, and not only to the note patterns practised in the Alaṅkār chapter.

Hindustani musicians today commonly speak of seven ornaments. The examples only suggest the shape of each one, which is best learnt by listening to a teacher. The older list of fifteen _gamakas_ is given in #link(<gamaka-appendix>)[The Fifteen Gamakas].

#idx("Kaṇ-svar")#idx("Mīṇḍ")#idx("Āndōlan")#idx("Gamak")#idx("Khaṭkā")#idx("Murkī")#idx("Zamzamā")

#let ornaments = (
  ([Kaṇ-svar], [Grace note], [A tiny, quick touch of another note just before the main note.],
    kan[M][P], "feather", [Light, a mere brush]),
  ([Mīṇḍ], [Glide], [A smooth slide from one note to another without a break.],
    meend(parse-svar("S P", note-gap: 1.5em)), "glide", [Smooth, like flowing water]),
  ([Āndōlan], [Slow oscillation], [A soft, slow rocking on a single note, as on the komal Ga of rāg Darbārī.],
    oscillate(komal[G], waves: 2, height: 0.3em), "tanpura", [A gentle, tender swing]),
  ([Gamak], [Heavy oscillation], [A powerful, wide shaking of a note.],
    oscillate([G], waves: 4, height: 0.6em), "drum", [Full and forceful]),
  ([Khaṭkā], [Forceful cluster], [A quick, sharp turn around a note.],
    parse-svar("R~S~#low[N]~S~R"), "bolt", [Fast and striking]),
  ([Murkī], [Soft cluster], [A light, quick and graceful turn of notes.],
    parse-svar("G~R~S~#low[N]~S"), "feather", [Light and delicate]),
  ([Zamzamā], [Chain of khaṭkās], [Many quick khaṭkās running together, up and down, like a tān.],
    stack(spacing: 1.1em,
      parse-svar("S~R~G~M+G~R~S~#low[N]", note-gap: 0.4em),
      parse-svar("S~R~G~M")), "surf", [Very fast and flowing]),
)

#figure(
  caption: [Seven ornaments of Hindustani music.],
)[
#set par(justify: false)
#table(
  columns: (1.25fr, 1.9fr, 1.6fr, 1.45fr),
  align: (left + horizon, left + horizon, center + horizon, center + horizon),
  inset: (x: 6pt, y: 9pt),
  fill: (x, y) => if y == 0 { header-fill } else { hues.at(y - 1).lighten(92%) },
  stroke: (_, y) => (bottom: if y == 0 { 0.8pt + ink } else { 1.5pt + white }),
  table.header([*Ornament*], [*What it is*], [*Example*], [*How it feels*]),
  ..ornaments.enumerate().map(((i, (name, english, meaning, example, art, feel))) => {
    let color = hues.at(i)
    (
      grid(columns: (auto, 1fr), column-gutter: 5pt, align: left + horizon,
        badge(i + 1, color),
        [#text(fill: color, weight: "bold", size: 1.1em, name) \ _#english _]),
      meaning,
      text(size: 1.3em, example),
      [#icon(art, color, size: 2.4em) \ #text(fill: color, feel)],
    )
  }).flatten(),
)]

As an aid to memory, each ornament can be summed up in a single word:

#table(
  columns: (1fr,) * ornaments.len(),
  align: center,
  table.header(..ornaments.enumerate().map(((i, o)) => text(fill: hues.at(i), o.at(0)))),
  ..("touches", "glides", "swings", "shakes", "strikes", "turns", "runs"),
)

== How to Practise

The student should begin by choosing a comfortable pitch for Sā. All the other notes are placed in relation to it, so it helps to sound a drone, such as a tānpūrā#idx("Tānpūrā"), and to keep returning to Sā until it can be found with confidence.

Each exercise should be practised slowly at first. The aim is for every note to be clear and in tune before the speed is increased. The student should sing the names of the notes, and once a pattern is secure, try it on the open vowel _ā_, a practice called _ākār_#idx("Ākār"). A short practice every day is better than a long one now and then.
