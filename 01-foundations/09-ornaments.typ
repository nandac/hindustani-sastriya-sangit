#import "../templates/index.typ": idx
#import "../templates/sangit.typ": kan, meend, komal, low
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

== Ornamentation (Alaṅkār)

The _Nāṭyaśāstra_ says that a song without ornament is like a night without the moon, a river without water, a creeper without a flower or a woman without any ornament @bharata_ghosh[ch. 29, v. 75].

A note in Indian music is rarely sung plain. It may be touched, joined to its neighbour by a glide or made to oscillate gently, and these graces give a rāg much of its character. In this sense the word _alaṅkār_, meaning “ornament”, also refers to the decoration of a note, and not only to the note patterns practised in the Alaṅkār chapter.

Hindustani musicians today commonly speak of seven ornaments.#footnote[The names of the fifteen _gamakas_ in the _Saṅgīta Ratnākara_ are not in common use today, though many of the sounds live on in other forms. For further reading, the appendix #link(<gamakas>)[The Fifteen Graces (Gamak)] sets them beside their modern equivalents.] The examples only suggest the shape of each ornament, which is best learnt by listening to a teacher. Not every ornament has a written mark of its own; some are simply written out in notes.

#idx("Kaṇ-svar")#idx("Mīṇḍ")#idx("Āndōlan")#idx("Gamak")#idx("Khaṭkā")#idx("Murkī")#idx("Zamzamā")

// A smooth wave under a note: `height` sets how wide the oscillation is. The
// gap above grows with it, so the wave clears a komal underline
#let wave(note, color, height: 0.25em, weight: 1pt, waves: 6) = context {
  let w = 3.6em.to-absolute()
  let step = w / waves
  stack(spacing: 0.5em + height, box(width: w, align(center, note)), curve(
    stroke: (paint: color, thickness: weight, cap: "round"),
    curve.move((0pt, 0pt)),
    ..range(waves).map(i => curve.quad(
      (step * (i + 0.5), if calc.even(i) { -height } else { height }),
      (step * (i + 1), 0pt),
    )),
  ))
}

// Notes sung quickly in one beat, joined by an arc below. A leading "." marks a
// note of the low octave
#let cluster(notes, color) = context {
  let body = notes.split(" ").map(n => if n.starts-with(".") { low(n.slice(1)) } else { n }).join(h(0.35em))
  let w = measure(body).width
  // A wider gap when there is a low dot for the arc to clear
  stack(spacing: if "." in notes { 0.65em } else { 0.4em }, body, curve(
    stroke: (paint: color, thickness: 1pt, cap: "round"),
    curve.move((0pt, 0pt)), curve.quad((w / 2, 0.8em), (w, 0pt)),
  ))
}

#let big(color, body) = text(size: 1.5em, fill: color.darken(15%), body)

// The example for each ornament, drawn in the book's notation
#let examples = (
  kan: c => big(c, kan[M][P]),
  mind: c => big(c, meend[S #h(1.2em) P]),
  andolan: c => wave(big(c, komal("G")), c, waves: 4, height: 0.4em),
  gamak: c => wave(big(c, [G]), c, height: 0.8em, weight: 2pt),
  khatka: c => big(c, cluster("R S .N S R", c)),
  murki: c => big(c, cluster("G R S .N S", c)),
  zamzama: c => text(fill: c.darken(15%), stack(dir: ltr, spacing: 0.6em,
    ..("S R G M", "G R S .N", "S R G M").map(g => cluster(g, c)))),
)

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
    [Powerful, wide oscillation of the note.], "gamak",
    [Strong vibration, full and heavy]),
  ([Khaṭkā], [खटका], [Forceful cluster], [Fast, sharp turn],
    [A quick, sharp, energetic strike of notes.], "khatka", [Fast, sharp, striking]),
  ([Murkī], [मुरकी], [Soft cluster], [Light, delicate turn],
    [A light, quick, graceful turning of notes.], "murki", [Light, delicate turn]),
  ([Zamzamā], [ज़मज़मा], [Chain of khaṭkās], [Very fast, up and down, like a tān],
    [Many quick khaṭkās in a flowing, running chain.], "zamzama", [Very fast, flowing like a tān]),
)

// How each example is written
#let marks = (
  kan: [Small note above],
  mind: [Curved line over the notes],
  andolan: [Wavy line],
  gamak: [Heavy wavy line],
  khatka: [Written out, or as (S)],
  murki: [Written out, arc below],
  zamzama: [Written out, in arced groups],
)

#figure(
  caption: [The seven ornaments of Hindustani music.],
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
      [#(examples.at(art))(color) \ #text(size: 0.8em, marks.at(art))],
      [#box(image("../images/alankar/" + art + ".png", width: 3.6em, height: 2.4em, fit: "contain")) \ #text(fill: color, feel)],
    )
  }).flatten(),
)] <tab-ornaments>

Of the seven, the kaṇ-svar matters most: a simple song can do without the others, but without its grace notes it loses its character. A mīṇḍ may travel directly between two notes or take a winding path through others. An āndōlan passes through the śrutis around a note, and each rāg has its own notes that are swung in this way. Khaṭkā and murkī are close relatives: the khaṭkā is faster and more forceful, the murkī lighter and more delicate. A zamzamā strings such clusters together, running up and down the scale. Murkī and zamzamā are heard most in semi-classical forms such as _dādrā_, _ṭhumrī_ and _ṭappā_.
