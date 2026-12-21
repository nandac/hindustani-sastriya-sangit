#let pronunciation(doc) = {
  set table(
    stroke: none,
    columns: 4,
    align: (x, _) => if x > 5 { left } else { center },
    column-gutter: 1pt,
    row-gutter: 2pt,
  )

  show table: tbl => {
    align(center, [#tbl])
  }

  doc
}
