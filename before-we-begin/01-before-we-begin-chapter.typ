#import "../templates/chapter-template.typ": chapter, chapter_counter

#chapter_counter.step()
#show: chapter.with(chapter_num: context[#chapter_counter.display()])

= Before We Begin

#pagebreak()
