#let playwright(
  title: "A Play by You",
  descriptor: "A Play in Two Acts",
  authors: (),
  contact: none,
  paper-size: "a4",
  font: "Courier Prime",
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
  let fonts = (font, "Courier", "Courier Screenplay", "Courier New", "Times New Roman", "Arial", "DejaVu Sans Mono")

  set text(
    font: fonts,
    size: 12pt
  )
}