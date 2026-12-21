#import "templates/pronunciation-template.typ": pronunciation
#show: pronunciation

#pagebreak(weak: true)

// Appendix numbering: "Appendix A" for level 1, no numbers for sub-headings.
#set heading(supplement: none, numbering: (..n) => if n.pos().len() == 1 { "Appendix " + numbering("A", n.at(0)) })

= Pronunciation Guide <pronunciation-appendix>

== Transliteration Standard

To help Hindustani music students accurately pronounce words in Hindi and Sanskrit we have adopted the #link("https://en.wikipedia.org/wiki/ISO_15919")[ISO 15919] standard for transliteration. Although various transliteration schemes exist, ISO 15919 is the most effective for uniform representation of Indic scripts.

The ISO 15919 standard does closely follow the #link("https://en.wikipedia.org/wiki/International_Alphabet_of_Sanskrit_Transliteration")[International Alphabet of Sanskrit Transliteration (IAST)] but differs in the following ways to support all Indic languages:

#table(
  columns: 3,
  inset: 10pt,
  align: (x, _) => if x == 2 { left } else { center },
  table.hline(stroke: gray),
  table.header([*IAST*], [*ISO 15919*], [*Comment*]),
  table.hline(stroke: gray),
  [e], [ē], [To distinguish between long and short _e_ in Indic languages, _e_ now represents the short _e_.],
  [o], [ō], [To	distinguish between long and short _o_ in Indic languages, _o_ now represents the short _o_.],
  [ṃ], [ṁ], [Representation of the anusvāra in Sanskrit indicating nasalization or a nasal sound in the pronunciation of a syllable.],
)

The following tables provide pronunciation guides for the vowels and consonants used in this book, with examples for each sound from both English and Sanskrit where available. Here is a key to the table columns:

+ Shows the ISO 15919 representation of the sound.

+ Provides the corresponding Dēvanāgari character.

+ Provides an English example for approximate pronunciation when possible.

+ Gives a Sanskrit example for the same sound.

== Vowel Pronunciation Table

#table(
  table.hline(stroke: gray),
  table.header([*ISO 15919*], [*Dēvanāgari*], [*English*], [*Sanskrit*]),
  table.hline(stroke: gray),
  [a], [अ], [a in agree], [a in aruṇa],
  [ā], [आ], [a in father], [ā in mātā],
  [i], [इ], [i in bit], [i in śiva],
  [ī], [ई], [ee in feet], [ī in sītā],
  [u], [उ], [u in put], [u in umā],
  [ū], [ऊ], [oo in boot], [ū in sūrya],
  [e], [-], [e as in pen], [-],
  [ē], [ए], [a in cage], [ē in gaṇēśa],
  [ai], [ऐ],  [i in kite], [ai in aiśvarya],
  [o], [-], [o in solution], [-],
  [ō], [ओ], [o in whole], [ō in sōma],
  [au], [औ], [ow in cow], [au in mauna],
  [ṁ], [अं], [ṁ in haṁsa], [-],
  [ḥ], [अः], [ḥ in duḥkha], [-],
  [ṛ], [ऋ], [ṛ in ṛṣi], [-],
)

== Consonant Pronunciation Table

#table(
  table.hline(stroke: gray),
  table.header([*ISO 15919*], [*Dēvanāgari*], [*English*], [*Sanskrit*]),
  table.hline(stroke: gray),
    [k], [क], [c in scope], [k in karma],
    [kh], [ख], [k in kite], [kh in sukha],
    [g], [ग], [g in game], [g in gaṅgā],
    [gh], [घ], [gh in foghorn], [gh in ghōṣa],
    [ṅ], [ङ], [ng in king], [ṅ in gaṅgā],
    [c], [च], [ch in chair], [c in arcana],
    [ch], [छ], [chh in watchhouse], [ch in chāyā],
    [j], [ज], [j in jar], [j in janma],
    [jh], [झ], [j in jungle], [jh in jhaṁkāra],
    [ñ], [ञ], [n in canyon], [ñ in pañca],
    [ṭ], [ट], [t in tennis], [ṭ in ṣaṣṭi],
    [ṭh], [ठ], [t in starch], [ṭh in pāṭha],
    [ḍ], [ड], [d in muddy], [ḍ in aṇḍa],
    [ḍh], [ढ], [dh in madhouse], [ḍh in mūḍha],
    [ṇ], [ण], [-], [ṇ in rāmāyaṇa],
    [t], [त], [th in month], [t in gāyatrī],
    [th], [थ], [-], [th in artha],
    [d], [द], [th in those], [d in danta],
    [dh], [ध], [-], [dh in dharma],
    [n], [न], [n in name], [n in nava],
    [p], [प], [p in part], [p in pūrṇa],
    [ph], [फ], [p in pit], [ph in phalam],
    [b], [ब], [b in big], [b in buddhi],
    [bh], [भ], [bh in abhor], [bh in bhagavān],
    [m], [म], [m in metre], [m in mantra],
    [y], [य], [y in you], [y in yādava],
    [r], [र], [r in roam], [r in rāmāyaṇa],
    [l], [ल], [l in light], [l in lalitā],
    [v], [व], [v in vase], [v in sarasvatī],
    [ś], [श], [sh in shine], [ś in śāntiḥ],
    [ṣ], [ष], [sh in shout],  [ṣ in ṣaṇmukha],
    [s], [स], [s in super], [s in sat],
    [h], [ह], [h in home], [h in hanumān],
)
