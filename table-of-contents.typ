#set heading(numbering: "1")
#show outline.entry.where(
  level: 1
): h1 => {
  v(12pt, weak: true)
  strong(h1)
}

#show outline.entry.where(
  level: 2
): h2 => {
  h2
}

#set outline.entry(fill: none)
#outline(
  title: text(size: 25pt, weight: "regular")[Contents],
  indent: 2em,
  depth: 3,
)
