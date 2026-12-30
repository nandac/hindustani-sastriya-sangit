#import "../templates/index.typ": idx
#import "../templates/tree.typ": tree

== Sound (Nād)

All music begins with sound, or _nād_#idx("Nād"). Indian thought speaks of two kinds. _Āhat nād_#idx("Āhat nād") is the sound we can hear, produced by striking or by friction. _Anāhat nād_#idx("Anāhat nād") is the unstruck sound, which the ear cannot hear.

Audible sound may in turn be _karkaś_, or noise, and _madhur_, or pleasing to the ear. Musical sound belongs to the second kind: it has regular vibrations, and from it come the notes.

#figure(
  kind: image,
  supplement: [Figure],
  caption: [From sound to musical note.],
  alt: "A tree: Nād divides into Āhat and Anāhat. Āhat divides into Karkaś and Madhur, and Madhur leads to Svar.",
  block(breakable: false, width: 100%, tree((
    [Nād], [sound], rgb("#f6c1c7"),
    ([Āhat], [audible], rgb("#b2e0e0"),
      ([Karkaś], [noise], rgb("#dddddd")),
      ([Madhur], [pleasing], rgb("#ffd3b0"), ([Svar], [musical note], rgb("#c6e6bd")))),
    ([Anāhat], [inaudible], rgb("#dcc9ec")),
  ))),
)

A musical sound has four main qualities:

#table(
  columns: 2,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Quality*], [*What it means*]),
  [Pitch], [How high or low a sound is, which depends on the number of vibrations.],
  [Timbre], [The character of a sound, which depends on the voice or instrument producing it.],
  [Intensity], [How loud or soft a sound is.],
  [Duration], [How long a sound is held.],
)
