

#let crit(r) = r.p * r.i

#let couleur-crit(c) = {
  if c >= 9 { rgb("#f87171") }
  else if c >= 6 { rgb("#fb923c") }
  else if c >= 3 { rgb("#fde047") }
  else { rgb("#86efac") }
}

// Matrice probabilité × impact
#let matrice-risques(risques) = {
  let cellule(p, i) = {
    let ids = risques.filter(r => r.p == p and r.i == i).map(r => r.id)
    block(width: 100%, height: 1.3cm, fill: couleur-crit(p * i), radius: 2pt,
      align(center + horizon, strong(ids.join(", "))))
  }
  grid(
    columns: (auto, 2.6cm, 2.6cm, 2.6cm),
    gutter: 3pt,
    align: center + horizon,
    ..for p in (3, 2, 1) {
      (strong[P = #p], ..(1, 2, 3).map(i => cellule(p, i)))
    },
    [], strong[I = 1], strong[I = 2], strong[I = 3],
  )
}

// Tableau détaillé, trié par criticité décroissante
#let tableau-risques(risques) = {
  set text(size: 8.5pt)
  table(
    columns: (auto, 1.4fr, auto, 1.5fr, 1.3fr),
    stroke: (x: none, y: 0.4pt + luma(200)),
    inset: 6pt,
    align: (center + horizon, left + horizon, center + horizon, left + horizon, left + horizon),
    fill: (_, y) => if y == 0 { luma(235) },
    table.header[*ID*][*Risque*][*Crit.*][*Prévention*][*Plan d'action*],
    ..for r in risques.sorted(key: r => -crit(r)) {
      (
        strong(r.id),
        [#r.nom \ #text(size: 7.5pt, fill: luma(110))[P = #r.p · I = #r.i]],
        table.cell(fill: couleur-crit(crit(r)))[*#crit(r)*],
        r.prev,
        r.plan,
      )
    },
  )
}