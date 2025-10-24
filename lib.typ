#let playwright(
  title: "A Play by You",
  descriptor: "A Play in Two Acts",
  authors: (),
  contact: none,
  paper-size: "a4",
  font: none,
  body
) = {
  set page(
    paper: paper-size,
    margin: (
      top: 1in,
      bottom: 1in,
      outside: 1in,
      inside: 1.5in
    )
  )

  // Font Stack for graceful decay depending on what font is present on the user's system.
  // 
  // We fall back on to DejaVu Sans Mono as it's monospaced and default included with typst CLI/web as well
  let fonts = ("Courier Prime", "Courier", "Courier Screenplay", "Courier New", "Times New Roman", "Arial", "DejaVu Sans Mono")
  
  if font != none and type(font) == str {
    fonts.insert(0, font)
  }

  set text(
    font: fonts,
    size: 12pt
  )

  page[
    #align(center)[
      #context {
        v(1in)
        title

        let title-size = measure(title)
        let descriptor-size = measure(descriptor)
        let size = calc.max(title-size.width, descriptor-size.width)
        line(length: size + 50pt)

        descriptor

        block(width: size)[
          By
          #if authors.len() <= 2 {
            authors.join(" and ")
          } else {
            authors.join(", ", last: " and ")
          }
        ]
      }
    ]

    #v(1fr)
    
    #if contact != none {
      align(right, block[
        #set align(left)
        #contact
      ])
    }
  ]

  body
}