// A vertical timeline: dates on the left, a spine with a dot for each event,
// then its title and description. Each event is (time:, title:, body:).
#import "colors.typ": primary, band, ink

#let timeline(events) = {
  set par(justify: false, first-line-indent: 0pt, leading: 0.8em)
  set text(size: 0.9em) // same size as parallel-timeline
  grid(
    columns: (9.5em, 1fr),
    ..for (i, event) in events.enumerate() {
      let is-last = i == events.len() - 1
      let bottom = if is-last { 0pt } else { 1.4em }
      (
        grid.cell(
          align: right,
          inset: (right: 1.2em, bottom: bottom),
          text(size: 0.85em, weight: "semibold", fill: primary, event.time),
        ),
        grid.cell(
          // Keep an event's dot, title and text on the same page
          breakable: false,
          stroke: if not is-last { (left: 1.2pt + band.darken(15%)) },
          inset: (left: 1.3em, bottom: bottom),
          {
            place(dx: -1.3em - 3.5pt, dy: 0.1em, circle(radius: 3.5pt, fill: primary, stroke: 1pt + white))
            block(below: 0.9em, text(weight: "semibold", fill: ink, event.title))
            event.body
          },
        ),
      )
    },
  )
}

// A shaded note with a coloured bar down its left side
#let callout(body) = block(
  width: 100%,
  fill: band.lighten(50%),
  stroke: (left: 2.5pt + primary),
  inset: 1em,
  above: 1.5em,
  body,
)

// Two timelines side by side, with the dates down the middle. Each row is
// (time:, north:, south:), where north and south are (title:, body:) or omitted.
#let parallel-timeline(rows, north: [], south: []) = {
  set par(justify: false, first-line-indent: 0pt, leading: 0.8em)
  set text(size: 0.9em)
  let line-stroke = 1.2pt + band.darken(15%)
  let dot(dx) = place(dx: dx - 3.5pt, dy: 0.1em, circle(radius: 3.5pt, fill: primary, stroke: 1pt + white))

  let track(event, side) = grid.cell(
    breakable: false,
    stroke: if side == left { (right: line-stroke) } else { (left: line-stroke) },
    inset: if side == left { (right: 1.1em, bottom: 1.4em) } else { (left: 1.1em, bottom: 1.4em) },
    if event != none {
      if side == left { place(right, dot(1.1em + 3.5pt)) } else { dot(-1.1em) }
      block(below: 0.9em, text(weight: "semibold", fill: ink, event.title))
      event.body
    },
  )

  grid(
    columns: (1fr, 6.5em, 1fr),
    grid.header(
      ..(north, [], south).map(name => grid.cell(
        inset: (bottom: 1em),
        align: center,
        text(size: 1.15em, weight: "bold", fill: primary, name),
      )),
    ),
    ..for row in rows {
      (
        track(row.at("north", default: none), left),
        grid.cell(
          align: center,
          inset: (x: 0.4em, bottom: 1.4em),
          text(size: 0.9em, weight: "semibold", fill: primary, row.time),
        ),
        track(row.at("south", default: none), right),
      )
    },
  )
}
