# Hindustānī Śāstrīya Saṅgīt

The [Typst](https://typst.app) source for *Hindustānī Śāstrīya Saṅgīt*, a book on Hindustani classical music by Kedar Karat and Nandakumar Chandrasekhar.

It is a written companion to lessons for beginning students of vocal or instrumental music, and a source of practice exercises for teachers. No prior knowledge of music theory or of any Indian language is needed. Indian words are transliterated using [ISO 15919](https://en.wikipedia.org/wiki/ISO_15919).

## Contents

- **Foundations**: history, sound, the twelve notes, ṭhāṭ, rāg, varṇ, ornaments, tāl, instruments, and how to practise
- **Alaṅkār**: note pattern and combination pattern exercises
- **Ślōka**: Gaṇēśa Dhyāna Ślōka, Sarasvatī Dhyāna Ślōka, Guru Stuti and Śaraṇāgati Mantra, set to svar
- **Bhajan**: Lambōdar Girijā Nandanā
- **Appendix**: how to read the notation, pronunciation guide, the fifteen gamakas, Hindustani and Carnatic note names, glossary, bibliography and index

## Building the book

You will need:

- [Typst](https://github.com/typst/typst#installation) (tested with 0.15.1)
- The `make` command. On macOS, install it with `xcode-select --install`; on Debian or Ubuntu, with `sudo apt install make`
- These fonts:
  - Noto Serif (body text) and Noto Sans Mono (svar and sung words), from [Google Fonts](https://fonts.google.com/noto)
  - Noto Serif Devanagari (Devanāgarī text), from Google Fonts
  - STIX Two Math (mathematics), from [STIX Fonts](https://www.stixfonts.org)
  - Symbola (a few symbols)
- An internet connection for the first build, when Typst downloads the [bookly](https://typst.app/universe/package/bookly) package

Then run:

```sh
make          # build hindustani-sastriya-sangit.pdf
make watch    # rebuild whenever a source file changes
```

The book is set up for reading on screen. For double-sided printing, set `open-right: true` in `hindustani-sastriya-sangit.typ` so that chapters start on right-hand pages.

## Repository layout

| Path | Contents |
| --- | --- |
| `hindustani-sastriya-sangit.typ` | Main file: book settings and chapter order |
| `copyright.typ`, `dedication.typ`, `preface.typ`, `transliteration-note.typ` | Front matter |
| `01-foundations/`, `02-alankar/`, `03-sloka/`, `04-bhajan/` | Chapters |
| `notation.typ`, `pronunciation.typ`, `gamakas.typ`, `carnatic-notes.typ`, `glossary.typ` | Appendices |
| `templates/` | Cover, chapter pages, colours, table style, index and notation helpers |
| `images/` | Images used in the book |

## Writing notation

The helpers are in `templates/sangit.typ`.

Notes are always written as capitals. A plain capital is a śuddha or acala note, a line below marks komal (`Ṟ G̱ Ḏ Ṉ`), and `M̍` (or `M'`) is tīvra Ma. Small letters stop the build. `#high[S]` puts a dot above a note (tār saptak) and `#low[N]` puts one below (mandra saptak).

### Alaṅkār

Write one row per line, separating notes and bars with spaces. Every row must have the same number of cells.

```typst
#import "../templates/sangit.typ": alankar

#alankar("
  S R G M | P D N #high[S] |
  #high[S] N D P | M G R S ||
")
```

### Rāg headings

Rāg details live in `templates/rags.typ`; add new rāgs there.

```typst
#import "../templates/sangit.typ": rag
#import "../templates/rags.typ": bilaval

#rag(..bilaval, tal: [Dādrā])
```

### Ślōka

Each string is a word, made of `svar/syllable` pairs separated by spaces. Use `+` between notes sung on one syllable, `~` between notes sung in one beat (joined by an arc), and `"_"` for a pause between phrases.

```typst
#import "../templates/sangit.typ": shloka-line

#shloka-line(
  "S+G/gurur",
  "G/brah G/mā",
  "_",
  "G+G+R/gurur",
)
```

### Index entries

Mark a term where it is discussed with `#idx("Term")`, imported from `templates/index.typ`. The index at the back of the book is built from these marks.

## Licence

© 2026 Kedar Karat and Nandakumar Chandrasekhar. Except for the portrait in `images/swamiji.png`, the book and its source files are licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). See [LICENSE](LICENSE) for the full text.
