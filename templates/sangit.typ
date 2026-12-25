// Several swars sung in one beat, marked by an arc underneath.
#let joined(..swar) = box({
  let body = swar.pos().join(h(0.1em))
  context {
    let w = measure(body).width
    body
    place(bottom + left, dy: 0.45em, curve(
      stroke: 0.6pt,
      curve.move((0pt, 0pt)),
      curve.quad((w / 2, 0.45em), (w, 0pt)),
    ))
  }
})

// Octave marks for a note: a dot above for tār saptak (high), a dot below for
// mandra saptak (low). The dot is drawn, not a diacritic, so it stays visible
// and does not depend on the font. It sits the same distance from the letter's
// outline on either side. Usage: #high[S], #low[N]
#let octave-dot(note, above: true) = context {
  let radius = 0.13em
  let gap = 0.2em
  // Distance from the baseline to the given top or bottom edge of the note
  let rise(edge) = measure(text(top-edge: edge, bottom-edge: "baseline", note)).height
  let drop(edge) = measure(text(top-edge: "baseline", bottom-edge: edge, note)).height
  let baseline = rise(text.top-edge)
  box(width: measure(note).width, {
    note
    place(
      top + center,
      dy: if above { baseline - rise("bounds") - gap - 2 * radius } else { baseline + drop("bounds") + gap },
      circle(radius: radius, fill: text.fill, stroke: none),
    )
  })
}
#let high(note) = octave-dot(note, above: true)
#let low(note) = octave-dot(note, above: false)

// Parse swar shorthand: "#low[N]" and "#high[S]" call the octave functions,
// "G+R" -> G R, "m~P" -> m and P sung in one beat (joined by an arc)
#let parse-swar(s, note-gap: 0.15em) = {
  let note(n) = if n.starts-with("#") {
    eval(n, mode: "markup", scope: (low: low, high: high))
  } else {
    n
  }
  s.split("+").map(group => {
    let notes = group.split("~").map(note)
    if notes.len() > 1 { joined(..notes) } else { notes.first() }
  }).join(h(note-gap))
}

// Stack one swar group over its syllable (or empty lyric for bars like "|" / "||")
#let render-syl(token) = {
  let parts = token.split("/")
  let swar = parse-swar(parts.at(0))
  // The hidden placeholder keeps bars level with the swar row
  let lyric = if parts.len() > 1 { parts.at(1) } else { hide[a] }
  box(grid(
    columns: 1,
    align: left,
    row-gutter: 7pt,
    swar,
    lyric,
  ))
}

// Keep syllables of a word together as an unbreakable box
#let render-word(w, syl-gap: 4pt) = {
  box(
    w.split(" ")
      .filter(t => t != "")
      .map(render-syl)
      .join(h(syl-gap))
  )
}

// One śloka line: pass words as strings and "_" for a standard phrase pause
#let shloka-line(word-gap: 14pt, syl-gap: 4pt, phrase-gap: 28pt, ..items) = {
  block(breakable: false, above: 1.4em, below: 1.4em, {
    set text(font: "Noto Sans", top-edge: "ascender", bottom-edge: "descender")
    set par(leading: 1.2em)
    let args = items.pos()
    for (i, item) in args.enumerate() {
      if item == "_" {
        h(phrase-gap)
      } else {
        render-word(item, syl-gap: syl-gap)
        if i + 1 < args.len() and args.at(i + 1) != "_" {
          h(word-gap)
        }
      }
    }
  })
}

// Single bar between vibhags. Usage: #single-bar
#let single-bar = [|]

// Closing double bar whose first stroke sits exactly where a single `|` in the
// same column above it does (a plain `||` is centred as a pair, so its first
// stroke lands half a character to the left). Usage: #double-bar
#let double-bar = context {
  let w = measure[|].width
  box(width: 0pt, place(center + horizon, dx: w / 2, [||]))
}

// Alankar notation: one row per line, cells separated by spaces. "|" and "||"
// are bars, "#high[S]" and "#low[N]" mark the octave.
// One shared column width and a common left edge, so the notes of every
// exercise sit in the same columns.
#let note-width = 0.5cm
#let alankar(notation) = {
  let rows = notation.split("\n")
    .map(row => row.split(" ").filter(t => t != ""))
    .filter(row => row.len() > 0)
  let cells = rows.first().len()
  assert(rows.all(row => row.len() == cells), message: "alankar: rows differ in length")
  let cell(t) = if t == "|" { single-bar } else if t == "||" { double-bar } else { parse-swar(t) }

  block(
    breakable: false, above: 1em, below: 1em, width: 100%,
    layout(size => {
      // Fixed width per note, shrunk only when the row would overflow the page.
      let w = calc.min(note-width, size.width / cells)
      set text(font: "Noto Sans Mono")
      align(left, grid(
        columns: (w,) * cells,
        align: center + horizon,
        row-gutter: 5pt,
        inset: (x: 2.5pt, y: 5pt),
        ..rows.flatten().map(cell),
      ))
    }),
  )
}
