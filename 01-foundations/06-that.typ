#import "../templates/index.typ": idx
#import "../templates/sangit.typ": parse-svar

== Parent Scales (Ṭhāṭ)

A _ṭhāṭ_#idx("Ṭhāṭ") is a parent scale: a set of seven notes in ascending order, used to group rāgs that draw on the same notes @bhatkhande_kpm. Unlike a rāg, it has no mood of its own. Its notes may be sung as an exercise, but a ṭhāṭ is not performed as music in its own right. Hindustani music recognises ten ṭhāṭs.#footnote[In Carnatic music, parent scales are called _mēḷakartās_#idx("Mēḷakartā"). There are 72 of them, and every Carnatic rāga is derived from one. Unlike a ṭhāṭ, each mēḷakartā is also a rāga in its own right.] Some rāgs, such as Madhuvantī and Bhaṭiyār, do not fit cleanly into any of them.#footnote[Madhuvantī takes komal Ga and tīvra Ma with all other notes śuddha, a combination that none of the ten ṭhāṭs has. Bhaṭiyār uses komal Rē and both forms of Ma. It is often placed under Mārvā, but that ṭhāṭ has no śuddha Ma, which is prominent in Bhaṭiyār.] The ten ṭhāṭs are a helpful guide, but the richness of the rāgs goes beyond any one scheme.

// Index the ṭhāṭs and rāgs named in this section
#idx("Bilāval")#idx("Haṁsadhvani")#idx("Alhaiyā Bilāval")#idx("Khamāj")#idx("Dēs")#idx("Tilak Kāmōd")#idx("Kāfī")#idx("Bāgēśrī")#idx("Bhīmpalāsī")#idx("Āsāvarī")#idx("Jaunpurī")#idx("Darbārī Kānaḍā")#idx("Bhairavī")#idx("Mālkauns")#idx("Bhairav")#idx("Kalyāṇ")#idx("Kēdār")#idx("Yaman")#idx("Bhūpālī")#idx("Mārvā")#idx("Pūrvī")#idx("Pūriyā Dhanāśrī")#idx("Tōḍī")#idx("Miyāṁ kī Tōḍī")#idx("Multānī")#idx("Madhuvantī")#idx("Bhaṭiyār")

#let thats = (
  (([Bilāval], "बिलावल"), "S R G M P D N", (([Haṁsadhvani], "हंसध्वनि"), ([Alhaiyā Bilāval], "अल्हैया बिलावल"),)),
  (([Khamāj], "खमाज"), "S R G M P D Ṉ", (([Dēs], "देस"), ([Tilak Kāmōd], "तिलक कामोद"),)),
  (([Kāfī], "काफ़ी"), "S R G̱ M P D Ṉ", (([Bāgēśrī], "बागेश्री"), ([Bhīmpalāsī], "भीमपलासी"),)),
  (([Āsāvarī], "आसावरी"), "S R G̱ M P Ḏ Ṉ", (([Jaunpurī], "जौनपुरी"), ([Darbārī Kānaḍā], "दरबारी कानड़ा"),)),
  (([Bhairavī], "भैरवी"), "S Ṟ G̱ M P Ḏ Ṉ", (([Mālkauns], "मालकौंस"),)),
  (([Bhairav], "भैरव"), "S Ṟ G M P Ḏ N", (([Bhairav], "भैरव"),)),
  (([Kalyāṇ], "कल्याण"), "S R G #tivra[M] P D N", (([Kēdār], "केदार"), ([Yaman], "यमन"), ([Bhūpālī], "भूपाली"),)),
  (([Mārvā], "मारवा"), "S Ṟ G #tivra[M] P D N", (([Mārvā], "मारवा"),)),
  (([Pūrvī], "पूर्वी"), "S Ṟ G #tivra[M] P Ḏ N", (([Pūrvī], "पूर्वी"), ([Pūriyā Dhanāśrī], "पूरिया धनाश्री"),)),
  (([Tōḍī], "तोड़ी"), "S Ṟ G̱ #tivra[M] P Ḏ N", (([Miyāṁ kī Tōḍī], "मियाँ की तोड़ी"), ([Multānī], "मुल्तानी"),)),
)

// A name followed by its Devanāgarī form, kept together on one line
#let named((name, deva)) = box[#name #h(0.3em) #text(lang: "hi", deva)]

#figure(
  caption: [The ten ṭhāṭs of Hindustani music.],
  table(
    columns: 3,
    align: left + horizon,
    // Taller rows, so the dots and marks above the notes clear the row lines
    inset: (x: 10pt, y: 7.5pt),
    table.header([*Ṭhāṭ*], [*Notes*], [*Rāgs*]),
    ..thats.map(((name, notes, rags)) => (
      named(name),
      (notes + " #high[S]").split(" ").map(n => parse-svar(n)).join(h(0.45em)),
      rags.map(named).join[, ],
    )).flatten(),
  ),
)
