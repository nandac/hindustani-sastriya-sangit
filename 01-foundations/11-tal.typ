#import "../templates/index.typ": idx
#import "../templates/sangit.typ": single-bar, double-bar
#import "../templates/colors.typ": ink

== Rhythm (Tāl)

People have long found rhythm around them: in the beating of the heart, in day and night, in the tides and the seasons. These repeating patterns find their musical form in _tāl_#idx("Tāl"). Just as rāg gives order to melody, tāl gives order to time: it is a cycle of a fixed number of beats, repeated over and over.

#table(
  columns: 2,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Term*], [*Meaning*]),
  [Mātrā#idx("Mātrā")], [One beat.],
  [Sam#idx("Sam")], [The first beat of the cycle.],
  [Vibhāg#idx("Vibhāg") or aṅg#idx("Aṅg")], [A section of the cycle. Tīntāl, for example, has sixteen mātrās in four vibhāgs of four.],
  [Bōl#idx("Bōl")], [The spoken syllables that stand for the strokes of the tablā.],
  [Lay#idx("Lay")], [Tempo. The longer the gap between beats, the slower the lay.],
  [Tālī#idx("Tālī")], [A clap, marking an important beat.],
  [Khālī#idx("Khālī")], [A wave of the hand, marking an unstressed section, often half way through the cycle.],
)

=== Common Tāls

In the patterns below, + marks the sam, ◡ marks the khālī and – marks a further tālī.

// One tāl: its details, then the beats, hand marks and bōls of each vibhāg.
// Each vibhāg is (mark, bōl, bōl, ...).
#let tal(name, clap, wave, ..vibhags) = {
  let vibhags = vibhags.pos()
  let beats = vibhags.map(v => v.len() - 1).sum()
  let ends(i) = if i + 1 == vibhags.len() { double-bar } else { single-bar }
  let number = 0
  let rows = ((), (), ())
  for (i, v) in vibhags.enumerate() {
    let (mark, ..bols) = v
    for (j, bol) in bols.enumerate() {
      number += 1
      rows.at(0).push(text(weight: "bold", fill: ink)[#number])
      rows.at(1).push(if j == 0 { mark })
      rows.at(2).push(bol)
    }
    for row in range(3) { rows.at(row).push(ends(i)) }
  }
  block(breakable: false, above: 1.4em, width: 100%, {
    [*#name* #h(0.6em) #text(size: 0.9em)[#beats mātrās, #vibhags.len() vibhāgs · tālī on #clap · khālī on #wave]]
    set text(size: 0.9em)
    // Columns fit their bōls, with a least width so that short ones line up
    let cell(body) = context box(width: calc.max(measure(body).width, 7mm.to-absolute()), body)
    grid(
      columns: rows.at(0).len(),
      align: center + horizon,
      inset: (x: 2.5pt, y: 3pt),
      ..rows.flatten().map(c => if c == single-bar or c == double-bar { c } else { cell(c) }),
    )
  })
}

#idx("Dādrā")
#tal([Dādrā], [1], [4],
  ([+], [Dhā], [Dhin], [Nā]), ([◡], [Dhā], [Tin], [Nā]))

#idx("Rūpak")
#tal([Rūpak], [4 and 6], [1],
  ([\+ ◡], [Thī], [Thī], [Nā]), ([–], [Dhī], [Nā]), ([–], [Dhī], [Nā]))

#idx("Kēharvā")
#tal([Kēharvā], [1], [5],
  ([+], [Dhā], [Gē], [Nā], [Thī]), ([◡], [Nā], [Kē], [Dhī], [Nā]))

#idx("Bhajanī")
#tal([Bhajanī], [1], [5],
  ([+], [Dhin], [Dhā Dhin], [– Dhin], [Dhā]), ([◡], [Dhin], [Dhā Tin], [– Tin], [Tā]))

#idx("Jhaptāl")
#tal([Jhaptāl], [1, 3 and 8], [6],
  ([+], [Dhī], [Nā]), ([–], [Dhī], [Dhī], [Nā]), ([◡], [Thī], [Nā]), ([–], [Dhī], [Dhī], [Nā]))

#idx("Tīntāl")
#tal([Tīntāl], [1, 5 and 13], [9],
  ([+], [Dhā], [Dhin], [Dhin], [Dhā]), ([–], [Dhā], [Dhin], [Dhin], [Dhā]),
  ([◡], [Dhā], [Tin], [Tin], [Tā]), ([–], [Tā], [Dhin], [Dhin], [Dhā]))

#idx("Ēktāl")
#tal([Ēktāl], [1, 5, 9 and 11], [3 and 7],
  ([+], [Dhin], [Dhin]), ([◡], [DhāGē], [Tirakiṭa]), ([–], [Tin], [Nā]),
  ([◡], [Kat], [Tin]), ([–], [Dhā Gē], [Tirakiṭa]), ([–], [Dhin], [Nā]))
