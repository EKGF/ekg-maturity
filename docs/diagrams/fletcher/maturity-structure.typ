#import "@preview/fletcher:0.6.0": diagram, node

#let dark = sys.inputs.at("scheme", default: "light") == "dark"
#let palette = if dark {
  (
    surface: rgb("#181b25"), row: rgb("#202534"), ink: rgb("#f1f3ff"),
    muted: rgb("#aeb8d4"), line: rgb("#424c65"),
    accents: ("#aab5ff", "#d6afff", "#79decf", "#a9db9b").map(rgb),
    tints: ("#303a65", "#46345e", "#234a48", "#304b39").map(rgb),
  )
} else {
  (
    surface: rgb("#f7f8fd"), row: rgb("#ffffff"), ink: rgb("#172345"),
    muted: rgb("#4f5f80"), line: rgb("#c9d0e3"),
    accents: ("#35449c", "#70469e", "#096c62", "#37652a").map(rgb),
    tints: ("#e8edff", "#f3e8ff", "#e1f5ef", "#eaf4e3").map(rgb),
  )
}

#set page(width: auto, height: auto, margin: 14pt, fill: palette.surface)
#set text(font: "Roboto", size: 10pt, fill: palette.ink)

#let levels = (
  (5, "Operational Ecosystem"),
  (4, "Strategic Asset"),
  (3, "Enterprise Ready"),
  (2, "Extensible Platform"),
  (1, "EKG Initiation"),
)

#let pillars = (
  ("Business", "business", (
    ("Business Strategy Actuation", "strategy-actuation/", 5),
    ("Business Enablers", "business-enablers/", 5),
  )),
  ("Organization", "organization", (
    ("Executive Leadership", "executive-leadership/", 5),
    ("Talent Management", "delivery-management/", 5),
  )),
  ("Data", "data", (
    ("Data Strategy", "data-strategy/", 5),
    ("Ontology Strategy", "data-architecture/", 4),
  )),
  ("Technology", "technology", (
    ("EKG Platform Strategy", "technology-strategy/", 5),
  )),
)

#let row-height = 40pt
#let column-width = 99pt
#let level-width = 153pt

#let level-label(level) = {
  let (number, title) = level
  let label = if number == 1 {
    box(stack(spacing: 2pt,
      text(weight: "semibold", title),
      text(palette.muted, size: 8pt, "Lighthouse Project"),
    ))
  } else {
    text(weight: "semibold", title)
  }
  link("/intro/structure/levels/#level-" + str(number), block(
    width: level-width, height: row-height, fill: palette.row,
    stroke: 0.5pt + palette.line, inset: (x: 9pt, y: 0pt),
    align(left + horizon, [
      #box(fill: palette.tints.first(), radius: 4pt, inset: 5pt,
        text(palette.accents.first(), weight: "bold", str(number)))
      #h(5pt)#label
    ]),
  ))
}

#let pillar-header(index, pillar) = {
  let (title, slug, _) = pillar
  link("/pillar/" + slug + "/", block(
    width: column-width, height: 28pt, fill: palette.tints.at(index),
    radius: 5pt, align(center + horizon,
      text(palette.accents.at(index), weight: "bold", title)),
  ))
}

#let capability-column(index, pillar) = {
  let (_, slug, capabilities) = pillar
  block(width: column-width, height: row-height * 5, [
    #stack(
      spacing: 0pt,
      ..levels.map(_ => block(
        width: column-width, height: row-height, fill: palette.row,
        stroke: 0.5pt + palette.line,
      )),
    )
    #for (position, capability) in capabilities.enumerate() {
      let (title, path, span) = capability
      let bar-height = row-height * span - 12pt
      let offset = if capabilities.len() == 1 { 33pt } else { 14pt + 39pt * position }
      place(top + left, dx: offset, dy: 6pt, link(
        "/pillar/" + slug + "/" + path,
        block(
          width: 33pt, height: bar-height, fill: palette.tints.at(index),
          stroke: 0.6pt + palette.accents.at(index), radius: 5pt,
          align(center + horizon, rotate(-90deg, reflow: true, box(
            width: bar-height - 10pt,
            align(center, text(
              palette.accents.at(index), size: 10pt, weight: "semibold", title,
            )),
          ))),
        ),
      ))
    }
  ])
}

#scale(165%, reflow: true)[
  #diagram(
    spacing: (5pt, 5pt),
    node-inset: 0pt,
    node((0, 0), align(left, block(width: level-width,
      inset: (left: 9pt), text(palette.muted, weight: "bold", "Maturity level"),
    ))),
    node((0, 1), stack(spacing: 0pt, ..levels.map(level-label))),
    ..pillars.enumerate().map(((index, pillar)) => node((index + 1, 0), pillar-header(index, pillar))),
    ..pillars.enumerate().map(((index, pillar)) => node((index + 1, 1), capability-column(index, pillar))),
  )

  #v(6pt)
  #text(palette.muted, size: 9pt)[Highlighted bars show example capability components.]
]
