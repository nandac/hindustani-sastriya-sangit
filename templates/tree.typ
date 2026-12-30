// A simple family tree. Each node is (name, gloss, colour, child, child, ...),
// where each child is a node of the same shape.
#import "colors.typ": ink

#let line-stroke = 0.8pt + ink.lighten(40%)

#let tree(node) = {
  let (name, gloss, color, ..children) = node
  let n = children.len()
  let label = box(fill: color, stroke: 0.8pt + color.darken(30%), radius: 4pt, inset: (x: 9pt, y: 6pt), {
    set par(justify: false, leading: 0.5em)
    set align(center)
    set text(fill: black)
    text(weight: "bold", name)
    if gloss != none { linebreak(); text(size: 0.85em, gloss) }
  })
  let drop = line(angle: 90deg, length: 7pt, stroke: line-stroke)
  set align(center)
  stack(
    label,
    ..if n == 1 { (drop, tree(children.first())) },
    ..if n > 1 {
      (
        drop,
        // The crossbar runs from the middle of the first child to that of the last
        block(width: 100%, height: 0pt, place(top + left, dx: 50% / n,
          line(length: 100% - 100% / n, stroke: line-stroke))),
        grid(columns: (1fr,) * n, align: center + top,
          ..children.map(c => stack(drop, tree(c)))),
      )
    },
  )
}
