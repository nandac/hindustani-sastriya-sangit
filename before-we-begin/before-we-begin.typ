#import "../templates/index.typ": idx
#import "../templates/table-style.typ": header-fill

= Before We Begin

== The Origins of Music

== Positioning of Notes (Swar Stān)

Hindustani music uses a movable tonic system therefore the starting note _Sa_#idx("Sā (Ṣaḍja)") is based on the pitch of the singer and the remaining 11 semitones (_swar_)#idx("Swar")#idx("Swar Stān") are positioned relative to this starting note in sequence across an octave (_saptak_)#idx("Saptak").

// Single source of truth for both the table and the diagram below.
#let styles = (
  acala:  (fill: rgb("#e8eaf6"), stroke: rgb("#3f51b5"), label: "Acala (Fixed)"),
  suddha: (fill: rgb("#e8f5e9"), stroke: rgb("#388e3c"), label: "Śuddha (Natural)"),
  komal:  (fill: rgb("#fff3e0"), stroke: rgb("#f57c00"), label: "Komal (Flat)"),
  tivra:  (fill: rgb("#fce4ec"), stroke: rgb("#c2185b"), label: "Tīvra (Sharp)"),
)

#let notes = (
  (pos: 1,  name: [Ṣaḍja],   short: [Sā],  sym: [S], type: "acala"),
  (pos: 2,  name: [Ṛṣabh],   short: [Re],  sym: [r], type: "komal"),
  (pos: 3,  name: [Ṛṣabh],   short: [Re],  sym: [R], type: "suddha"),
  (pos: 4,  name: [Gāndhār], short: [Ga],  sym: [g], type: "komal"),
  (pos: 5,  name: [Gāndhār], short: [Ga],  sym: [G], type: "suddha"),
  (pos: 6,  name: [Madhyam], short: [Ma],  sym: [m], type: "suddha"),
  (pos: 7,  name: [Madhyam], short: [Ma],  sym: [M], type: "tivra"),
  (pos: 8,  name: [Pañcam],  short: [Pa],  sym: [P], type: "acala"),
  (pos: 9,  name: [Dhaivat], short: [Dha], sym: [d], type: "komal"),
  (pos: 10, name: [Dhaivat], short: [Dha], sym: [D], type: "suddha"),
  (pos: 11, name: [Niṣād],   short: [Ni],  sym: [n], type: "komal"),
  (pos: 12, name: [Niṣād],   short: [Ni],  sym: [N], type: "suddha"),
)

#idx("Acala")#idx("Śuddha")#idx("Komal")#idx("Tīvra")#idx("Ṛṣabh (Re)")#idx("Gāndhār (Ga)")#idx("Madhyam (Ma)")#idx("Pañcam (Pa)")#idx("Dhaivat (Dha)")#idx("Niṣād (Ni)")
#figure(
  caption: [The twelve notes (_swar_) of the octave, with their positions, types and notation symbols.],
)[#table(
  columns: (auto, 1fr, auto, 1fr, auto),
  align: (center, left, center, left, center),
  fill: (_, y) => if y == 0 { header-fill } else { styles.at(notes.at(y - 1).type).fill },
  table.header(
    [*Position*],
    [*Romanized Name*],
    [*Short Form*],
    [*Type of Note*],
    [*Notation Symbol*],
  ),
  ..notes.map(n => (
    [#n.pos], n.name, n.short, [#styles.at(n.type).label], n.sym,
  )).flatten(),
)]

// Ascending Sa..Ni, the upper Sa (Ṡ) at the peak, then back down again.
#let climb = notes + ((pos: 13, name: [Ṣaḍja], short: [Sā], sym: [Ṡ], type: "acala"),) + notes.rev()
#let count = climb.len()
#let bar-base = 20pt
#let bar-step = 7pt

#figure(
  kind: image,
  supplement: [Figure],
  alt: "A bar chart of the octave: bars rise from Sa to the upper Sa and fall back to Sa, one per note, colored by note type: Acala, Komal, Śuddha or Tīvra.",
  caption: [The notes of the octave rising from _Sa_ to the upper _Sa_ and descending again, colored by note type.],
)[#block(breakable: false)[
  #align(center)[
    #stack(spacing: 0pt, grid(
      columns: (1fr,) * count,
      column-gutter: 1.5pt,
      align: bottom + center,
      ..climb.map(n => {
        let s = styles.at(n.type)
        block(
          width: 100%,
          height: bar-base + (n.pos - 1) * bar-step,
          inset: (x: 0.5pt, y: 2pt),
          radius: (top: 2pt),
          fill: s.fill,
          stroke: 0.6pt + s.stroke,
        )[
          #set align(center + top)
          #text(size: 8.5pt, weight: "bold")[#n.sym]
        ]
      })
    ), line(length: 100%, stroke: 0.6pt + luma(120)))

    #v(5pt)

    // Legend
    #stack(
      dir: ltr,
      spacing: 10pt,
      ..styles.values().map(s => box[
        #box(width: 7pt, height: 7pt, radius: 1.5pt, fill: s.fill, stroke: 0.6pt + s.stroke, baseline: 1pt)
        #h(2.5pt)
        #text(size: 7.5pt)[#s.label]
      ])
    )
  ]
]]

#block(breakable: false)[
== What the Names Mean

The seven notes carry old Sanskrit names. The explanations below are the traditional ones; where the origin of a name is uncertain or disputed, the table says so.

#figure(
  caption: [The meanings of the names of the seven notes.],
)[
// No hyphenation or justification: the columns are narrow
#set text(hyphenate: false)
#set par(justify: false)
#table(
  columns: (auto, 1fr, 2.2fr),
  align: left,
  table.header([*Note*], [*Meaning*], [*Explanation*]),
  [Ṣaḍja], [Born of six], [Produced by six organs of speech: the nose, throat, chest, palate, tongue and teeth. It is also explained as the note that gives birth to the other six.],
  [Ṛṣabh], [Bull; also eminent or best], [Said to rise with the force of a bull, or to resemble its bellow.],
  [Gāndhār], [Of Gandhāra, or bearer of fragrance], [Explained as carrying the fragrance of melody or as pleasing the Gandharvas, the celestial musicians. Many historians instead trace it to the ancient region of Gandhāra.],
  [Madhyam], [Middle], [The midpoint of the seven notes, with three below it and three above.],
  [Pañcam], [Fifth], [The fifth note ascending from _Sa_.],
  [Dhaivat], [Relating to wisdom], [Traditionally linked to the wise, who appreciate it. Its original derivation is uncertain.],
  [Niṣād], [Sitting down], [The note in which the others come to rest, ending the cycle before the upper _Sa_. Some also link it to the ancient Niṣāda people.],
)]
]

== Reading the Notation

In the notation, a capital letter stands for a śuddha or acala note and a small letter for a komal note, while the tīvra _Ma_ is written M and the śuddha _Ma_ m. A dot above a note places it in the upper octave#idx("Tār saptak") and a dot below in the lower#idx("Mandra saptak"). A single bar separates sections#idx("Vibhāg") of a line, and a double bar marks its end.

== How to Practise

Begin by choosing a comfortable pitch for _Sa_. All the other notes are placed in relation to it, so it pays to sound a drone, such as a tānpurā#idx("Tānpurā"), and to keep returning to _Sa_ until you can find it with confidence.

Practise each exercise slowly at first. Aim for every note to be clear and in tune before you increase the speed. Sing the names of the notes as you go, and once a pattern is secure, try it on the open vowel _ā_, a practice called _ākār_#idx("Ākār"). A short practice every day will serve you better than a long one now and then.
