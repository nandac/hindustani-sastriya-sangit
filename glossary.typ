= Glossary <glossary-appendix>

// Terms in alphabetical order (ignoring diacritics). Add new entries to `terms`.
#let terms = (
  ([Acala], [“Fixed”. The two notes that have no flat or sharp form: _Sa_ and _Pa_.]),
  ([Ākār], [The practice of singing a note, pattern or phrase on the open vowel _ā_ instead of the names of the notes.]),
  ([Alaṅkār], [A melodic exercise built from a regular pattern of notes that is repeated as it climbs and descends the scale. Also called _palṭā_.]),
  ([Ārōh], [The ascending movement of a scale or phrase, from lower notes to higher ones.]),
  ([Avaroh], [The descending movement of a scale or phrase, from higher notes to lower ones.]),
  ([Dha (Dhaivat)], [The sixth note of the scale.]),
  ([Ga (Gāndhār)], [The third note of the scale.]),
  ([Komal], [“Flat”. A note lowered by a semitone from its natural position: _Re_, _Ga_, _Dha_ and _Ni_ each have a komal form. Written in lowercase (r, g, d, n).]),
  ([Ma (Madhyam)], [The fourth note of the scale.]),
  ([Madhya saptak], [The middle octave, in which a singer’s natural range mostly lies. Notes carry no mark.]),
  ([Mandra saptak], [The lower octave, below the madhya saptak. Notes carry a dot below.]),
  ([Ni (Niṣād)], [The seventh note of the scale.]),
  ([Pa (Pañcam)], [The fifth note of the scale. Like _Sa_, it has no flat or sharp form.]),
  ([Re (Ṛṣabh)], [The second note of the scale.]),
  ([Saṅkīrtan], [Devotional singing of God's name by a group, usually in call and response. As a spiritual practice it is called _Saṅkīrtan Yōga_.]),
  ([Saptak], [An octave: the span from one _Sa_ to the next higher _Sa_, containing twelve semitones.]),
  ([Sā (Ṣaḍja)], [The first note of the scale and the tonic, from which every other note is measured. Its pitch is chosen by the singer.]),
  ([Śuddha], [“Natural”. A note in its unaltered position. _Ma_ is also called śuddha in its lower form.]),
  ([Swar], [A musical note; one of the twelve semitones of the octave.]),
  ([Swar Stān], [The position of a note within the octave, counted in semitones above _Sa_.]),
  ([Tāla], [The cycle of beats that organizes the rhythm of a piece, divided into sections called _vibhāg_.]),
  ([Tār saptak], [The upper octave, above the madhya saptak. Notes carry a dot above, as in Ṡ.]),
  ([Tīvra], [“Sharp”. A note raised by a semitone. Only _Ma_ has a tīvra form, written M.]),
  ([Vibhāg], [A section of a _tāla_. In the notation of this book a single bar | separates vibhāgs and a double bar || marks the end of the line.]),
)

#set par(first-line-indent: 0pt)
#for (term, definition) in terms [
  *#term* \
  #pad(left: 1em, bottom: 0.4em, definition)
]
