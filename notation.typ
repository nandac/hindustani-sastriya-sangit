#import "templates/index.typ": idx
#import "templates/sangit.typ": parse-svar
// The same drawings as in the table of ornaments, so the two cannot differ
#import "01-foundations/09-ornaments.typ": examples

= How to Read the Notation <notation-appendix>

The exercises and songs in this book write each note as the first letter of its name: S, R, G, M, P, D and N for Sā, Rē, Ga, Ma, Pa, Dha and Ni. Marks above, below and between the letters show how each is sung, as set out in Table @tab-notation. The marks for ornaments are shown in Table @tab-ornament-marks, and the ornaments themselves are described in Table @tab-ornaments.

#idx("Notation")
#figure(
  caption: [The marks used in the notation.],
)[
#set par(justify: false)
#table(
  columns: (auto, 1fr),
  align: (center + horizon, left + horizon),
  inset: (x: 10pt, y: 5pt),
  table.header([*Notation*], [*Meaning*]),
  parse-svar("R"), [A capital letter on its own is a natural (_śuddha_) or fixed (_acala_) note.],
  pad(bottom: 0.2em, parse-svar("Ṟ")), [A line below marks a _komal_ (flat) note.],
  pad(top: 0.35em, parse-svar("M̍")), [A short upright stroke above marks _tīvra_ (sharp) Ma.],
  pad(bottom: 0.35em, parse-svar("#low[N]")), [A dot below places the note in the lower octave (_mandra saptak_).],
  pad(top: 0.35em, parse-svar("#high[S]")), [A dot above places the note in the upper octave (_tār saptak_).],
  parse-svar("G+M"), [Letters written close together are sung in order, within one beat or on one syllable.],
  pad(bottom: 0.5em, parse-svar("M~P")), [An arc below also joins notes that share one beat or syllable.],
  parse-svar("-"), [A dash adds no new note: the note before it is held, or, at the start of a line, there is a pause.],
  [\~], [In the words of a song, the syllable before is held, or there is a pause.],
  [|], [A single bar separates the sections (_vibhāg_ or _aṅg_) of a tāl, or the groups of an exercise.],
  [||], [A double bar marks the end of a line or cycle.],
)] <tab-notation>

#figure(
  caption: [The notation for ornaments.],
)[
#set par(justify: false)
#table(
  columns: (auto, auto, 1fr),
  align: (center + horizon, left + horizon, left + horizon),
  inset: (x: 10pt, y: 5pt),
  table.header([*Notation*], [*Ornament*], [*Description*]),
  ..(
    ("kan", [Kaṇ-svar], [A small raised note before the main note.]),
    ("mind", [Mīṇḍ], [A curved line over the notes that are glided between.]),
    ("andolan", [Āndōlan], [A wavy line under the note.]),
    ("gamak", [Gamak], [A heavy wavy line under the note.]),
    ("khatka", [Khaṭkā], [The notes are written out with an arc below. It may also be shown as the main note in brackets, (S).]),
    ("murki", [Murkī], [The notes are written out with an arc below.]),
    ("zamzama", [Zamzamā], [The notes are written out in groups, each with an arc below.]),
  ).map(((art, name, how)) => (pad(y: 0.15em, scale(72%, reflow: true, examples.at(art)(black))), name, how)).flatten(),
)] <tab-ornament-marks>

In the songs, each column is one beat (_mātrā_). The numbers at the top count the beats, the _bōls_ below them give the pattern played on the tablā, and one complete cycle of the tāl is an _āvartan_. In the ślōkas, the notes are written above the syllables on which they are sung, and no tāl is marked.
