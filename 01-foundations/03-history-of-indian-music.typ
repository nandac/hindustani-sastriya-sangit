#import "../templates/index.typ": idx
#import "../templates/timeline.typ": timeline, parallel-timeline

== A Brief History

In Sanātana Dharma#idx("Sanātana Dharma"), sound has long been held to be sacred. The hymns of the Vēdas were received with reverence, learnt by heart and passed from teacher to student, with devoted attention to the pitch of every syllable. It is with this chanting that the story of our music begins, and the same spirit lives on wherever a student sits before a _guru_, listens and sings in response.

Over many centuries, sages and scholars reflected deeply on what they heard. They described the notes and the relationships between them, the scales and rhythms, and the power of melody to awaken feeling in the listener. Through their treatises, their learning has come down to us, and we remain greatly indebted to them.

The story is told here in two parts. The first traces the path shared by all Indian music up to the thirteenth century. The second follows the Hindustani and Carnatic traditions side by side to the present day, each with its own saints, composers and masters. Scholars still discuss the dates of the earliest works, so those given here should be taken as approximate.

=== From the Vēdas to the _Saṅgīta Ratnākara_ (c. 1500 BCE - 13th century CE)

#let part-1 = (
  (
    time: [c. 1500 - 500 BCE],
    title: [The Vēdic Period: _R̥gvēda_ and _Sāmavēda_],
    body: [
      The origins of Indian music can be traced back to the _R̥gvēda_#idx("R̥gvēda"). Its hymns were recited on three pitches: the high _Udātta_, the low _Anudātta_ and the _Svarita_, which falls from high to low. The _Sāmavēda_#idx("Sāmavēda") went a step further and set these verses to melody (_Sāmagāna_). Over time, the three pitches grew into a scale of seven notes, sung from high to low @rowell1992 @prajnanananda_hist.
    ],
  ),
  (
    time: [c. 800 - 400 BCE],
    title: [The Upaniṣadic Period: Philosophy of Sound],
    body: [
      The Upaniṣads#idx("Upaniṣad"), such as the _Chāndōgya_, _Br̥hadāraṇyaka_ and _Taittirīya_, explored the deeper nature of sound. They linked sound (_Śabda_) to ether (_Ākāśa_) and life force (_Prāṇa_), and regarded song (_Sāman_) as the highest form of human expression. They also gave a special place to the sacred syllable _ŌṀ_, describing it as the source of all speech @olivelle1998[esp. _Taittirīya Upaniṣad_ 2.1.1, _Chāndōgya Upaniṣad_ 1.1.1-1.1.3 and 2.23.3, and _Br̥hadāraṇyaka Upaniṣad_ 1.3.22-23] @beck1993.
    ],
  ),
  (
    time: [c. 1st Century BCE -\ 1st Century CE],
    title: [Nārada's _Nāradīya Śikṣā_: Bridging Vēdic and Classical Scales],
    body: [
      A treatise on pronunciation, the _Nāradīya Śikṣā_ connected Vēdic chanting with secular music. It matched the notes of the _Sāmavēda_ with the seven _svaras_ played on the flute: _Ṣaḍja_, _R̥ṣabha_, _Gāndhāra_, _Madhyama_, _Pañcama_, _Dhaivata_ and _Niṣāda_ @rowell1992.
    ],
  ),
  (
    time: [c. 200 BCE - 200 CE],
    title: [Bharata Muni's _Nāṭyaśāstra_],
    body: [
      The _Nāṭyaśāstra_#idx("Nāṭyaśāstra") is the oldest complete treatise on the performing arts, covering drama, dance and music. In the chapters on music, Bharata described _Gāndharva_ music and its building blocks: the 22 _śrutis_#idx("Śruti") or microtones, the parent scales (_grāmas_), the scales derived from them (_mūrchanās_), the _jātis_ from which rāgas later grew, and _rasa_, the mood that music awakens @bharata_ghosh[chs. 28-33] @rowell1992.
    ],
  ),
  (
    time: [c. 2nd - 4th\ Century CE],
    title: [Dattila's _Dattilam_],
    body: [
      Unlike Bharata, Dattila concentrated on Gāndharva music and left theatre aside. The _Dattilam_ explained pitch, consonance, rhythm (tāla) and melody more clearly than before, showing that music had become a subject of study in its own right @lath1978.
    ],
  ),
  (
    time: [c. 5th - 9th\ Century CE],
    title: [Mataṅga Muni's _Br̥haddēśī_: The Birth of Rāga],
    body: [
      The _Br̥haddēśī_ marked a turning point. Mataṅga was the first to define and classify Rāga#idx("Rāg"), “that which colours the mind”. He also recorded how the _Dēśī_ music of India's regions, living and changing, was taking its place beside the old and strict _Mārga_ music @matanga1992.
    ],
  ),
  (
    time: [c. 10th - 12th\ Century CE],
    title: [Abhinavagupta's _Abhinavabhāratī_ and Sōmēśvara's _Mānasōllāsa_],
    body: [
      Around 1000 CE, Abhinavagupta wrote a great philosophical commentary on the _Nāṭyaśāstra_ @rowell1992. Over a century later, King Sōmēśvara III compiled an encyclopaedia (1131 CE) that shows how Dēśī rāgas and _prabandha_ compositions flourished in his time @prajnanananda_hist.
    ],
  ),
  (
    time: [1210 - 1247 CE],
    title: [Śārṅgadēva's _Saṅgīta Ratnākara_],
    body: [
      Śārṅgadēva wrote the _Saṅgīta Ratnākara_ at the Yādava court#idx("Saṅgīta Ratnākara") of Dēvagiri (modern Daulatabad, Maharashtra). It brought together many centuries of Mārga and Dēśī theory in seven chapters: Svara, Rāga, _Prakīrṇaka_, Prabandha, Tāla, _Vādya_ and _Nartana_ @sharngadeva_shringy @rowell1992.
    ],
  ),
)

#timeline(part-1)

The _Saṅgīta Ratnākara_, the “Ocean of Music and Dance”, is widely regarded as the
last great text to speak for the whole of India. After it, Indian classical music
gradually divided into two traditions: Hindustani in the North and Carnatic in the
South. Both still honour it as their common foundation.

=== The Hindustani and Carnatic Traditions (Late 13th Century - Present)

From the late 13th century onwards, each tradition followed its own path. The timeline below places them side by side, showing what was happening in the North and the South at about the same time.

#let tracks = (
  (
    time: [Late 13th - Early 14th Century],
    north: (
      title: [Amīr Khusrau's Indo-Persian Fusion],
      body: [
        Amīr Khusrau#idx("Amīr Khusrau"), a poet and musician at the court of the Delhi Sultanate, blended Indian rāg with Persian and Central Asian styles. Later tradition links him with the beginnings of _qavvālī_, _tarānā_ and _khayāl_, although these accounts mix history with legend @wade_music @wade_imaging.
      ],
    ),
    south: (
      title: [Temple Music and Early _Mēḷa_ Thought],
      body: [
        In the South, devotional singing of the Tamil _Tēvāram_ hymns continued in the temples, while the new Vijayanagara Empire became a great patron of the arts. The idea of the _mēḷa_, a parent scale from which rāgas are derived, is often traced to the _Saṅgīta Sāra_, a work attributed to Vidyāraṇya @sambamoorthy_hist @pesch_companion.
      ],
    ),
  ),
  (
    time: [15th - 16th Century],
    north: (
      title: [The Bhakti Movement and Dhrupad],
      body: [
        Saint-poets of the _Bhakti_ (devotion) movement, such as Kabīr, Mīrābāī, Sūrdās and Svāmī Haridās, took music beyond the royal courts into temples and daily life. In Gwalior, _Dhrupad_#idx("Dhrupad") matured under Rājā Mān Singh Tōmar @wade_music.
      ],
    ),
    south: (
      title: [Annamācārya and Purandara Dāsa],
      body: [
        Devotion also shaped the music of the South. At Tirupati, Annamācārya composed thousands of songs in Telugu @pesch_companion. Later, the saint-composer Purandara Dāsa (1484-1564) laid the foundation for teaching Carnatic music, and his graded vocal exercises are still taught today @wade_music @sambamoorthy_hist.
      ],
    ),
  ),
  (
    time: [Mid - Late 16th Century],
    north: (
      title: [Akbar's Court and Miyān Tānsēn],
      body: [
        Music enjoyed a golden age under the Mughal Emperor Akbar. His court musician Miyān Tānsēn#idx("Tānsēn, Miyān"), a disciple of Svāmī Haridās, refined Dhrupad and composed enduring rāgs such as Miyān kī Malhār, Miyān kī Tōḍī and Darbārī Kānaḍā. His lineage, the Sēnīya, shaped North Indian music for generations @wade_imaging @wade_music.
      ],
    ),
    south: (
      title: [Rāmāmātya's _Svaramēḷakalānidhi_],
      body: [
        Rāmāmātya, a scholar at the Vijayanagara court, wrote the _Svaramēḷakalānidhi_ (c. 1550). It developed the idea of the _mēḷa_ into a system for grouping rāgas under their parent scales @sambamoorthy_hist @pesch_companion.
      ],
    ),
  ),
  (
    time: [17th Century],
    north: (
      title: [Ahōbala's _Saṅgīta Pārijāta_],
      body: [
        Paṇḍit Ahōbala (c. 1665) defined the positions of the twelve svaras by the lengths of the vibrating _vīṇā_ string @prajnanananda_hist.
      ],
    ),
    south: (
      title: [Vēṅkaṭamakhin's 72 _Mēḷakartās_],
      body: [
        Vēṅkaṭamakhin (c. 1660), working at the court of Thanjavur, took this system further. He showed that the notes could be combined to form 72 parent scales, the _Mēḷakartās_ @sambamoorthy_hist @wade_music.
      ],
    ),
  ),
  (
    time: [18th Century],
    north: (
      title: [The Rise of Khayāl],
      body: [
        At the court of Muhammad Shāh, Sadāraṅg (Ni'mat Khān) and Adāraṅg made Khayāl#idx("Khayāl") popular. Freer and more ornate than Dhrupad, it gradually took its place on the concert stage @wade_music.
      ],
    ),
    south: (
      title: [The Carnatic Trinity],
      body: [
        Tyāgarāja, Muttusvāmi Dīkṣitar and Śyāmā Śāstrī composed hundreds of _kr̥tis_, which remain at the heart of Carnatic music @wade_music @sambamoorthy_hist @viswanathan_allen. In the same era, Gōvindācārya revised Vēṅkaṭamakhin's scheme so that each of the 72 _Mēḷakartās_ has all seven notes. This is the version used today @sambamoorthy_hist.
      ],
    ),
  ),
  (
    time: [19th Century],
    north: (
      title: [The Gharānā System],
      body: [
        As Mughal patronage declined, musicians moved to princely states such as Gwalior, Jaipur, Patiala and Indore. Distinct schools, or _Gharānās_#idx("Gharānā"), emerged, including those of Agra and Kirana. Each had its own vocal technique and way of presenting a rāg, passed on from _guru_ to _śiṣya_ @wade_music @bakhle2005.
      ],
    ),
    south: (
      title: [The Tanjore Quartet and Svāti Tirunāḷ],
      body: [
        Royal courts continued to support music. In Thanjavur, the four brothers known as the Tanjore Quartet refined forms such as the _varṇam_ and _tillānā_. In Travancore, Mahārāja Svāti Tirunāḷ, himself a composer, made his court a centre of music @pesch_companion @subramanian_tanjore.
      ],
    ),
  ),
  (
    time: [Early 20th Century],
    north: (
      title: [Bhatkhande and Paluskar],
      body: [
        Two reformers brought Hindustani music from the royal courts to the public. Paṇḍit V. N. Bhatkhande arranged the rāgs into ten Ṭhāṭs#idx("Ṭhāṭ") and published notated compositions in the _Kramik Pustak Mālikā_. Paṇḍit V. D. Paluskar founded the Gāndharva Mahāvidyālaya music schools and introduced public ticketed concerts @bakhle2005.
      ],
    ),
    south: (
      title: [_Sabhās_ and the Concert Format],
      body: [
        Music gradually moved from the courts to the city. Music societies, called _sabhās_, organised public concerts, and Ariyakudi Ramanuja Iyengar gave the concert (_kaccēri_) the format it largely follows today @subramanian_tanjore @weidman_singing. Subbarama Dikshitar preserved many older compositions by publishing them in notation (1904) @subbarama_ssp.
      ],
    ),
  ),
  (
    time: [Mid-20th Century - Present],
    north: (
      title: [Global Reach],
      body: [
        Through radio, recordings and tours abroad, masters such as Ravi Shankar, Ali Akbar Khan and Bhimsen Joshi carried Hindustani music across the world @wade_music.
      ],
    ),
    south: (
      title: [Global Reach],
      body: [
        Masters such as M. S. Subbulakshmi likewise carried Carnatic music to audiences across the world @wade_music @sambamoorthy_hist.
      ],
    ),
  ),
)

#parallel-timeline(tracks, north: [Hindustani], south: [Carnatic])

Instruments, song forms and patrons have changed greatly over the centuries, yet both
traditions still share the same foundation: the tonic Sā, the melodic framework of
rāga and the rhythmic cycle of tāla. Both continue to thrive today, passed on from
guru to śiṣya, studied at universities and preserved in digital archives.
