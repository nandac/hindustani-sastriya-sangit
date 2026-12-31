// A simple family tree. Each node is (name, gloss, colour, child, child, ...),
// where each child is a node of the same shape.
#import "colors.typ": ink

#let line-stroke = 0.8pt + ink.lighten(40%)

#let leaves(node) = {
  let children = node.slice(3)
  if children.len() == 0 { 1 } else { children.map(leaves).sum() }
}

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
        {
          let widths = children.map(leaves)
          let total = widths.sum()
          let first = 50% * widths.first() / total
          let last = 50% * widths.last() / total
          stack(
            block(width: 100%, height: 0pt, place(top + left, dx: first,
              line(length: 100% - first - last, stroke: line-stroke))),
            grid(columns: widths.map(w => w * 1fr), align: center + top,
              ..children.map(c => stack(drop, tree(c)))),
          )
        },
      )
    },
  )
}
