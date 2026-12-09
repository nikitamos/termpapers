#let todo(params) = text([$chevron.l$~#params~$chevron.r$], fill: red)
#let itl(body) = {
  show regex("[A-Za-z]+"): emph
  body
}
#let bm(body) = $overline(bold(body))$;
#let image_box = (it, inset: 0mm) => box(
  stroke: 1pt + black,
  inset: inset,
  radius: 0pt,
  it,
);