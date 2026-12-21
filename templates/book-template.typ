#let book(doc) = {
  set page(
    paper: "a4",
    numbering: "1",
    margin: (
      top: 20mm,
      left: 20mm,
      bottom: 20mm,
      right: 20mm,
    )
  )

  set text(
    font: "Noto Serif",
    size: 11pt
  )

  set par(
    leading: 0.75em, // Space between adjacent lines in a paragraph; tuned to the font used
    spacing: 1.5em, // Space between paragraphs
  )

  set strong(delta: 200)

  show heading.where(level: 1): h1 => {
    set block(above: 2em, below: 1.5em)
    set text(weight: "semibold")
    h1
  }

  show heading.where(level: 2): h2 => {
    set block(above: 2em, below: 1.5em)
    set text(weight: "semibold")
    h2
  }

  show heading.where(level: 3): h3 => {
    set block(above: 2em, below: 1.5em)
    set text(weight: "semibold")
    h3
  }

  show link: set text(fill: blue)
  show footnote: set text(blue)

  doc
}
