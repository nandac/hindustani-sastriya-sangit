#import "../templates/index.typ": idx
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink

// One instrument picture, fitted into a w x h box
#let picture(family, name, w: 19.5mm, h: 17mm) = image(
  "../images/instruments/" + family + "/" + name + ".png", width: w, height: h, fit: "contain")

// The picture files for each family, in the order of the examples below
#let pictures = (
  ("tat", ("sitar", "veena", "tanpura", "santoor")),
  ("vitat", ("sarangi", "violin", "dilruba")),
  ("avanaddh", ("tabla", "mridangam", "pakhawaj", "dholak")),
  ("ghan", ("ghatam", "manjira", "jal-tarang", "kartal")),
  ("sushir", ("bansuri", "shehnai", "harmonium", "shankh")),
)

// Name, Devanāgarī, kind, how the sound is made, examples, colour, verb
#let families = (
  ([Tat], [तत्], [Plucked or struck strings], [Strings are plucked, or struck with small hammers.],
    ([Sitār], [Vīṇā], [Tānpūrā], [Santūr]), rgb("#b4530f"), [plucks]),
  ([Vitat], [वितत], [Bowed strings], [A bow is drawn across the strings.],
    ([Sāraṅgī], [Violin], [Dilrubā]), rgb("#12636b"), [bows]),
  ([Avanaddh], [अवनद्ध], [Drums], [A stretched skin is struck.],
    ([Tablā], [Mr̥daṅgam], [Pakhāvaj], [Ḍholak]), rgb("#7b1e2b"), [beats skin]),
  ([Ghan], [घन], [Solid percussion], [A solid body is struck; there is no skin.],
    ([Ghaṭam], [Mañjīrā], [Jal Taraṅg], [Kartāl]), rgb("#9a6412"), [strikes solids]),
  ([Suṣir], [सुषिर], [Wind], [Air is set vibrating by the breath or by bellows.],
    ([Bāṁsurī], [Śahnāī], [Harmonium], [Śaṅkh]), rgb("#2f3e8f"), [blows air]),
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
  columns: (auto, 1fr, auto),
  align: (left + horizon, left + horizon, center + horizon),
  inset: (x: 6pt, y: 7pt),
  fill: (_, y) => if y == 0 { header-fill } else { families.at(y - 1).at(5).lighten(92%) },
  table.header([*Family*], [*Description*], [*Instruments*]),
  ..families.zip(pictures).map((((name, deva, kind, how, examples, color, _), (folder, files))) => (
    [#text(fill: color, weight: "bold", size: 1.1em)[#name Vādya] \
      #text(lang: "hi", deva) वाद्य],
    [#text(fill: color, weight: "bold", kind) \
      #text(size: 0.9em, how)],
    grid(
      columns: (19.5mm + 4pt,) * 4,
      row-gutter: 4pt,
      column-gutter: 3pt,
      ..files.map(f => box(fill: white, radius: 3pt, inset: 2pt, picture(folder, f))),
      ..range(4 - files.len()).map(_ => []),
      ..examples.map(e => text(size: 0.9em, e)),
    ),
  )).flatten(),
)]

As an aid to memory, each family can be summed up by its action:

#table(
  columns: (1fr,) * families.len(),
  align: center,
  table.header(..families.map(f => text(fill: f.at(5), f.at(0)))),
  ..families.map(f => f.at(6)),
)
