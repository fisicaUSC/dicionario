#import("/datos.typ"): informacion_dicionario as datos

#set page(fill: cmyk(0%, 100%, 100%, 20%), margin: (outside: 1.5cm, inside: 1.5cm))
#set text(fill: white)
// A portada é un GRID de 4x1, con máis GRIDs adentro
#grid(
    columns : (100%),
    rows    : (20%, 40%, 20%, 20%),
    // stroke  : 1pt + white,
    grid.cell( x:0,y:0, { set align(center + top); circle(stroke: white) }),
    grid.cell(
        x:0,y:1,
        grid(
            columns    : 100%,
            rows       : (2cm, 3pt, 4cm, 3pt, 2cm),
            row-gutter : 0.3cm,
            // stroke     : 1pt + black,
            grid.cell(
                x:0, y:0,
                {
                    set align(left + horizon)
                    text(
                        size     : 2cm,
                        weight   : 450,
                        font     : ("Libertinus Serif Initials", "Common Serif"),
                        fallback : false,
                        smallcaps[Dicionario],
                    )
                }
            ),
            grid.cell(
                x:0, y:1,
                {
                    set align(left + horizon)
                    line(length: 60%, stroke: 3pt + white)
                }
            ),
            grid.cell(
                x:0, y:2,
                {
                    set align(center + horizon)
                    grid(
                        rows    : 1,
                        columns : 2,
                        grid.cell(x:0,y:0, text(size: 2cm, [de])),
                        grid.cell(
                            x:1, y:0,
                            text(
                                size     : 4cm,
                                weight   : 450,
                                font     : ("Libertinus Serif Initials", "Common Serif"),
                                fallback : false,
                                smallcaps[Física],
                            )
                        )
                    )
                }
            ),
            grid.cell(
                x:0, y:3,
                {
                    set align(right + horizon)
                    line(length: 60%, stroke: 3pt + white)
                }
            ),
            grid.cell(
                x:0, y:4,
                {
                    set align(right + horizon)
                    text(
                        size     : 2cm,
                        weight   : 450,
                        font     : ("Libertinus Serif Initials", "Common Serif"),
                        fallback : false,
                        smallcaps[Galego]
                    )
                }
            ),
        )
    ),
    grid.cell(
        x:0, y:2,
        {
            set align(center + bottom)
            set text(
                size   : 1.5em,
                weight : 350,
                font   : "Roboto Slab",
            )
            datos.autoria.join("\n")
        },
    ),
    grid.cell( x:0,y:3, { set align(center + bottom); circle(stroke: white) })
)
