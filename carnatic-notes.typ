#import "templates/index.typ": idx

= Hindustani and Carnatic Notes <carnatic-appendix>

Hindustani and Carnatic music both divide the octave into twelve positions, but name several of them differently. Carnatic music also gives four positions two names each, according to the note each stands for in a rāga, as Table @tab-note-names shows @pesch_companion.

// A name followed by its Devanāgarī form, kept together on one line
#let named(name, deva) = box[#name #h(0.3em) #text(lang: "hi", deva)]

// Rows are tinted by type, as in the table of the twelve notes
#let acala = rgb("#e8eaf6")
#let suddha = rgb("#e8f5e9")
#let komal = rgb("#fff3e0")
#let tivra = rgb("#fce4ec")

#let rows = (
  (acala, named[Ṣaḍj][षड्ज], (named[Ṣaḍjam][षड्जम्],)),
  (komal, named[Komal R̥ṣabh][कोमल ऋषभ], (named[Śuddha R̥ṣabham][शुद्ध ऋषभम्],)),
  (suddha, named[Śuddha R̥ṣabh][शुद्ध ऋषभ], (named[Catuśruti R̥ṣabham][चतुःश्रुति ऋषभम्], named[Śuddha Gāndhāram][शुद्ध गान्धारम्])),
  (komal, named[Komal Gāndhār][कोमल गान्धार], (named[Sādhāraṇa Gāndhāram][साधारण गान्धारम्], named[Ṣaṭśruti R̥ṣabham][षट्श्रुति ऋषभम्])),
  (suddha, named[Śuddha Gāndhār][शुद्ध गान्धार], (named[Antara Gāndhāram][अन्तर गान्धारम्],)),
  (suddha, named[Śuddha Madhyam][शुद्ध मध्यम], (named[Śuddha Madhyamam][शुद्ध मध्यमम्],)),
  (tivra, named[Tīvra Madhyam][तीव्र मध्यम], (named[Prati Madhyamam][प्रति मध्यमम्],)),
  (acala, named[Pañcam][पंचम], (named[Pañcamam][पञ्चमम्],)),
  (komal, named[Komal Dhaivat][कोमल धैवत], (named[Śuddha Dhaivatam][शुद्ध धैवतम्],)),
  (suddha, named[Śuddha Dhaivat][शुद्ध धैवत], (named[Catuśruti Dhaivatam][चतुःश्रुति धैवतम्], named[Śuddha Niṣādam][शुद्ध निषादम्])),
  (komal, named[Komal Niṣād][कोमल निषाद], (named[Kaiśiki Niṣādam][कैशिकि निषादम्], named[Ṣaṭśruti Dhaivatam][षट्श्रुति धैवतम्])),
  (suddha, named[Śuddha Niṣād][शुद्ध निषाद], (named[Kākali Niṣādam][काकलि निषादम्],)),
)

#figure(
  caption: [The twelve note positions in the two traditions.],
)[#table(
  columns: (auto, 1fr, 1.2fr),
  align: (center + horizon, left + horizon, left + horizon),
  inset: (x: 10pt, y: 6pt),
  table.header([*Position*], [*Hindustani*], [*Carnatic*]),
  ..rows.enumerate().map(((i, (fill, hindustani, carnatic))) => (
    (str(i + 1), hindustani, carnatic.join(linebreak())).map(c => table.cell(fill: fill, c))
  )).flatten(),
)] <tab-note-names>

These positions give Carnatic music its 72 parent rāgas, the _mēḷakartās_#idx("Mēḷakartā"). Each takes one form of each of the seven notes. Sā and Pa are fixed. R̥ṣabh and Gāndhār have three forms each and, since Gāndhār must be the higher of the two, can be paired in six ways. Dhaivat and Niṣād likewise make six pairs, and Madhyam has two forms. This gives $6 times 2 times 6 = 72$ mēḷakartās @viswanathan_allen.
