#import "../templates/index.typ": idx
#import "../templates/sangit.typ": single-bar, double-bar
#import "../templates/colors.typ": ink

== Rhythm (Tāl)

Rhythm is all around us: in the beat of the heart, the turn of day and night, the ebb and flow of the tides and the round of the seasons. In music, such recurring patterns take shape as _tāl_#idx("Tāl"), a cycle with a fixed number of beats that repeats again and again @wade_music[ch. 5]. What rāg does for melody, tāl does for time: it gives it order.

Table @tab-tal-terms gives the terms used to describe how a tāl is built, counted and played.

#figure(
  caption: [The basic terms of tāl.],
)[#table(
  columns: 2,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Term*], [*Meaning*]),
  [Mātrā#idx("Mātrā") #h(0.3em) #text(lang: "hi")[मात्रा]], [A single beat, the unit in which a tāl is counted.],
  [Vibhāg#idx("Vibhāg") #h(0.3em) #text(lang: "hi")[विभाग] or aṅg#idx("Aṅg") #h(0.3em) #text(lang: "hi")[अंग]], [A section of the cycle. Tīntāl, for example, has sixteen mātrās in four vibhāgs of four.],
  [Sam#idx("Sam") #h(0.3em) #text(lang: "hi")[सम]], [The first and most strongly felt beat of the cycle.],
  [Tālī#idx("Tālī") #h(0.3em) #text(lang: "hi")[ताली]], [A clap that marks the start of a stressed vibhāg.],
  [Khālī#idx("Khālī") #h(0.3em) #text(lang: "hi")[खाली]], [A wave of the hand that marks the start of an unstressed vibhāg, often half way through the cycle.],
  [Bōl#idx("Bōl") #h(0.3em) #text(lang: "hi")[बोल]], [A spoken syllable that stands for a stroke on the tablā.],
  [Laya#idx("Laya") #h(0.3em) #text(lang: "hi")[लय]], [The tempo. The longer the gap between beats, the slower the laya.],
)] <tab-tal-terms>

=== Common Rhythm Cycles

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
