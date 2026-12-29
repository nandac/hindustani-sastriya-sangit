#import "../templates/index.typ": idx
#import "../templates/icons.typ": icon
#import "../templates/table-style.typ": header-fill
#import "../templates/colors.typ": ink

// One instrument cut out of the poster, a 1024 x 1280 px image. The crop is
// given in the poster's pixels and scaled to fit a w x h box.
#let picture(x0, y0, x1, y1, w: 27mm, h: 21mm) = {
  let k = calc.min(w / (x1 - x0), h / (y1 - y0))
  box(width: w, height: h, align(center + horizon,
    box(width: (x1 - x0) * k, height: (y1 - y0) * k, clip: true,
      place(top + left, dx: -x0 * k, dy: -y0 * k,
        image("../images/instruments.jpg", width: 1024 * k, height: 1280 * k)))))
}

// Where each instrument sits in the poster
#let pictures = (
  ((357, 246, 514, 392), (519, 244, 674, 392), (678, 240, 790, 392), (798, 270, 975, 390)),
  ((390, 445, 562, 582), (592, 440, 736, 584), (768, 445, 965, 582)),
  ((402, 645, 550, 765), (558, 650, 690, 765), (702, 645, 818, 765), (832, 655, 978, 765)),
  ((398, 832, 512, 946), (535, 850, 668, 946), (690, 830, 828, 946), (845, 835, 978, 946)),
  ((370, 1005, 525, 1124), (528, 1005, 660, 1124), (674, 1022, 836, 1124), (850, 1020, 978, 1124)),
)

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
  columns: (1.15fr, 3fr),
  align: (left + horizon, center + horizon),
  inset: (x: 6pt, y: 7pt),
  fill: (_, y) => if y == 0 { header-fill } else { families.at(y - 1).at(6).lighten(92%) },
  stroke: (_, y) => (bottom: if y == 0 { 0.8pt + ink } else { 1.5pt + white }),
  table.header([*Family*], [*Instruments*]),
  ..families.zip(pictures).map((((name, deva, kind, how, examples, art, color, _), crops)) => (
    [#icon(art, color, size: 2.2em) \
      #text(fill: color, weight: "bold", size: 1.1em)[#name Vādya] \
      #text(lang: "hi", deva) वाद्य \
      #text(fill: color, weight: "bold", kind) \
      #text(size: 0.85em, how)],
    grid(
      columns: (1fr,) * 4,
      row-gutter: 4pt,
      column-gutter: 3pt,
      ..crops.map(c => box(fill: white, radius: 3pt, inset: 2pt, picture(..c, w: 26mm, h: 22mm))),
      ..range(4 - crops.len()).map(_ => []),
      ..examples.map(e => text(size: 0.9em, e)),
    ),
  )).flatten(),
)]

As an aid to memory, each family can be summed up by its action:

#table(
  columns: (1fr,) * families.len(),
  align: center,
  table.header(..families.map(f => text(fill: f.at(6), f.at(0)))),
  ..families.map(f => f.at(7)),
)
