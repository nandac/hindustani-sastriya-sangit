// The `rag` heading block and the details of each rāg it draws.
// Usage: #rag(..bilaval) or #rag(..bilaval, tal: [Dādrā])

#import "sangit.typ": parse-svar

// Heading block for a piece: rāg and optional tāl, then the ascent and descent.
// `aroh` and `avaroh` use the same shorthand as the rest of the notation
// (capitals only; see `parse-svar`), with notes separated by spaces.
#let rag(name: none, aroh: "", avaroh: "", tal: none) = {
  let scale(notes) = notes.split(" ").map(n => parse-svar(n)).join(" ")
  block(breakable: false, sticky: true, grid(
    columns: (1fr, 1fr),
    align: (left, right),
    row-gutter: 8pt + 5pt,
    inset: (x: 2.5pt),
    [*Rāg:* #name], if tal != none [*Tāl:* #tal],
    [*Ārōh:* #scale(aroh)], [*Avarōh:* #scale(avaroh)],
  ))
}

#let bilaval = (
  name: [Bilāval],
  aroh: "S R G M P D N #high[S]",
  avaroh: "#high[S] N D P M G R S",
)

#let yaman-kalyan = (
  name: [Yaman Kalyāṇ],
  aroh: "#low[N] R G #tivra[M] D N #high[S]",
  avaroh: "#high[S] N D P #tivra[M] G R, G M G R S",
)
