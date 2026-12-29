#import "../templates/index.typ": idx
#import "../templates/icons.typ": icon
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink

// Name, Devanāgarī, kind, how the sound is made, examples, icon, colour, verb
#let families = (
  ([Tat], [तत्], [Plucked or struck strings], [Strings are plucked, or struck with small hammers.],
    ([Sitār], [Vīṇā], [Tānpūrā], [Santūr]), "tanpura", rgb("#b4530f"), [plucks]),
  ([Vitat], [वितत], [Bowed strings], [A bow is drawn across the strings.],
    ([Sāraṅgī], [Violin], [Dilrubā]), "bow", rgb("#12636b"), [bows]),
  ([Avanaddh], [अवनद्ध], [Drums], [A stretched skin is struck.],
    ([Tablā], [Mr̥daṅgam], [Pakhāvaj], [Ḍholak]), "drum", rgb("#7b1e2b"), [beats skin]),
  ([Ghan], [घन], [Solid percussion], [A solid body is struck; there is no skin.],
    ([Ghaṭam], [Mañjīrā], [Jal Taraṅg], [Kartāl]), "cymbals", rgb("#9a6412"), [strikes solids]),
  ([Suṣir], [सुषिर], [Wind], [Air is set vibrating by the breath or by bellows.],
    ([Bāṁsurī], [Śahnāī], [Harmonium], [Śaṅkh]), "flute", rgb("#2f3e8f"), [blows air]),
)

== Classification of Instruments

Indian music groups its instruments, or _vādya_#idx("Vādya"), by the way they produce sound. The _Nāṭyaśāstra_ describes four classes: stringed instruments, drums, solid instruments and wind instruments @bharata_ghosh[ch. 28]. Today bowed instruments are often counted separately, giving the five families shown below.

#idx("Tat")#idx("Vitat")#idx("Avanaddh")#idx("Ghan")#idx("Suṣir")
#figure(
  caption: [The five families of instruments.],
)[
#set par(justify: false)
#show table.cell: set block(breakable: false)
#table(
  columns: (1.3fr, 2fr, 1.2fr, auto),
  align: (left + horizon, left + horizon, left + horizon, center + horizon),
  inset: (x: 7pt, y: 9pt),
  fill: (_, y) => if y == 0 { header-fill } else { families.at(y - 1).at(6).lighten(92%) },
  stroke: (_, y) => (bottom: if y == 0 { 0.8pt + ink } else { 1.5pt + white }),
  table.header([*Family*], [*How the sound is made*], [*Examples*], []),
  ..families.map(((name, deva, kind, how, examples, art, color, _)) => (
    [#text(fill: color, weight: "bold", size: 1.1em)[#name Vādya] \ #text(lang: "hi", deva) वाद्य],
    [#text(fill: color, weight: "bold", kind) \ #how],
    examples.join(linebreak()),
    icon(art, color, size: 3em),
  )).flatten(),
)]

As an aid to memory, each family can be summed up by its action:

#table(
  columns: (1fr,) * families.len(),
  align: center,
  table.header(..families.map(f => text(fill: f.at(6), f.at(0)))),
  ..families.map(f => f.at(7)),
)
