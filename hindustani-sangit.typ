#import "templates/book-template.typ": book
#show: book

// Title Page
#include "title-page.typ"

// Table of Contents
#include "table-of-contents.typ"

// Note on Transliteration
#include "transliteration-note.typ"

// Alankar
#include "before-we-begin/01-before-we-begin-chapter.typ"
#include "before-we-begin/02-swar-stan.typ"
#include "alankar/01-alankar-chapter.typ"
#include "alankar/02-svargit.typ"

// Appendix: Pronunciation Guide
#include "pronunciation.typ"
