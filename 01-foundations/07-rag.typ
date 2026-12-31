#import "../templates/index.typ": idx

== Melodic Framework (Rāg)

A _rāg_#idx("Rāg") is a group of notes that together form a melodic framework with its own mood, nature and personality. The word comes from the Sanskrit _rañj_, to colour: a rāg should colour the mind @wade_music[ch. 3].

A rāg is shaped by the following rules, though some are applied more strictly than others:

+ It uses at least five notes.
+ It has a set order of notes for its ascent, or _ārōh_#idx("Ārōh"), and its descent, or _avarōh_#idx("Avarōh").
+ It never leaves out both Ma and Pa: at least one of them is present.
+ It is recognised by its _pakaṛ_#idx("Pakaṛ"), a short phrase that captures its essence.
+ It has a character and mood of its own.

=== Classes of Rāg (Jāti)

Rāgs are classed by _jāti_#idx("Jāti"), according to the number of notes they use.

#table(
  columns: 2,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Jāti*], [*Notes used*]),
  [Sampūrṇ#idx("Sampūrṇ") #h(0.3em) #text(lang: "hi")[सम्पूर्ण] (“complete”)], [All seven, in ascent and descent],
  [Ṣāḍav#idx("Ṣāḍav") #h(0.3em) #text(lang: "hi")[षाडव]], [Six],
  [Auḍav#idx("Auḍav") #h(0.3em) #text(lang: "hi")[औडव]], [Five],
)

#block(breakable: false)[
The ascent and descent may also differ, giving mixed classes:

#table(
  columns: 3,
  align: left + horizon,
  inset: (x: 10pt, y: 5pt),
  table.header([*Mixed jāti*], [*Ascent*], [*Descent*]),
  [Auḍav-Sampūrṇ #h(0.3em) #text(lang: "hi")[औडव-सम्पूर्ण]], [Five], [Seven],
  [Ṣāḍav-Sampūrṇ #h(0.3em) #text(lang: "hi")[षाडव-सम्पूर्ण]], [Six], [Seven],
  [Auḍav-Ṣāḍav #h(0.3em) #text(lang: "hi")[औडव-षाडव]], [Five], [Six],
)
]

=== The Roles of the Notes (Vādī and Saṁvādī)

Not all the notes of a rāg carry the same weight. Each is described by the part it plays.

#block(breakable: false)[
#table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: (x: 10pt, y: 6pt),
  table.header([*Note*], [*Role in the rāg*]),
  [Vādī#idx("Vādī") #h(0.3em) #text(lang: "hi")[वादी]], [The principal note. It is stressed and dwelt upon, often opens or closes a phrase, and does the most to express the character of the rāg.],
  [Saṁvādī#idx("Saṁvādī") #h(0.3em) #text(lang: "hi")[संवादी]], [The second in importance. It lies a fourth or a fifth from the vādī and supports it.],
  [Anuvādī#idx("Anuvādī") #h(0.3em) #text(lang: "hi")[अनुवादी]], [The remaining notes of the rāg, which accompany the vādī and saṁvādī and complete its melody.],
  [Vivādī#idx("Vivādī") #h(0.3em) #text(lang: "hi")[विवादी]], [A note foreign to the rāg that can disturb its mood. It is usually avoided, though a skilled musician may touch it with care to add beauty.],
)
]
