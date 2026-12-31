#import "templates/index.typ": idx
#import "templates/table-style.typ": header-fill

#let maroon = rgb("#7b1e2b")
#let teal = rgb("#12636b")
#let gold = rgb("#b7791f")
#let purple = rgb("#5e2a55")

// Let these tables run over a page break, without splitting a row
#show figure: set block(breakable: true)
#show table.cell: set block(breakable: false)

= The Fifteen Graces (Gamak) <gamakas>

_Gamak_#idx("Gamak") has no exact English equivalent, so this book calls them “graces”: the small touches, such as an oscillation, a slide or a gentle bend, that add beauty and expression to a note. Śārṅgadēva's _Saṅgīta Ratnākara_ describes fifteen _gamakas_, or ways of gracing a note, @sharngadeva_shringy[ch. 3]. The word therefore had a wider meaning then than it often has today, when Gamak usually names just one ornament, the heavy oscillation. The table below sets each of the fifteen beside its closest modern equivalent, though these matches can only be approximate, since we cannot hear how the old descriptions sounded.

#figure(
  caption: [The fifteen gamakas of the _Saṅgīta Ratnākara_ and their closest modern equivalents.],
)[
#set par(justify: false)
#table(
  columns: (auto, 1fr, auto, auto),
  align: (left + horizon, left + horizon, left + horizon, center + horizon),
  inset: (x: 10pt, y: 3.5pt),
  fill: (_, y) => if y == 0 { header-fill } else if calc.even(y) { rgb("#fdf3e3") } else { rgb("#fffaf3") },
  table.header([*Gamaka*], [*Meaning*], [*Modern Equivalent*], [*Symbol*]),
  ..(
    ([Tiripa], [तिरिप], [A quick oscillation], [Fast gamak], "tiripa"),
    ([Sphurita], [स्फुरित], [A small, jerked touch], [Kaṇ-svar], "sphurita"),
    ([Kampita], [कम्पित], [An oscillating note], [Gamak], "kampita"),
    ([Līna], [लीन], [A note that melts into the next], [Slow mīṇḍ], "lina"),
    ([Āndōlita], [आन्दोलित], [A slow swing, like a cradle], [Āndōlan], "andolita"),
    ([Vali], [वलि], [A curving, zigzag movement], [Vakra movement], "vali"),
    ([Tribhinna], [त्रिभिन्न], [Three notes sung quickly], [A kind of khaṭkā], "tribhinna"),
    ([Kurula], [कुरुल], [A curling turn], [Murkī], "kurula"),
    ([Āhata], [आहत], [A note struck from its neighbour], [Kaṇ or khaṭkā], "ahata"),
    ([Ullāsita], [उल्लासित], [A smooth rise], [Ascending mīṇḍ], "ullasita"),
    ([Plāvita], [प्लावित], [A slow, floating descent], [Descending mīṇḍ], "plavita"),
    ([Humphita], [हुम्फित], [A humming push from the chest], [Heavy gamak], "humphita"),
    ([Mudrita], [मुद्रित], [Sung with the mouth closed], [Humming], "mudrita"),
    ([Nāmita], [नामित], [A note gently bent downwards], [Mīṇḍ through śrutis], "namita"),
    ([Miśrita], [मिश्रित], [A mixture of gamakas], [Zamzamā], "misrita"),
  ).map(((name, deva, meaning, today, art)) => (
    [#text(fill: maroon, weight: "bold", name) #h(0.4em) #text(lang: "hi", deva)], meaning, today, image("images/gamaka/" + art + ".png", width: 3.6em, height: 1.5em, fit: "contain"),
  )).flatten(),
)]
