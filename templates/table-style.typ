#import "colors.typ": primary

// Fill for a table's header row (use it in tables that supply their own row fills).
#let header-fill = primary

// Book-wide table style: accent-coloured header with small white bold text,
// no borders, and tables centred on the page. Applied once in the entry file.
#let table-style(doc) = {
  set table(
    stroke: none,
    inset: 6pt,
    fill: (_, y) => if y == 0 { header-fill },
  )

  show table.cell.where(y: 0): set text(size: 9.5pt, fill: white)
  show table.cell.where(y: 0): set strong(delta: 0)

  show table: tbl => align(center, tbl)

  doc
}
