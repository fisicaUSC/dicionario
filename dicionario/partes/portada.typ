#import("/datos.typ"): informacion_dicionario as datos

#set page(fill: cmyk(0%, 100%, 100%, 20%), margin: (outside: 1.5cm, inside: 1.5cm))
#set text(fill: white)
// A portada é un GRID de 4x1, con máis GRIDs adentro
#grid(
    columns : (100%),
    rows    : (20%, 40%, 20%, 20%),
    grid.cell( x:0,y:0, { set align(center + top); circle(stroke: white) }),
    grid.cell(
        x:0,y:1,
        grid(
            columns    : 100%,
            rows       : (2cm, 3pt, 4cm),
            row-gutter : 0.3cm,
            align      : (left, left + horizon, left),
            grid.cell( x:0, y:0, text(size: 2cm, [Dicionario])),
            grid.cell( x:0, y:1, line(length: 90%, stroke: 3pt + white)),
            grid.cell(
                x:0, y:2,
                grid(
                    rows: 1,
                    columns: 2,
                    grid.cell( x:0,y:0, text(size: 2cm, [#h(1cm)de])),
                    grid.cell( x:1,y:0, text(size: 4cm, stretch: 75%, [#h(1cm)Física]))
                )
            )
        )
    ),
    grid.cell(
        x:0, y:2,
        {
            set align(center + bottom)
            set text(size: 1.5em)
            datos.autoria.join("\n")
        },
    ),
    grid.cell( x:0,y:3, { set align(center + bottom); circle(stroke: white) })
)
