#import "colors.typ": band, ink

// Several svars sung in one beat, marked by an arc underneath. `drop` is how far
// below the baseline the arc starts: pass more to clear a low-octave dot.
#let joined(..svar, drop: 0.45em) = box({
  let body = svar.pos().join(h(0.1em))
  context {
    let w = measure(body).width
    body
    place(bottom + left, dy: drop, curve(
      stroke: 0.6pt,
      curve.move((0pt, 0pt)),
      curve.quad((w / 2, 0.45em), (w, 0pt)),
    ))
  }
})

// Komal (Flat) mark: draws a crisp underline right below the baseline
#let komal(note) = underline(offset: 0.16em, stroke: 0.065em, note)

// Tivra (Sharp) mark: draws a centered vertical tick above the ascender
#let tivra(note) = context {
  let tick-h = 0.28em
  let gap = 0.14em
  let rise(edge) = measure(text(top-edge: edge, bottom-edge: "baseline", note)).height
  let baseline = rise(text.top-edge)
  box(width: measure(note).width, {
    note
    place(
      top + center,
      dy: baseline - rise("bounds") - gap - tick-h,
      line(length: tick-h, angle: 90deg, stroke: 0.065em + text.fill),
    )
  })
}

// Self-aware octave-dot: automatically detects `underline` (from `komal`)
// and increases the bottom gap from 0.2em to 0.36em so they never touch.
#let octave-dot(note, above: true) = context {
  let has-underline = type(note) == content and note.func() == underline
  let radius = 0.13em
  let gap = if not above and has-underline { 0.36em } else { 0.2em }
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
#let low-komal(note) = low(komal(note))
#let tivra-ma = tivra("M")

// Parse svar shorthand. Notes are always capitals:
// - `S R G M P D N` are śuddha (and acala) notes
// - `Ṟ G̱ Ḏ Ṉ` (line below) are komal, printed underlined
// - `#tivra[M]` (or `M̍`, `M'`) is tīvra Ma, printed with a tick
// - `#low[..]` and `#high[..]` mark the octave of any of the above, and may
//   wrap `#tivra[..]`. Use square brackets: these are matched as text
// - "G+R" -> G R, "M~P" -> M and P sung in one beat (joined by an arc)
// - `-` holds the beat, printed as an en dash
// Small letters stop the build, so that an old-style `m` cannot slip through.
#let komal-notes = (
  "\u{1E5E}": "R", "R\u{0331}": "R", "R\u{0332}": "R",
  "G\u{0331}": "G", "G\u{0332}": "G", "\u{1E20}": "G",
  "\u{1E0E}": "D", "D\u{0331}": "D", "D\u{0332}": "D",
  "\u{1E48}": "N", "N\u{0331}": "N", "N\u{0332}": "N",
)
#let parse-svar(s, note-gap: 0.15em) = {
  let glyph(ch) = {
    assert(ch not in ("s", "r", "g", "m", "p", "d", "n"), message: "svar: use capitals, not '" + ch + "'")
    if ch in komal-notes { komal(komal-notes.at(ch)) }
    else if ch == "M\u{030D}" or ch == "M'" { tivra("M") }
    // A rest or held beat prints as an en dash, as long as the "~" under it
    else { ch.replace("-", "\u{2013}") }
  }

  // Marks can nest, as in `#high[#tivra[M]]`
  let marks = (low: low, high: high, tivra: tivra)
  let note(n) = {
    let marked = n.match(regex("^#(low|high|tivra)\\[(.+)\\]$"))
    if marked != none {
      let (mark, inner) = marked.captures
      marks.at(mark)(note(inner))
    } else {
      assert(not n.starts-with("#"), message: "svar: write #low[..], #high[..] or #tivra[..], not '" + n + "'")
      glyph(n)
    }
  }

  s.split("+").map(group => {
    let notes = group.split("~").map(note)
    // The arc goes below any low dot, which is lower still under a komal note
    let drop = if not group.contains("#low[") { 0.45em }
      else if komal-notes.keys().any(k => group.contains(k)) { 0.9em }
      else { 0.72em }
    if notes.len() > 1 { joined(..notes, drop: drop) } else { notes.first() }
  }).join(h(note-gap))
}

// The look of sung words, shared by ślōkas and bhajans: warm brown, bold, on a
// cream band
#let lyric-text(body) = text(fill: ink, weight: "bold", body)

// One śloka line: pass words as strings and "_" for a standard phrase pause.
// Each word is one or more "svar/syllable" tokens separated by spaces.
#let shloka-line(word-gap: 14pt, syl-gap: 4pt, phrase-gap: 28pt, ..items) = {
  // Each cell is (gap before it, svar, syllable). The line is one grid so that
  // the band under the words runs unbroken.
  let cells = ()
  let gap = 0pt
  for item in items.pos() {
    if item == "_" {
      gap = phrase-gap
    } else {
      for (i, token) in item.split(" ").filter(t => t != "").enumerate() {
        let parts = token.split("/")
        let before = if i > 0 { syl-gap } else { gap }
        cells.push((before, parse-svar(parts.at(0)), parts.at(1, default: "")))
      }
      gap = word-gap
    }
  }
  let pad(before, body) = grid.cell(inset: (left: before + 1pt, right: 1pt, y: 3pt), body)
  block(breakable: false, above: 1.4em, below: 1.4em, {
    set text(font: "Noto Sans", top-edge: "ascender", bottom-edge: "descender")
    grid(
      columns: cells.len(),
      align: left,
      row-gutter: 3pt,
      fill: (_, y) => if y == 1 { band },
      ..cells.map(((before, svar, _)) => pad(before, svar)),
      ..cells.map(((before, _, word)) => pad(before, lyric-text(word))),
    )
  })
}

// Word-for-word meaning of a verse: one (word, meaning) pair per row, with the
// words in italics.
// Usage: #word-for-word(("tvam", "you"), ("ēva", "alone, truly"))
#let word-for-word(..pairs) = table(
  columns: 2,
  align: left,
  table.header([*Word*], [*Meaning*]),
  ..pairs.pos().map(((word, meaning)) => (emph(word), [#meaning])).flatten(),
)

// Single bar between aṅgs. Usage: #single-bar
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
#let note-width = 0.5cm
#let alankar(notation, width: note-width, header: 0, cycles: ()) = {
  let rows = notation.split("\n")
    .map(row => row.split(" ").filter(t => t != ""))
    .filter(row => row.len() > 0)
  let cells = rows.first().len()
  assert(rows.all(row => row.len() == cells), message: "alankar: rows differ in length")
  let cell(t) = if t == "|" { single-bar } else if t == "||" { double-bar } else { parse-svar(t) }

  block(
    breakable: false, above: 1em, below: 1em, width: 100%,
    layout(size => {
      // Fixed width per note, shrunk only when the row would overflow the page.
      let fill = size.width / cells
      let w = if width == auto { fill } else { calc.min(width, fill) }
      set text(font: "Noto Sans Mono")
      let label(t) = text(fill: ink, weight: "bold", t)
      let cycle-row = cycles.enumerate().map(((i, name)) => (
        grid.cell(colspan: int(cells / cycles.len()) - 1, label(name)),
        label(cell(if i + 1 < cycles.len() { "|" } else { "||" })),
      )).flatten()
      align(left, grid(
        columns: (w,) * cells,
        align: center + horizon,
        row-gutter: 5pt,
        inset: (x: 2.5pt, y: 5pt),
        ..cycle-row,
        ..rows.slice(0, header).flatten().map(t => text(fill: ink, weight: "bold", cell(t))),
        ..if header > 0 { (grid.hline(stroke: 0.6pt + ink),) },
        ..rows.slice(header).flatten().map(cell),
      ))
    }),
  )
}

// Song notation: note rows alternating with the words sung on them, one cell
// per beat, with "|" and "||" as bars in both. A blank line starts a new
// stanza. `head` holds rows such as beat numbers and ṭhekā. In `head` and the
// word rows "+" stands for a space, and "~" means the syllable is held.
#let bhajan(notation, head: "", cycles: ()) = {
  let split-rows(s) = s.split("\n")
    .map(row => row.split(" ").filter(t => t != ""))
    .filter(row => row.len() > 0)
  let head-rows = split-rows(head)
  let stanzas = notation.split(regex("\n[ \t]*\n")).map(split-rows).filter(s => s.len() > 0)
  let first = stanzas.first().first()
  let all-rows = head-rows + stanzas.join()
  assert(all-rows.all(row => row.len() == first.len()), message: "bhajan: rows differ in length")
  assert(stanzas.all(s => calc.even(s.len())), message: "bhajan: each note row needs a word row")

  let is-bar(t) = t in ("|", "||")
  let columns = first.map(t => if is-bar(t) { 0.9em } else { 1fr })
  let bar(t) = if t == "|" { single-bar } else { double-bar }
  let words(t) = if is-bar(t) { bar(t) } else { t.replace("-+", "-\u{a0}").replace("+", " ") }
  // Sung words are warm brown; their bars stay black like those above
  let sung(t) = if is-bar(t) { bar(t) } else { lyric-text(words(t)) }
  let notes(t) = if is-bar(t) { bar(t) } else { parse-svar(t, note-gap: 0.1em) }
  let table(..args) = grid(
    columns: columns,
    align: center + horizon,
    inset: (x: 1pt, y: 3pt),
    ..args,
  )

  set text(font: "Noto Sans", size: 11pt)
  set par(leading: 0.35em, justify: false)

  if head-rows.len() > 0 {
    let label(t) = text(fill: ink, weight: "bold", t)
    // Each cycle name spans the beats and inner bars before its closing bar
    let span = int(first.len() / calc.max(cycles.len(), 1))
    let names = cycles.enumerate().map(((i, name)) => (
      grid.cell(colspan: span - 1, label(name)),
      label(bar(first.at((i + 1) * span - 1))),
    )).flatten()
    block(sticky: true, below: 0.6em, table(
      ..names,
      ..head-rows.flatten().map(t => label(words(t))),
      grid.hline(stroke: 0.6pt + ink),
    ))
  }

  for stanza in stanzas {
    block(breakable: false, above: 1.4em, table(
      row-gutter: stanza.chunks(2).map(_ => (6pt, 7.5pt)).flatten(),
      // A cream band behind each row of words (the odd rows)
      fill: (_, y) => if calc.odd(y) { band },
      ..stanza.chunks(2).map(((n, w)) => n.map(notes) + w.map(sung)).flatten(),
    ))
  }
}

// Ornament marks
// Kaṇ: a small grace note raised before the main note
#let kan(grace, note) = [#super(typographic: false, size: 0.75em, grace)#note]

// Mīṇḍ: an arc over the notes that are glided between
#let meend(body) = context {
  let size = measure(body)
  box(inset: (top: 0.5em), {
    body
    place(top + left, dy: -0.15em, curve(
      stroke: 0.6pt,
      curve.move((0pt, 0pt)),
      curve.quad((size.width / 2, -0.55em), (size.width, 0pt)),
    ))
  })
}

// A note with a wavy line under it for an oscillation. `height` sets how wide
// the shake is drawn.
#let oscillate(note, waves: 3, height: 0.3em) = context {
  let w = 2em.to-absolute()
  let step = w / (waves * 2)
  box(width: w, {
    align(center, note)
    v(-0.5em)
    curve(
      stroke: 0.6pt,
      curve.move((0pt, 0pt)),
      ..range(waves * 2).map(i => curve.quad(
        (step * (i + 0.5), if calc.even(i) { -height } else { height }),
        (step * (i + 1), 0pt),
      )),
    )
  })
}
