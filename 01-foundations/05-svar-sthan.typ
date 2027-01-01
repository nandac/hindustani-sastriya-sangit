#import "../templates/index.typ": idx
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink
#import "../templates/sangit.typ": komal, tivra, high, low

=== Positioning of Notes (Svar Sthān)

A musical note (_svar_#idx("Svar")) is a sound of definite pitch and regular vibration, sustained long enough to carry expression and please the ear. Hindustani music uses seven basic notes, beginning with Sā#idx("Sā (Ṣaḍj)"). Unlike Western music, it fixes no absolute pitch for Sā: each performer chooses a pitch that suits the voice or instrument, and every other note takes its position (_sthān_#idx("Svar Sthān")) relative to it.

Sā and Pa are immovable (_acala_): each has only one position. The other five notes are natural (_śuddha_) in their standard positions and become altered (_vikr̥t_#idx("Vikr̥t")) when shifted: lowered (_komal_) or raised (_tīvra_).

// Keeps the lead-in and its table on one page
#block(breakable: false)[

Music moves mainly across three octaves. In notation, a dot placed below or above a note shows which octave it belongs to, as shown in Table @tab-saptak. A singer feels the low octave in the chest, the middle in the throat and the high in the head.

#figure(
  caption: [The three octaves and their notation.],
)[#table(
  columns: 3,
  align: (left, left, center),
  inset: (x: 10pt, y: 7pt),
  table.header([*Saptak*], [*Mark*], [*Notation*]),
  [_Mandra_#idx("Mandra saptak") #h(0.4em) #text(lang: "hi")[मन्द्र] (low)], [Dot below], [#low[S]],
  [_Madhya_ #h(0.4em) #text(lang: "hi")[मध्य] (middle)], [No dot], [S],
  [_Tār_#idx("Tār saptak") #h(0.4em) #text(lang: "hi")[तार] (high)], [Dot above], [#high[S]],
)] <tab-saptak>
]

Counting both the fixed and the altered notes, each octave (_saptak_#idx("Saptak")) has twelve positions, as set out in Table @tab-twelve-notes.

// Colours and wording for each type of note, shared by the table and the chart
#let styles = (
  acala:  (fill: rgb("#e8eaf6"), stroke: rgb("#3f51b5"), type: "Acala", deva: "अचल", meaning: "Fixed"),
  suddha: (fill: rgb("#e8f5e9"), stroke: rgb("#388e3c"), type: "Śuddha", deva: "शुद्ध", meaning: "Natural"),
  komal:  (fill: rgb("#fff3e0"), stroke: rgb("#f57c00"), type: "Komal", deva: "कोमल", meaning: "Flat"),
  tivra:  (fill: rgb("#fce4ec"), stroke: rgb("#c2185b"), type: "Tīvra", deva: "तीव्र", meaning: "Sharp"),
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
  caption: [The twelve notes of the octave.],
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
    [#n.pos], [#n.name #h(0.4em) #text(lang: "hi", n.deva)], [#n.short #h(0.4em) #text(lang: "hi", n.deva-short)], [#styles.at(n.type).type #h(0.4em) #text(lang: "hi", styles.at(n.type).deva)], styles.at(n.type).meaning, n.sym,
  )).flatten(),
)] <tab-twelve-notes>

// Ascending Sā..Ni, the upper Sā (Ṡ) at the peak, then back down again.
#let climb = notes + ((pos: 13, name: [Ṣaḍj], short: [Sā], sym: high[S], type: "acala"),) + notes.rev()
#let count = climb.len()
#let bar-base = 20pt
#let bar-step = 7pt

#figure(
  kind: image,
  supplement: [Figure],
  alt: "A bar chart of the octave: bars rise from Sā to the upper Sā and fall back to Sā, one per note, coloured by note type: Acala, Komal, Śuddha or Tīvra.",
  caption: [The notes of the octave rising from Sā to the upper Sā and descending again, coloured by note type.],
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
        #text(size: 7.5pt)[#s.type (#s.meaning)]
      ])
    )
  ]
]]

=== Microtones (Śruti)

Between one Sā and the next lie countless pitches. Of these, tradition picks out twenty-two that a trained ear and voice can tell apart, called _śrutis_#idx("Śruti") @bharata_ghosh[ch. 28] @sharngadeva_adyar[ch. 1, sec. 3]. The seven notes are drawn from them: Sā, Ma and Pa have four śrutis each, Rē and Dha three, and Ga and Ni two. The old and the modern schools agree on these numbers, but differ on where the śuddha note sits: the old school places it on the last of its śrutis, and the modern school on the first, as Table @tab-shruti shows. Each note has its own colour there, and the deeper shade marks where the śuddha note falls. The appendix #link(<carnatic-appendix>)[Hindustani and Carnatic Notes] compares the note names of the two traditions.

#let shrutis = (
  ([Tīvrā], "तीव्रा"), ([Kumudvatī], "कुमुद्वती"), ([Mandā], "मन्दा"), ([Chandōvatī], "छन्दोवती"),
  ([Dayāvatī], "दयावती"), ([Rañjanī], "रञ्जनी"), ([Raktikā], "रक्तिका"),
  ([Raudrī], "रौद्री"), ([Krōdhā], "क्रोधा"),
  ([Vajrikā], "वज्रिका"), ([Prasāriṇī], "प्रसारिणी"), ([Prīti], "प्रीति"), ([Mārjanī], "मार्जनी"),
  ([Kṣiti], "क्षिति"), ([Raktā], "रक्ता"), ([Sandīpanī], "सन्दीपनी"), ([Ālāpinī], "आलापिनी"),
  ([Madantī], "मदन्ती"), ([Rōhiṇī], "रोहिणी"), ([Ramyā], "रम्या"),
  ([Ugrā], "उग्रा"), ([Kṣōbhiṇī], "क्षोभिणी"),
)
// The note each group of śrutis belongs to, how many it has, and its colour
#let groups = (
  ([Ṣaḍj], 4, rgb("#3f51b5")), ([R̥ṣabh], 3, rgb("#c2185b")), ([Gāndhār], 2, rgb("#e07000")),
  ([Madhyam], 4, rgb("#388e3c")), ([Pañcam], 4, rgb("#00838f")), ([Dhaivat], 3, rgb("#7b3fa0")),
  ([Niṣād], 2, rgb("#8d5524")),
)

// Each group has its own tint; the cell holding the śuddha note is deeper
#let rows = {
  let n = 0
  for (note, size, hue) in groups {
    let tint = hue.lighten(88%)
    let mark(here) = table.cell(
      fill: if here { hue.lighten(65%) } else { tint },
      if here { text(fill: hue.darken(35%), weight: "bold", note) } else { [] },
    )
    for i in range(size) {
      let (name, deva) = shrutis.at(n)
      n += 1
      (
        table.cell(fill: tint)[#name #h(0.3em) #text(lang: "hi", deva)],
        ..if i == 0 { (table.cell(rowspan: size, fill: tint, text(fill: hue.darken(35%), weight: "bold", note)),) },
        mark(i == size - 1),
        mark(i == 0),
      )
    }
  }
}

#figure(
  caption: [The twenty-two śrutis and the place of each śuddha note.],
)[#table(
  columns: (1fr, auto, auto, auto),
  align: (left + horizon, left + horizon, left + horizon, left + horizon),
  inset: (x: 10pt, y: 4pt),
  table.header(
    table.cell(rowspan: 2)[*Name of śruti*], table.cell(rowspan: 2)[*Note*],
    table.cell(colspan: 2, align: center)[*Place of the śuddha note*],
    // The second header row takes the same look as the first
    ..([Old school], [Modern school]).map(h => table.cell(fill: header-fill, align: center, text(fill: ink, weight: "bold", h))),
  ),
  ..rows,
)] <tab-shruti>

=== Consonance (Saṁvād)

Two notes that blend pleasingly are in _saṁvād_#idx("Saṁvād") @bharata_ghosh[ch. 28]. There are three main kinds, shown in Table @tab-samvad. The fourth and the fifth are of special importance in Hindustani music, and they explain why the saṁvādī of a rāg lies at one of these distances from the vādī.

#figure(
  caption: [The three main kinds of consonance.],
)[#table(
  columns: (auto, auto, 1fr),
  align: left + horizon,
  inset: (x: 10pt, y: 6pt),
  table.header([*Saṁvād*], [*Distance*], [*Pairs of notes*]),
  [Ṣaḍj–Ṣaḍj], [Octave], [S and #high[S], and so for every note],
  [Ṣaḍj–Pañcam], [Fifth], [S P, #komal[R] #komal[D], R D, #komal[G] #komal[N], G N, M #high[S], #tivra[M] #high[#komal[R]], P #high[R]],
  [Ṣaḍj–Madhyam], [Fourth], [S M, #komal[R] #tivra[M], R P, #komal[G] #komal[D], G D, M #komal[N], #tivra[M] N, P #high[S]],
)] <tab-samvad>
