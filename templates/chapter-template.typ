// Fill colour of the chapter-number box
#let chapter-color = green

#let chapter_counter = counter(heading.where(level: 1))
#let chapter(chapter_num: none, doc) = {
  // Every chapter title page starts on a new page
  pagebreak(weak: true)
  // No page number on the chapter title page (it is still counted)
  set page(numbering: none)

  set text(
    font: "Noto Serif",
    size: 36pt
  )

  let num = rect(
    align(center + horizon)[#chapter_num],
    fill: chapter-color,
    radius: (left: 5pt, right: 5pt),
    width: 70pt,
    height: 70pt,
    stroke: black
  )

  // Number box and heading are stacked together, centred on the page
  show heading.where(level: 1): h1 => {
    set align(center)
    set text(size: 36pt, weight: "regular")
    // Sit slightly above the middle of the page (optical centre)
    v(-40pt)
    align(horizon, block(width: 85%, stack(dir: ttb, spacing: 0.8em, num, h1)))
  }

  doc
}
