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

#let svar_notation(cols: none, ..data) = {
  set text(font: "Noto Sans")
  grid(
    columns: cols,
    align: center+horizon,
    row-gutter: 5pt,
    stroke: none,
    inset: 5pt,
    fill: (_, y) => if y == 0 { silver },
    ..data
  )
}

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
