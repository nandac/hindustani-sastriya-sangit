// Gives every numbered level-1 heading (chapter or appendix) a page of its own:
// a coloured number box above the title, centred, with no header or footer.
// The page is still counted, and the real heading is kept (hidden) so the
// contents, running headers and cross-references keep working.
// Headings below chapter level are left unnumbered.
#import "@preview/bookly:5.3.1": states

#let chapter-pages(doc) = {
  // Only chapters are numbered; sections and subsections are not
  show heading.where(level: 2): set heading(numbering: none)
  show heading.where(level: 3): set heading(numbering: none)

  show heading.where(level: 1): it => {
    if it.numbering == none { return it }

    // Figure and table numbers start again in every chapter and appendix
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)

    context {
      // Any blank page this inserts carries no running header or footer.
      if states.open-right.get() {
        set page(header: none, footer: none)
        pagebreak(to: "odd", weak: true)
      }
    }

    page(header: none, footer: none)[
      #context {
        let color = states.colors.get().primary
        // Same diagonal gradient family as the cover
        let box-fill = gradient.linear(color.darken(50%), color, color.lighten(20%), angle: 120deg)
        let num = counter(heading).display(states.num-heading.get())
        align(center + horizon)[
          // Sit slightly above the middle of the page (optical centre)
          #v(-40pt)
          #block(width: 85%)[
            #stack(
              dir: ttb,
              spacing: 1.6em,
              rect(
                align(center + horizon, text(size: 36pt, fill: white)[#num]),
                fill: box-fill,
                radius: 5pt,
                width: 70pt,
                height: 70pt,
                stroke: none,
              ),
              {
                set par(justify: false)
                text(size: 36pt, weight: "semibold", hyphenate: false)[#it.body]
              },
            )
          ]
        ]
      }
    ]
  }

  doc
}
