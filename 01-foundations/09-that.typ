#import "../templates/index.typ": idx
#import "../templates/sangit.typ": parse-svar

== Parent Scales (Ṭhāṭ)

A _ṭhāṭ_#idx("Ṭhāṭ") is a set of seven notes arranged in ascending order. It is not itself sung and has no mood of its own. It is a parent scale, used to group rāgs that draw on the same notes. Hindustani music recognises ten ṭhāṭs.

Carnatic music calls its parent scales _mēḷakartās_#idx("Mēḷakartā"). There are 72 of them, and every Carnatic rāg is derived from one.

#let thats = (
  ([Bilāval], "S R G M P D N", [Haṁsadhvani, Alhaiyā Bilāval]),
  ([Khamāj], "S R G M P D Ṉ", [Dēs, Tilak Kāmōd]),
  ([Kāfī], "S R G̱ M P D Ṉ", [Bāgēśrī, Bhīmpalās]),
  ([Āsāvarī], "S R G̱ M P Ḏ Ṉ", [Jaunpurī, Darbārī]),
  ([Bhairavī], "S Ṟ G̱ M P Ḏ Ṉ", [Mālkauns]),
  ([Bhairav], "S Ṟ G M P Ḏ N", [Bhairav]),
  ([Kalyāṇ], "S R G #tivra[M] P D N", [Kēdār, Yaman, Bhūpālī]),
  ([Mārvā], "S Ṟ G #tivra[M] P D N", [Bhaṭiyār]),
  ([Pūrvī], "S Ṟ G #tivra[M] P Ḏ N", [–]),
  ([Tōḍī], "S Ṟ G̱ #tivra[M] P Ḏ N", [Madhuvantī]),
)

#figure(
  caption: [The ten ṭhāṭs of Hindustani music.],
  table(
    columns: 3,
    align: left + horizon,
    inset: (x: 10pt, y: 5pt),
    table.header([*Ṭhāṭ*], [*Notes*], [*Rāgs*]),
    ..thats.map(((name, notes, rags)) => (
      name,
      (notes + " #high[S]").split(" ").map(n => parse-svar(n)).join(h(0.45em)),
      rags,
    )).flatten(),
  ),
)
