#import "templates/index.typ": idx
#import "templates/icons.typ": icon
#import "templates/table-style.typ": header-fill
#import "templates/colors.typ": ink

#let maroon = rgb("#7b1e2b")
#let teal = rgb("#12636b")
#let gold = rgb("#b7791f")
#let purple = rgb("#5e2a55")

// A number in a filled circle
#let badge(n, color) = box(baseline: 30%, circle(radius: 0.8em, fill: color, inset: 0pt,
  align(center + horizon, text(size: 0.85em, weight: "bold", fill: white)[#n])))

// Let these tables run over a page break, without splitting a row
#show figure: set block(breakable: true)
#show table.cell: set block(breakable: false)

= The Fifteen Gamakas <gamaka-appendix>

Śārṅgadēva's _Saṅgīta Ratnākara_ describes fifteen _gamakas_#idx("Gamaka"), or ways of moving a note @sharngadeva_shringy[ch. 3]. The last column gives the closest term used today. These matches are approximate, since the old descriptions cannot be checked against the sound of the time.

#figure(
  caption: [The fifteen gamakas and their closest modern equivalents.],
)[
#set par(justify: false)
#table(
  columns: (auto, 1.1fr, 2fr, 1.4fr, auto),
  align: (center + horizon, left + horizon, left + horizon, left + horizon, center + horizon),
  inset: (x: 6pt, y: 4pt),
  fill: (_, y) => if y == 0 { header-fill } else if calc.even(y) { rgb("#fdf3e3") } else { rgb("#fffaf3") },
  stroke: (_, y) => (bottom: if y == 0 { 0.8pt + ink } else { 0.5pt + gold.lighten(60%) }),
  table.header([*No.*], [*Gamaka*], [*Meaning*], [*Today's term*], []),
  ..(
    ([Tiripa], [A quick shake], [Fast gamak], "shake"),
    ([Sphurita], [A small, jerked touch], [Kaṇ-svar], "note"),
    ([Kampita], [A shaken note], [Gamak], "kampita"),
    ([Līna], [A note that melts into the next], [Slow mīṇḍ], "melt"),
    ([Āndōlita], [A slow swing, like a cradle], [Āndōlan], "cradle"),
    ([Vali], [A curving, zigzag movement], [Vakra movement], "zigzag"),
    ([Tribhinna], [Three notes sung quickly], [A kind of khaṭkā], "notes"),
    ([Kurula], [A curling turn], [Murkī], "spiral"),
    ([Āhata], [A note struck from its neighbour], [Kaṇ or khaṭkā], "note"),
    ([Ullāsita], [A smooth rise], [Ascending mīṇḍ], "rise"),
    ([Plāvita], [A slow, floating descent], [Descending mīṇḍ], "fall"),
    ([Humphita], [A humming push from the chest], [Heavy gamak], "throat"),
    ([Mudrita], [Sung with the mouth closed], [Humming], "lips"),
    ([Nāmita], [A note gently bent downwards], [Mīṇḍ through śrutis], "bend"),
    ([Miśrita], [A mixture of gamakas], [Zamzamā], "waves"),
  ).enumerate().map(((i, (name, meaning, today, art))) => {
    let color = if calc.even(i) { maroon } else { gold }
    (badge(i + 1, color), text(fill: maroon, weight: "bold", name), meaning, today, icon(art, color))
  }).flatten(),
)]
