#let development-tasks-table(tasks, colors) = {
  set text(lang: "fr", size: 9.5pt)
    table(
        columns: (auto, 1fr, auto, auto),
        stroke: 0.4pt + luma(180),
        inset: 5pt,
        align: (center, left, left, center),
        table.header([*Code*], [*Tâche*], [*Module(s)*], [*Après*]),
        ..for (version, rows) in tasks {
            (
                table.cell(colspan: 4, fill: colors.at(version).darken(8%))[*#version*],
                ..for (code, task, modules, after) in rows {
                    (
                        table.cell(fill: colors.at(version))[*#code*],
                        task,
                        modules,
                        after,
                    )
                },
            )
        },
    )
}