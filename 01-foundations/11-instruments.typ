#import "../templates/index.typ": idx

// Name, Devanāgarī, kind, how the sound is made, colour, picture folder,
// and the instruments as (picture file, name)
#let families = (
  ([Tat], [तत्], [Plucked string instruments], [plucking or striking strings],
    rgb("#b4530f"), "tat",
    (("veena", [Vīṇā]), ("sitar", [Sitār]), ("sarod", [Sarod]), ("santoor", [Santūr]))),
  ([Vitat], [वितत], [Bowed string instruments], [friction of the bow moving on strings],
    rgb("#12636b"), "vitat",
    (("violin", [Violin]), ("dilruba", [Dilrubā]), ("ravanhatta", [Rāvaṇhaṭṭā]), ("sarangi", [Sāraṅgī]))),
  ([Avanaddh], [अवनद्ध], [Membranous instruments], [striking the skin surface],
    rgb("#7b1e2b"), "avanaddh",
    (("ganjira", [Gañjirā]), ("mridangam", [Mr̥daṅgam]), ("pakhawaj", [Pakhāvaj]), ("tabla", [Tablā]))),
  ([Ghan], [घन], [Solid instruments], [striking on the solid surface],
    rgb("#9a6412"), "ghan",
    (("ghatam", [Ghaṭam]), ("morsing", [Morsing]), ("manjira", [Mañjīrā]), ("ghungroo", [Ghuṅgrū]), ("kartal", [Kartāl]))),
  ([Suṣir], [सुषिर], [Wind instruments], [blowing air],
    rgb("#2f3e8f"), "sushir",
    (("pungi", [Pūṅgī / Bīn]), ("bansuri", [Bāṁsurī]), ("harmonium", [Harmonium]), ("shehnai", [Śahnāī]))),
)

// A picture at its size relative to the others, shrunk only if its column is too narrow
#let picture(path) = layout(space => {
  let natural = measure(image(path)).width
  image(path, width: calc.min(natural * 0.27, space.width))
})

#let card(number, (name, deva, kind, how, color, folder, items)) = block(
  width: 100%,
  breakable: false,
  spacing: 5pt,
  radius: 6pt,
  clip: true,
  stroke: 1pt + color,
  fill: color.lighten(93%),
  grid(
    columns: (10mm, 49mm, 1fr),
    rows: 35mm,
    grid.cell(fill: color, align: center + horizon,
      circle(radius: 3.6mm, fill: white, inset: 0pt,
        align(center + horizon, text(weight: "bold", fill: color)[#number]))),
    grid.cell(inset: (x: 7pt), align: left + horizon)[
      #text(size: 13pt, weight: "bold", fill: color)[#name Vādya] \
      #text(size: 9.5pt)[#text(lang: "hi", deva) वाद्य] \
      #text(size: 9pt, weight: "bold")[#kind]
      #v(0.2em)
      #text(size: 8.5pt, style: "italic", fill: luma(80))[Sound produced by #how]
    ],
    grid.cell(inset: (x: 3pt, y: 4pt), grid(
      columns: (1fr,) * items.len(),
      rows: (1fr, auto),
      column-gutter: 3pt,
      row-gutter: 2pt,
      align: center + horizon,
      ..items.map(((file, _)) => picture("../images/instruments/" + folder + "/" + file + ".png")),
      ..items.map(((_, label)) => text(size: 9pt, label)),
    )),
  ),
)


// Start a new page so that the heading, introduction and table stay together
#pagebreak(weak: true)

== Classification of Indian Instruments

Indian music groups its instruments, or _vādya_#idx("Vādya"), by the way they produce sound. The _Nāṭyaśāstra_ describes four classes: stringed instruments, drums, solid instruments and wind instruments @bharata_ghosh[ch. 28]. Today bowed instruments are often counted separately, giving the five families shown in Table~@tab-instruments.

#idx("Tat")#idx("Vitat")#idx("Avanaddh")#idx("Ghan")#idx("Suṣir")
#figure(
  kind: table,
  caption: [The five types of vādya in Bhāratīya Saṅgīt instruments.],
)[
  #set par(justify: false, first-line-indent: 0pt)
  #for (i, family) in families.enumerate() { card(i + 1, family) }
] <tab-instruments>
