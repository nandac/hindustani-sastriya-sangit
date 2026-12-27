// Title page: title and subtitle near the top, an ārōha-avarōha staircase of
// the seven natural notes in the middle, and the author(s) at the bottom, over a full-page gradient built from the accent colour.
#import "@preview/bookly:5.3.1": states
#import "colors.typ": primary
#import "sangit.typ": high

// Ascending (ārōha) then descending (avarōha) natural (śuddha) notes, Sā to upper Sā and back.
#let svar = ("Sā", "Rē", "Ga", "Ma", "Pa", "Dha", "Ni", "Sā")
#let staircase-notes = svar + svar.slice(0, -1).rev()

// One colour per note; the upper Sā and the descending bars reuse their note's colour.
#let svar-colors = (
  Sā: rgb("#ef5350"),
  Rē: rgb("#ff9800"),
  Ga: rgb("#ffd54f"),
  Ma: rgb("#9ccc65"),
  Pa: rgb("#4dd0e1"),
  Dha: rgb("#7986cb"),
  Ni: rgb("#ba68c8"),
)

#let staircase(unit: 0.8cm) = {
  let n = staircase-notes.len()
  // Step height: 1, 2, … 8 up to the upper Sā, then back down to 1.
  let level(i) = calc.min(i, n - 1 - i) + 1
  grid(
    columns: (1fr,) * n,
    column-gutter: 3pt,
    align: bottom + center,
    ..staircase-notes.enumerate().map(((i, note)) => {
      block(
        width: 100%,
        height: unit * level(i),
        radius: (top: 3pt),
        // Light at the top of each bar, deepening towards the base.
        fill: {
          let c = svar-colors.at(note)
          gradient.linear(c.lighten(25%), c.darken(20%), angle: 90deg)
        },
        inset: (top: 7pt),
        // The upper Sā (the peak) carries the dot above that marks the higher octave.
        align(top + center, text(size: 9pt, fill: if note in ("Sā", "Dha", "Ni") { white } else { primary.darken(60%) }, weight: "bold", if i == svar.len() - 1 { [#high[S]ā] } else { note })),
      )
    }),
  )
}

#let gold = rgb("#e9c46a")

// A thin rule that fades out, a diamond, and the mirrored rule.
#let ornament = {
  let rule(from, to) = box(width: 3.2cm, height: 0.8pt, fill: gradient.linear(from, to))
  let faded = gold.transparentize(100%)
  stack(
    dir: ltr,
    spacing: 8pt,
    align(horizon, rule(faded, gold)),
    rotate(45deg, square(size: 6pt, fill: gold)),
    align(horizon, rule(gold, faded)),
  )
}

// Double gold frame, plus a soft glow with faint rings behind the staircase.
#let decoration = {
  let centre-dy = 1.8cm
  place(center + horizon, dy: centre-dy, circle(
    radius: 9.5cm,
    fill: gradient.radial(gold.transparentize(72%), gold.transparentize(100%)),
  ))
  for r in (6.2cm, 7.4cm, 8.6cm) {
    place(center + horizon, dy: centre-dy, circle(radius: r, stroke: 0.5pt + gold.transparentize(82%)))
  }
  place(center + horizon, rect(width: 100% - 1.6cm, height: 100% - 1.6cm, stroke: 1.5pt + gold))
  place(center + horizon, rect(width: 100% - 2cm, height: 100% - 2cm, stroke: 0.5pt + gold.transparentize(40%)))
}

#let cover(subtitle: none, edition: none) = context {
  set page(
    header: none,
    footer: none,
    margin: auto,
    fill: gradient.linear(
      primary.darken(65%),
      primary.darken(25%),
      primary.lighten(10%),
      angle: 110deg,
    ),
    background: decoration,
  )
  set text(fill: white)

  place(top + center, dy: 1.5cm, align(center)[
    #text(size: 36pt, weight: "regular", fill: gold)[#states.title.get()]
    #v(0.4em)
    #ornament
    #if subtitle != none {
      v(0.4em)
      text(size: 15pt, tracking: 3pt, fill: white.darken(8%))[#upper(subtitle)]
    }
  ])

  place(center + horizon, dy: 1.8cm, block(width: 100%, {
    staircase()
    v(5pt, weak: true)
    line(length: 100%, stroke: 1pt + gold)
  }))

  place(bottom + center, dy: -0.4cm, {
    if edition != none {
      text(size: 11pt, tracking: 2pt, fill: gold)[#upper(edition)]
      v(0.6em)
    }
    text(size: 14pt)[#states.author.get()]
  })
}
