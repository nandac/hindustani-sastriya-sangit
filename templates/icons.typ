// Small line icons for the ornament tables, drawn on a 24 x 20 grid so that
// no image files are needed. Usage: #icon("drum", colour)
#let icon(name, color, size: 1.8em) = context {
  let u = size.to-absolute() / 24
  let p(x, y) = (x * u, y * u)
  let pen = (paint: color, thickness: 1.5 * u, cap: "round", join: "round")
  let draw(fill: none, ..parts) = place(top + left, curve(stroke: pen, fill: fill, ..parts))
  let move(x, y) = curve.move(p(x, y))
  let line(x, y) = curve.line(p(x, y))
  let quad(cx, cy, x, y) = curve.quad(p(cx, cy), p(x, y))
  let cubic(ax, ay, bx, by, x, y) = curve.cubic(p(ax, ay), p(bx, by), p(x, y))
  let oval(x, y, rx, ry, fill: none) = place(top + left, dx: (x - rx) * u, dy: (y - ry) * u,
    ellipse(width: 2 * rx * u, height: 2 * ry * u, stroke: pen, fill: fill))
  let wave(y, x: 2, step: 5, height: 4) = draw(
    move(x, y),
    ..range(4).map(i => quad(x + step * (i + 0.5), y + if calc.even(i) { -height } else { height },
      x + step * (i + 1), y)),
  )
  let music-note(x, y) = {
    oval(x, y, 2.3, 1.8, fill: color)
    draw(move(x + 2.3, y), line(x + 2.3, y - 11), quad(x + 6, y - 9, x + 5.5, y - 5.5))
  }
  let head(x, y, ..to) = draw(move(..to.pos().slice(0, 2)), line(x, y), line(..to.pos().slice(2)))

  box(width: 24 * u, height: 20 * u, baseline: 25%, {
    if name == "feather" {
      draw(fill: color.lighten(70%), move(6, 15), cubic(6, 6, 14, 1, 21, 2), cubic(21, 10, 15, 16, 6, 15))
      draw(move(3, 19), quad(9, 12, 17, 6))
    } else if name == "glide" {
      wave(7, x: 1, step: 4.5)
      wave(15, x: 1, step: 4.5)
      head(22, 7, 17, 4, 18, 11)
    } else if name == "tanpura" {
      oval(8, 14, 5, 5)
      draw(move(11.5, 10.5), line(20, 2))
      draw(move(17, 1), line(21, 5))
      draw(move(6, 16), line(10, 12))
    } else if name == "drum" {
      draw(fill: color.lighten(70%), move(4, 5), line(4, 15), quad(12, 21, 20, 15), line(20, 5))
      oval(12, 5, 8, 3)
      draw(move(4, 7), line(8, 16), line(12, 8), line(16, 16), line(20, 7))
    } else if name == "bolt" {
      draw(fill: color, move(14, 1), line(6, 11), line(11, 11), line(9, 19), line(18, 8), line(13, 8), curve.close())
    } else if name == "surf" {
      draw(move(2, 16), cubic(3, 4, 14, 1, 17, 7), cubic(19, 12, 12, 13, 12, 9))
      draw(move(6, 17), quad(12, 11, 17, 15), quad(19, 17, 22, 15))
    } else if name == "shake" {
      for x in (6, 12, 18) {
        draw(move(x, 2), quad(x - 3, 5, x, 8), quad(x + 3, 11, x, 14), quad(x - 3, 17, x, 19))
      }
    } else if name == "note" {
      music-note(10, 16)
    } else if name == "notes" {
      for x in (3.5, 10.5, 17.5) { music-note(x, 16) }
    } else if name == "kampita" {
      wave(8, x: 1, step: 4.5)
      music-note(16, 17)
    } else if name == "melt" {
      music-note(4, 16)
      draw(move(9, 8), cubic(14, 6, 13, 18, 21, 8))
      head(21, 7, 17, 8, 21, 12)
    } else if name == "cradle" {
      draw(move(3, 2), line(5, 12))
      draw(move(21, 2), line(19, 12))
      draw(fill: color.lighten(70%), move(3, 12), line(21, 12), quad(18, 19, 12, 19), quad(6, 19, 3, 12))
    } else if name == "zigzag" {
      draw(move(2, 14), line(7, 6), line(12, 14), line(17, 6), line(22, 14))
    } else if name == "spiral" {
      draw(move(12, 10), quad(15, 7, 16, 11), quad(16, 16, 11, 15), quad(6, 13, 8, 8),
        quad(11, 2, 17, 4), quad(23, 8, 19, 15), quad(15, 21, 6, 18))
    } else if name == "rise" {
      music-note(4, 17)
      draw(move(9, 14), quad(17, 13, 20, 3))
      head(20, 2, 16, 4, 22, 7)
    } else if name == "fall" {
      draw(move(12, 2), line(12, 18))
      head(12, 18, 8, 13, 16, 13)
    } else if name == "throat" {
      for (i, h) in (3, 6, 8, 6, 4, 2, 1).enumerate() {
        draw(move(3 + 3 * i, 10 - h), line(3 + 3 * i, 10 + h))
      }
    } else if name == "lips" {
      draw(fill: color.lighten(70%), move(2, 10), quad(7, 3, 12, 7), quad(17, 3, 22, 10), quad(12, 20, 2, 10))
      draw(move(2, 10), quad(12, 12, 22, 10))
    } else if name == "bend" {
      draw(move(8, 2), cubic(17, 3, 16, 10, 14, 17))
      head(14, 18, 11, 14, 18, 14)
    } else if name == "waves" {
      for y in (5, 10, 15) { wave(y) }
    } else if name == "bow" {
      draw(move(2, 17), line(20, 2))
      draw(move(3, 19), quad(17, 14, 22, 3))
      oval(8, 7, 4, 4, fill: color.lighten(70%))
    } else if name == "cymbals" {
      oval(8, 7, 7, 3.5, fill: color.lighten(70%))
      oval(16, 14, 7, 3.5, fill: color.lighten(70%))
      oval(8, 6, 1.5, 0.8, fill: color)
      oval(16, 13, 1.5, 0.8, fill: color)
    } else if name == "flute" {
      draw(fill: color.lighten(70%), move(2, 15), line(19, 2), line(22, 6), line(5, 19), curve.close())
      for (x, y) in ((8, 13.5), (11.5, 11), (15, 8.5)) { oval(x, y, 0.7, 0.7, fill: color) }
    } else {
      panic("unknown icon: " + name)
    }
  })
}
