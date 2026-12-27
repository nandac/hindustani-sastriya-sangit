// Back-of-book index. Mark a term where it is discussed with #idx("Term");
// book-index() collects the marks and lists each term with linked page numbers.

#let idx(term) = [#metadata(term)<index-entry>]

// Sort and group ignoring diacritics, so that e.g. Ṣaḍja files under S.
#let plain(term) = {
  let s = lower(term)
  for (from, to) in (
    ("ā", "a"), ("ē", "e"), ("ī", "i"), ("ō", "o"), ("ū", "u"),
    ("ḍ", "d"), ("ṅ", "n"), ("ñ", "n"), ("ṇ", "n"), ("ṁ", "m"),
    ("ṛ", "r"), ("\u{0325}", ""), ("ś", "s"), ("ṣ", "s"), ("ṭ", "t"),
  ) { s = s.replace(from, to) }
  s
}

#let book-index() = context {
  // term -> (page label -> location of its first mark on that page)
  let entries = (:)
  for mark in query(<index-entry>) {
    let loc = mark.location()
    let format = loc.page-numbering()
    if format == none { format = "1" }
    let number = numbering(format, ..counter(page).at(loc))
    let pages = entries.at(mark.value, default: (:))
    if number not in pages { pages.insert(number, loc) }
    entries.insert(mark.value, pages)
  }

  set par(first-line-indent: 0pt, justify: false)
  columns(2, gutter: 1cm, {
    let letter = none
    for term in entries.keys().sorted(key: plain) {
      let first = upper(plain(term).first())
      if first != letter {
        letter = first
        block(above: 1.2em, below: 0.8em, sticky: true, text(weight: "bold", first))
      }
      block(above: 0.6em, below: 0.6em)[
        #term#h(0.8em)#entries.at(term).pairs().map(((number, loc)) => link(loc, number)).join(", ")
      ]
    }
  })
}
