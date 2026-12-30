#import "../templates/index.typ": idx
#import "../templates/sangit.typ": kan, meend
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink

#let maroon = rgb("#7b1e2b")
#let teal = rgb("#12636b")
#let gold = rgb("#b7791f")
#let purple = rgb("#5e2a55")

// One colour for each of today's ornaments
#let hues = (maroon, teal, purple, rgb("#b4530f"), rgb("#1f4e79"), rgb("#b03a5b"), rgb("#3e6b3a"))

// Keep the caption with its table, and never split a row
#show figure: set block(breakable: false)
#show table.cell: set block(breakable: false)

== Ornaments of the Notes

A note in Indian music is rarely sung plain. It may be touched, joined to its neighbour by a glide or gently shaken, and these graces give a rāg much of its character. In this sense the word _alaṅkār_, meaning “ornament”, also refers to the decoration of a note, and not only to the note patterns practised in the Alaṅkār chapter.

Hindustani musicians today commonly speak of seven ornaments. The examples only suggest the shape of each ornament, which is best learnt by listening to a teacher. The older list of fifteen _gamakas_ is given in #link(<gamakas>)[The Fifteen Gamakas].

#idx("Kaṇ-svar")#idx("Mīṇḍ")#idx("Āndōlan")#idx("Gamak")#idx("Khaṭkā")#idx("Murkī")#idx("Zamzamā")

// A note over a wavy line, for an oscillation
#let shaken(note) = context {
  let w = 2.4em.to-absolute()
  let step = w / 6
  stack(spacing: 0.5em, box(width: w, align(center, note)), curve(
    stroke: 0.7pt,
    curve.move((0pt, 0pt)),
    ..range(6).map(i => curve.quad(
      (step * (i + 0.5), if calc.even(i) { -0.25em } else { 0.25em }),
      (step * (i + 1), 0pt),
    )),
  ))
}

// Name, Devanāgarī, English name, short and full meaning, picture name, how to sing it
#let ornaments = (
  ([Kaṇ-svar], [कण-स्वर], [Grace note], [Light touch before the main note],
    [A tiny, quick touch that decorates the main note.], "kan", [Light touch, just brush it]),
  ([Mīṇḍ], [मींड], [Glide], [Smooth slide with no break],
    [Sliding from one note to another without a break.], "mind", [Smooth slide, like water flowing]),
  ([Āndōlan], [आंदोलन], [Slow oscillation], [Gentle swing on one note],
    [A soft, slow rocking movement on the same note.], "andolan",
    [Gentle swing, slow and tender]),
  ([Gamak], [गमक], [Heavy oscillation], [Strong vibration, like a drum],
    [Powerful, wide shaking of the note.], "gamak",
    [Strong vibration, full and heavy]),
  ([Khaṭkā], [खटका], [Forceful cluster], [Fast, sharp turn],
    [A quick, sharp, energetic strike of notes.], "khatka", [Fast, sharp, striking]),
  ([Murkī], [मुरकी], [Soft cluster], [Light, delicate turn],
    [A light, quick, graceful turning of notes.], "murki", [Light, delicate turn]),
  ([Zamzamā], [ज़मज़मा], [Chain of khaṭkās], [Very fast, up and down, like a tān],
    [Many quick khaṭkās in a flowing, running chain.], "zamzama", [Very fast, flowing like a tān]),
)

#figure(
  caption: [Seven ornaments of Hindustani music.],
)[
#set par(justify: false)
#table(
  columns: (1.15fr, 1.7fr, 2.1fr, 1.3fr),
  align: (left + horizon, left + horizon, center + horizon, center + horizon),
  inset: (x: 8pt, y: 8pt),
  fill: (x, y) => if y == 0 { header-fill } else { hues.at(y - 1).lighten(92%) },
  table.header([*Ornament*], [*What it is*], [*Example*], [*How to sing it*]),
  ..ornaments.enumerate().map(((i, (name, deva, english, short, meaning, art, feel))) => {
    let color = hues.at(i)
    (
      [#text(fill: color, weight: "bold", size: 1.1em, name) \ #text(lang: "hi", deva) \ _#english _],
      [*#short* \ #text(size: 0.85em, meaning)],
      image("../images/alankar/examples/" + art + ".png"),
      [#box(image("../images/alankar/" + art + ".png", width: 3.6em, height: 2.4em, fit: "contain")) \ #text(fill: color, feel)],
    )
  }).flatten(),
)]

#block(breakable: false)[
#set par(justify: false)
As an aid to memory, each ornament can be summed up by one word, its character and, for the first three, its written mark:

// Each ornament in a word, and the written mark of the first three
#let words = ("touches", "glides", "swings", "shakes", "strikes", "turns", "runs")
#let marks = (
  (kan[Ma][Sa] + [ → Pa], [small note above]),
  (meend[Sa — Pa], [curved line over notes]),
  (shaken[Ga], [wavy line]),
)
// The character shared by each run of ornaments: how many rows it covers
#let characters = ("0": (3, [Slow and soft]), "3": (2, [Strong and heavy]), "5": (2, [Light and sparkling]))

#table(
  columns: 5,
  align: (left + horizon, left + horizon, left + horizon, center + horizon, left + horizon),
  inset: (x: 10pt, y: 6pt),
  // Tinted like the table above; the character cells, which span rows, stay plain
  fill: (x, y) => if y == 0 { header-fill } else if x != 2 { hues.at(y - 1).lighten(92%) },
  table.header([*Ornament*], [*In a word*], [*Character*], table.cell(colspan: 2, align: center)[*Written mark*]),
  ..ornaments.enumerate().map(((i, o)) => {
    let group = characters.at(str(i), default: none)
    (
      text(fill: hues.at(i), weight: "bold", o.at(0)),
      words.at(i),
      ..if group != none { (table.cell(rowspan: group.at(0), group.at(1)),) },
      ..marks.at(i, default: ([–], [])),
    )
  }).flatten(),
)
]
