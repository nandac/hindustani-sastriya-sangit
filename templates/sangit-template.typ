#let details(..data) = {
  set text(font: "Noto Sans", size: 9pt)
  align(center, grid(
    stroke: none,
    columns: 2,
    column-gutter: 15pt,
    row-gutter: 8pt,
    align: left,
    ..data
  ))
}

// #let gitam_notation(cols: none, ..data) = {
//   set text(font: "Noto Sans")
//   grid(
//     columns: cols,
//     align: center+horizon,
//     row-gutter: 5pt,
//     stroke: none,
//     inset: 5pt,
//     fill: (_, y) => if calc.odd(y) { silver },
//     ..data
//   )
// }

// Octave marks for a note: a dot above for tār saptak (high), a dot below for
// mandra saptak (low). The dot is drawn, not a diacritic, so it stays visible
// and does not depend on the font. Usage: #tar[S], #mandra[N]
#let octave-dot(note, above: true) = context {
  let w = measure(note).width
  box(width: w, {
    note
    place(
      if above { top + center } else { bottom + center },
      dy: if above { -0.52em } else { 0.42em },
      circle(radius: 0.13em, fill: text.fill, stroke: none),
    )
  })
}
#let tar(note) = octave-dot(note, above: true)
#let mandra(note) = octave-dot(note, above: false)

// Single bar between vibhags. Usage: #sbar
#let sbar = [|]

// Closing double bar whose first stroke sits exactly where a single `|` in the
// same column above it does (a plain `||` is centred as a pair, so its first
// stroke lands half a character to the left). Usage: #dbar
#let dbar = context {
  let w = measure[|].width
  box(width: 0pt, place(center + horizon, dx: w / 2, [||]))
}

// `header: false` drops the shaded first row (for notation without a tāla row).
#let svar_notation(cols: none, header: true, inset: (x: 2.5pt, y: 5pt), ..data) = {
  set text(font: "Noto Sans Mono")
  grid(
    columns: cols,
    align: center+horizon,
    row-gutter: 5pt,
    stroke: none,
    inset: inset,
    fill: (_, y) => if header and y == 0 { silver },
    ..data
  )
}

// One shared column width and a common left edge, so the notes of every
// exercise sit in the same columns (widest exercise has 18 cells).
#let note-width = 0.5cm
#let alankar-table(cells, ..data) = block(
  breakable: false, above: 1em, below: 1em, width: 100%,
  layout(size => {
    // Fixed width per note, shrunk only when the row would overflow the page.
    let w = calc.min(note-width, size.width / cells)
    align(left, svar_notation(cols: (w,) * cells, header: false,
      inset: (x: 2.5pt, y: 5pt), ..data))
  }))

#let meaning(..data) = {
  table(
    stroke: none,
    columns: 2,
    column-gutter: 5pt,
    ..data
  )
}

#let sangit(doc) = {
  doc
}
