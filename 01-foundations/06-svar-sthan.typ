#import "../templates/index.typ": idx
#import "../templates/tree.typ": tree
#import "../templates/table-style.typ": header-fill
#import "../templates/sangit.typ": komal, tivra, high

== Positioning of Notes (Svar Sthān)

A _svar_, or musical note, is a sound of definite pitch and regular vibration, held long enough to express something and to please the listener. There are seven: Ṣaḍj, R̥ṣabh, Gāndhār, Madhyam, Pañcam, Dhaivat and Niṣād, sung as Sā, Rē, Ga, Ma, Pa, Dha and Ni.

Sā and Pa are _acala_, or fixed: they are at rest and have no other form. The remaining five are _śuddha_, or natural, in their unaltered positions, and become _vikr̥t_#idx("Vikr̥t"), or altered, when moved from them. Rē, Ga, Dha and Ni can be lowered to become _komal_, while Ma alone can be raised to become _tīvra_. This gives twelve notes in all.

#figure(
  kind: image,
  supplement: [Figure],
  caption: [The classification of the notes.],
  alt: "A tree: Svar divides into Śuddha (Rē, Ga, Ma, Dha, Ni), Acala (Sā, Pa) and Vikr̥t. Vikr̥t divides into Komal (Rē, Ga, Dha, Ni) and Tīvra (Ma).",
  block(breakable: false, width: 100%, tree((
    [Svar], [musical note], rgb("#f6c1c7"),
    ([Śuddha], [Rē Ga Ma Dha Ni], rgb("#c6e6bd")),
    ([Acala], [Sā Pa], rgb("#c5d3f5")),
    ([Vikr̥t], [altered], rgb("#dcc9ec"),
      ([Komal], [Rē Ga Dha Ni], rgb("#ffd9a8")),
      ([Tīvra], [Ma], rgb("#f9c2da"))),
  ))),
)

Hindustani music uses a movable tonic system therefore the starting note Sā#idx("Sā (Ṣaḍj)") is based on the pitch of the singer and the remaining 11 semitones (_svar_)#idx("Svar")#idx("Svar Sthān") are positioned relative to this starting note in sequence across an octave (_saptak_)#idx("Saptak").

// Single source of truth for both the table and the diagram below.
#let styles = (
  acala:  (fill: rgb("#e8eaf6"), stroke: rgb("#3f51b5"), label: "Acala (Fixed)", deva: "अचल"),
  suddha: (fill: rgb("#e8f5e9"), stroke: rgb("#388e3c"), label: "Śuddha (Natural)", deva: "शुद्ध"),
  komal:  (fill: rgb("#fff3e0"), stroke: rgb("#f57c00"), label: "Komal (Flat)", deva: "कोमल"),
  tivra:  (fill: rgb("#fce4ec"), stroke: rgb("#c2185b"), label: "Tīvra (Sharp)", deva: "तीव्र"),
)

#let notes = (
  (pos: 1,  name: [Ṣaḍj],   deva: [षड्ज], short: [Sā], deva-short: [सा],  sym: [S], type: "acala"),
  (pos: 2,  name: [R̥ṣabh],   deva: [ऋषभ], short: [Rē], deva-short: [रे],  sym: komal("R"), type: "komal"),
  (pos: 3,  name: [R̥ṣabh],   deva: [ऋषभ], short: [Rē], deva-short: [रे],  sym: [R], type: "suddha"),
  (pos: 4,  name: [Gāndhār], deva: [गान्धार], short: [Ga], deva-short: [ग],  sym: komal("G"), type: "komal"),
  (pos: 5,  name: [Gāndhār], deva: [गान्धार], short: [Ga], deva-short: [ग],  sym: [G], type: "suddha"),
  (pos: 6,  name: [Madhyam], deva: [मध्यम], short: [Ma], deva-short: [म],  sym: [M], type: "suddha"),
  (pos: 7,  name: [Madhyam], deva: [मध्यम], short: [Ma], deva-short: [म],  sym: tivra("M"), type: "tivra"),
  (pos: 8,  name: [Pañcam],  deva: [पंचम], short: [Pa], deva-short: [प],  sym: [P], type: "acala"),
  (pos: 9,  name: [Dhaivat], deva: [धैवत], short: [Dha], deva-short: [ध], sym: komal("D"), type: "komal"),
  (pos: 10, name: [Dhaivat], deva: [धैवत], short: [Dha], deva-short: [ध], sym: [D], type: "suddha"),
  (pos: 11, name: [Niṣād],   deva: [निषाद], short: [Ni], deva-short: [नि],  sym: komal("N"), type: "komal"),
  (pos: 12, name: [Niṣād],   deva: [निषाद], short: [Ni], deva-short: [नि],  sym: [N], type: "suddha"),
)

#idx("Acala")#idx("Śuddha")#idx("Komal")#idx("Tīvra")#idx("R̥ṣabh (Rē)")#idx("Gāndhār (Ga)")#idx("Madhyam (Ma)")#idx("Pañcam (Pa)")#idx("Dhaivat (Dha)")#idx("Niṣād (Ni)")
#figure(
  caption: [The twelve notes (svar) of the octave, with their positions, types and notation symbols.],
)[#table(
  columns: 6,
  inset: (x: 10pt, y: 5pt),
  align: (center, left, center, left, left, center),
  fill: (_, y) => if y == 0 { header-fill } else { styles.at(notes.at(y - 1).type).fill },
  table.header(
    [*Position*],
    [*Name*],
    [*Short Form*],
    [*Type*],
    [*Meaning*],
    [*Notation*],
  ),
  ..notes.map(n => (
    [#n.pos], [#n.name #h(0.4em) #text(lang: "hi", n.deva)], [#n.short #h(0.4em) #text(lang: "hi", n.deva-short)], [#styles.at(n.type).label.split(" (").first() #h(0.4em) #text(lang: "hi", styles.at(n.type).deva)],
    styles.at(n.type).label.split(" (").last().trim(")", at: end), n.sym,
  )).flatten(),
)]

// Ascending Sā..Ni, the upper Sā (Ṡ) at the peak, then back down again.
#let climb = notes + ((pos: 13, name: [Ṣaḍj], short: [Sā], sym: high[S], type: "acala"),) + notes.rev()
#let count = climb.len()
#let bar-base = 20pt
#let bar-step = 7pt

#figure(
  kind: image,
  supplement: [Figure],
  alt: "A bar chart of the octave: bars rise from Sā to the upper Sā and fall back to Sā, one per note, colored by note type: Acala, Komal, Śuddha or Tīvra.",
  caption: [The notes of the octave rising from Sā to the upper Sā and descending again, colored by note type.],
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
          inset: (x: 0.5pt, top: 6pt, bottom: 2pt),  // room for the tick and octave dot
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

== Reading the Notation

Music moves mainly through three _saptaks_, or octaves: the _mandra_ (low), the _madhya_ (middle) and the _tār_ (high).

In the notation, a plain capital letter stands for a śuddha or acala note. A komal note is underlined, as in #komal[R], and the tīvra Ma carries a short vertical mark above it: #tivra[M]. A dot above a note places it in the upper octave#idx("Tār saptak") and a dot below in the lower#idx("Mandra saptak"). A single bar separates sections#idx("Aṅg") of a line, and a double bar marks its end.
