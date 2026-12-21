== Positioning of Notes (Swar Stān)

Indian music in general uses a movable tonic system therefore the starting note _Sa_ is based on the pitch of the singer and the remaining 11 semitones (_swar_) are positioned relative to this starting note in sequence across an octave (_saptak_).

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

#figure(
  caption: [The twelve notes (_swar_) of the octave, with their positions, types and notation symbols.],
)[#table(
  columns: 5,
  align: (center, left, center, left, center),
  inset: 6pt,
  stroke: none,
  fill: (_, y) => if y == 0 { none } else { styles.at(notes.at(y - 1).type).fill },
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

#let count = notes.len()

#figure(
  kind: image,
  supplement: [Figure],
  alt: "Twelve colored boxes rising left to right in steps from Sa to Ni, one per note, colored by note type: Acala, Komal, Śuddha or Tīvra.",
  caption: [The twelve notes arranged in ascending steps from _Sa_, colored by note type.],
)[#block(breakable: false)[
  #align(center)[
    #grid(
      columns: (1fr,) * count,
      column-gutter: 1.5pt,
      row-gutter: 1pt,
      ..notes.enumerate().map(((i, n)) => {
        let s = styles.at(n.type)
        grid.cell(x: i, y: count - 1 - i)[
          #block(
            width: 100%,
            inset: (x: 1.5pt, y: 2pt),
            radius: 2pt,
            fill: s.fill,
            stroke: 0.6pt + s.stroke,
          )[
            #set align(center)
            #set par(leading: 0.25em)
            #text(size: 7.5pt, weight: "bold")[#n.short] \
            #text(size: 6.5pt, fill: luma(90))[#n.pos · #n.sym]
          ]
        ]
      })
    )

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
