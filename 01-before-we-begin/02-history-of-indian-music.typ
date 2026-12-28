#import "../templates/index.typ": idx
#import "../templates/timeline.typ": timeline, parallel-timeline

== A Brief History of Indian Classical Music

Indian classical music has a history spanning several millennia, from the chanting of the Vēdas to the modern concert stage. The timelines below trace its major milestones. Unfamiliar terms are explained in the #link(<glossary-appendix>)[Glossary].

=== From the Vēdas to the _Saṅgīta Ratnākara_ (c. 1500 BCE - 13th century CE)

#let part-1 = (
  (
    time: [c. 1500 - 500 BCE],
    title: [The Vēdic Period: _R̥gvēda_ and _Sāmavēda_],
    body: [
      Indian music can be traced back to the _R̥gvēda_#idx("R̥gvēda"). Its hymns were recited on three pitches: the high _Udātta_, the low _Anudātta_ and the _Svarita_, which falls from high to low. The _Sāmavēda_#idx("Sāmavēda") went a step further and set these verses to melody (_Sāmagāna_). Over time, the three pitches grew into a scale of seven notes, sung from high to low.
    ],
  ),
  (
    time: [c. 800 - 400 BCE],
    title: [The Upaniṣadic Period: Philosophy of Sound],
    body: [
      Upaniṣads#idx("Upaniṣad") such as the _Chāndōgya_, _Br̥hadāraṇyaka_ and _Taittirīya_ explored the deeper nature of sound. They linked sound (_Śabda_) to ether (_Ākāśa_) and breath (_Prāṇa_), described _ŌṀ_ as the source of all speech, and regarded song (_Sāman_) as the highest form of human expression.
    ],
  ),
  (
    time: [c. 1st Century BCE -\ 1st Century CE],
    title: [Nārada's _Nāradīya Śikṣā_: Bridging Vēdic and Classical Scales],
    body: [
      This work on pronunciation connected Vēdic chant with the music outside it. It matched the notes of the _Sāmavēda_ with the seven _svaras_ played on the flute: _Ṣaḍja_, _R̥ṣabha_, _Gāndhāra_, _Madhyama_, _Pañcama_, _Dhaivata_ and _Niṣāda_.
    ],
  ),
  (
    time: [c. 200 BCE - 200 CE],
    title: [Bharata Muni's _Nāṭyaśāstra_],
    body: [
      This is the oldest work on the performing arts#idx("Nāṭyaśāstra") to survive complete, and it covers drama, dance and music. In the chapters on music, Bharata described _Gāndharva_ music and its building blocks: the 22 _śrutis_#idx("Śruti") or microtones, the parent scales (_grāmas_), the scales derived from them (_mūrchanās_), the _jātis_ from which rāgas later grew, and _rasa_, the mood that music awakens.
    ],
  ),
  (
    time: [c. 2nd - 4th\ Century CE],
    title: [Dattila's _Dattilam_],
    body: [
      This short work dealt only with Gāndharva music, leaving theatre aside. It explained pitch, consonance, rhythm (tāla) and melody more clearly than before, showing that music had become a subject of study in its own right.
    ],
  ),
  (
    time: [c. 6th - 8th\ Century CE],
    title: [Mataṅga Muni's _Br̥haddēśī_: The Birth of Rāga],
    body: [
      This work marked a turning point. Mataṅga was the first to define and classify Rāga#idx("Rāg"), “that which colours the mind”. He also recorded how the _Dēśī_ music of India’s regions, living and changing, was taking its place beside the old and strict _Mārga_ music.
    ],
  ),
  (
    time: [c. 10th - 12th\ Century CE],
    title: [Abhinavagupta's _Abhinavabhāratī_ and Sōmēśvara's _Mānasōllāsa_],
    body: [
      Around 1000 CE, Abhinavagupta wrote a great philosophical commentary on the _Nāṭyaśāstra_. Over a century later, King Sōmēśvara III compiled an encyclopaedia (1131 CE) that shows how Dēśī rāgas and _prabandha_ compositions flourished in his time.
    ],
  ),
  (
    time: [1210 - 1247 CE],
    title: [Śārṅgadēva's _Saṅgīta Ratnākara_],
    body: [
      Śārṅgadēva wrote this work at the Yādava court#idx("Saṅgīta Ratnākara") of Dēvagiri (modern Daulatabad, Maharashtra). It brought together many centuries of Mārga and Dēśī theory in seven chapters: Svara, Rāga, _Prakīrṇaka_, Prabandha, Tāla, _Vādya_ and _Nartana_.
    ],
  ),
)

#timeline(part-1)

The _Saṅgīta Ratnākara_, the “Ocean of Music and Dance”, is widely regarded as the
last great work to speak for the whole of India. After it, Indian classical music
gradually divided into two traditions: Hindustani in the North and Carnatic in the
South. Both still honour it as their common foundation.

== Milestones in Hindustani and Carnatic Music after Their Divergence

From the late 13th century onwards, each tradition followed its own path. The timeline below places them side by side, showing what was happening in
the North and the South at about the same time.

#let tracks = (
  (
    time: [Late 13th - Early 14th Century],
    north: (
      title: [Amīr Khusrau and Indo-Persian Synthesis],
      body: [
        Amīr Khusrau#idx("Amīr Khusrau"), a poet and musician at the court of the Delhi Sultanate, blended Indian rāga with Persian and Central Asian styles. Later tradition links him with the beginnings of _qavvālī_, _tarānā_ and _khayāl_.
      ],
    ),
  ),
  (
    time: [15th - 16th Century],
    north: (
      title: [The Bhakti Movement and Dhrupad],
      body: [
        Saint-poets of the _Bhakti_ (devotion) movement, such as Kabīr, Mīrābāī, Sūrdās and Svāmī Haridās, took music beyond the royal courts into temples and daily life. In Gwalior, _Dhrupad_#idx("Dhrupad") matured under Rājā Mān Singh Tōmar.
      ],
    ),
    south: (
      title: [Purandara Dāsa],
      body: [
        Purandara Dāsa (1484-1564), a saint-composer of the Bhakti movement, laid the foundation for teaching Carnatic music. His graded vocal exercises are still taught today.
      ],
    ),
  ),
  (
    time: [Mid - Late 16th Century],
    north: (
      title: [Akbar's Court and Miyān Tānsēn],
      body: [
        Music enjoyed a golden age under the Mughal Emperor Akbar. His court musician Miyān Tānsēn#idx("Tānsēn, Miyān"), a disciple of Svāmī Haridās, refined Dhrupad and composed enduring rāgas such as Miyān kī Malhār, Miyān kī Tōḍī and Darbārī Kānaḍā. His lineage, the Sēnīya, shaped North Indian music for generations.
      ],
    ),
  ),
  (
    time: [17th Century],
    north: (
      title: [Ahōbala's _Saṅgīta Pārijāta_],
      body: [
        Paṇḍit Ahōbala (c. 1665) defined the positions of the twelve svaras by the lengths of the vibrating _vīṇā_ string.
      ],
    ),
    south: (
      title: [Vēṅkaṭamakhin's _Caturdaṇḍī Prakāśikā_],
      body: [
        Vēṅkaṭamakhin (c. 1660) set out a system of 72 parent scales, the _Mēḷakartās_.
      ],
    ),
  ),
  (
    time: [18th Century],
    north: (
      title: [The Rise of Khayāl],
      body: [
        At the court of Muhammad Shāh, Sadāraṅg (Ni’mat Khān) and Adāraṅg made Khayāl#idx("Khayāl") popular. Freer and more ornate than Dhrupad, it gradually took its place on the concert stage.
      ],
    ),
    south: (
      title: [The Carnatic Trinity],
      body: [
        Tyāgarāja, Muttusvāmi Dīkṣitar and Śyāmā Śāstrī composed hundreds of _kr̥tis_, which remain at the heart of Carnatic music.
      ],
    ),
  ),
  (
    time: [19th Century],
    north: (
      title: [The Gharānā System],
      body: [
        As Mughal patronage declined, musicians moved to princely states such as Gwalior, Jaipur, Patiala and Indore. Distinct schools, or _Gharānās_#idx("Gharānā"), emerged, including those of Agra and Kirana. Each had its own vocal technique and way of presenting a rāga, passed on from _guru_ to _śiṣya_.
      ],
    ),
  ),
  (
    time: [Early 20th Century],
    north: (
      title: [Bhātkhaṇḍē and Paluskar],
      body: [
        Two reformers brought Hindustani music from the royal courts to the public. Paṇḍit V. N. Bhātkhaṇḍē arranged the rāgas into ten Ṭhāṭs#idx("Ṭhāṭ") and published notated compositions in the _Kramik Pustak Mālikā_. Paṇḍit V. D. Paluskar founded the Gāndharva Mahāvidyālaya music schools and introduced public ticketed concerts.
      ],
    ),
  ),
  (
    time: [Mid-20th Century - Present],
    north: (
      title: [Global Reach],
      body: [
        Through radio, recordings and tours abroad, masters such as Ravi Shankar, Ali Akbar Khan and Bhimsen Joshi carried Hindustani music across the world.
      ],
    ),
    south: (
      title: [Global Reach],
      body: [
        Masters such as M. S. Subbulakshmi likewise carried Carnatic music to audiences across the world.
      ],
    ),
  ),
)

#parallel-timeline(tracks, north: [Hindustani], south: [Carnatic])

Instruments, song forms and patrons have changed greatly over the centuries, yet both
traditions still share the same foundation: the tonic Sā, the melodic framework of
rāga and the rhythmic cycle of tāla. Both continue to thrive today, passed on from
guru to śiṣya, studied at universities and preserved in digital archives.
