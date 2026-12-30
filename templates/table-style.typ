#import "colors.typ": band, ink

// Fill for a table's header row (use it in tables that supply their own row fills).
#let header-fill = band

// Book-wide table style: cream header with small bold brown text over a
// thin brown rule, a fine line under every row, and tables centred on the page unless they ask otherwise. Applied once in the entry file.
#let table-style(doc) = {
  set table(
    stroke: (_, y) => (bottom: if y == 0 { 0.8pt + ink } else { 0.5pt + ink.lighten(65%) }),
    inset: 6pt,
    fill: (_, y) => if y == 0 { header-fill },
  )

  show table.cell.where(y: 0): set text(size: 11pt, fill: ink, weight: "bold")
  show table.cell.where(y: 0): set strong(delta: 0)

  // A table that sets `align: left` sits at the left margin instead.
  show table: tbl => align(
    if tbl.at("align", default: auto) == left { left } else { center },
    tbl,
  )

  doc
}
