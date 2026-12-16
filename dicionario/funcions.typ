//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
// Aqui atópanse as funcións de Typst que xeran contido ou cambian estilo
// Inclúense
//
// Para o PDF:
//     crear_cabeceira()      -> función auxiliar para crear as cabeceiras
//     crear_pe()             -> función auxiliar para crear os pes de páxina
//     estilo_xeral_pdf()     -> estilo xeral para o PDF (lingua, script, bind, metadatos, etc.)
//     estilo_termos()        -> aplica estilo aos termos do dicionario
//     estilo_vocabulario()   -> aplica estilo ao vocabulario trilingüe
//     crear_pdf()            -> xunta todo e xera o PDF
//
// Para o borrador en HTML:
//     estilo_borrador() -> aplica o estilo para o borrador en HTML
//     crear_borrador()  -> crea os ficheiros do borrador en HTML
//
// Funcións para introducir a información terminolóxica:
//     termo()       -> un termo individual
//     letra()       -> letras novas
//     vocabulario() -> tríos de palabras en varias linguas
//
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#import("/datos.typ"): informacion_dicionario as datos


// Estilo xeral do PDF, que aplica a TODO o documento
#let estilo_xeral_pdf(doc) = {
    set document(
        title       : "Dicionario de Física",
        author      : datos.autoria,
        description : "Segunda edición do Dicionario de Física. Inlúe case 5000 termos en galego cas súas respectivas definicións, e tamén as traduccións ao Castelán e Inglés",
        keywords    : ("dicionario","vocabulario","física","divulgación","galego"),
        date        : datetime.today()
    )
    set page(
        paper   : "a4",
        binding : left
    )
    set text(
        size      : 11pt,
        font      : "Common Serif",
        weight    : 450,
        lang      : "gl", // https://en.wikipedia.org/wiki/ISO_639
        fallback  : false,
        style     : "normal",
        features  : (liga : 1, kern : 1), // https://en.wikipedia.org/wiki/List_of_typographic_features
        region    : "ES", // https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2
        script    : "latn", // https://en.wikipedia.org/wiki/ISO_15924
        dir       : ltr, // dirección do texto, de esquerda a dereita
    )
    show math.equation: set text(font: "Libertinus Math")
    doc
}


// Variable para gardar a lista de termos, úsase máis adiante para as cabeceiras do PDF
#let _termos_cache = state("termos_cache", none)
// Función que crea as cabeceiras. Primeiro comproba a lista de termos e se
// está baleira, énchea. Logo reúsase dita lista sen volver calculala.
#let crear_cabeceira() = context {
    // Se a caché está baleira, engadímoslle os termos
    if _termos_cache.get() == none {
        let termos = query(heading.where(level: 3))
        _termos_cache.update(_ => termos)
    // Unha vez non esté baleira
    } else if _termos_cache.get() != none {
        let termos_aqui = _termos_cache
            .get() // collemos o valor dos termos gardado na caché
            // filtramos as que están na páxina actual
            .filter(h2 => here().page() == h2.location().page())
        // Páxina actual
        let num = counter(page).get().first()
        // se non hai termos na páxina actual (pouco probable)
        if termos_aqui.len() == 0 { return none }
        else  {
            // Páxinas pares (esquerda)
            if calc.even(num) {
                align(left, box[#move(dx: -2em, smallcaps[*#termos_aqui.first().body*])])
            // Páxinas impares (dereita)
            } else if calc.odd(num) {
                align(right, box[#move(dx: 2em, smallcaps[*#termos_aqui.last().body*])])
            }
        }
    }
}


// Función para crear os pes de páxina, cos números
#let crear_pe() = context {
    let num = counter(page).get().first()
    if calc.even(num) { align(left, [*#num*]) }
    else { align(right, [*#num*]) }
}

// Función que aplica o estilo aos termos do PDF
#let estilo_termos(doc) = {
    pagebreak(to: "odd")
    counter(page).update(1)
    set page(
        margin  : (outside: 2cm, inside: 1cm, top: 1.5cm, bottom: 1.5cm),
        header  : crear_cabeceira(),
        footer  : crear_pe()
    )
    set par(justify: true, first-line-indent: 0pt)
    show image: rect.with(inset: 1pt, radius: 2pt, stroke: 0.5pt + luma(60%))
    set image(width: 100%)
    // Ligazóns. Por agora, so as uso para as palabras relacionadas. Por exemplo,
    // relacionadas = ["pataca", "caldo"], as cales son ligazóns automáticos aos termo
    // "pataca" e "caldo". Pode pasar que a lista de relacionadas esté mal escrita, que
    // os propios termos estén mal escritos, non estean ou incluso estean duplicados.
    // Uso cores distintas para poder ver ben os casos.
    show link: it => {
        // obtemos cantos destinos ten o ligazón
        let n = query(it.dest).len()
        if n == 1      { text(fill: rgb("#000000"),[_#it;_]) }          // o termo está unha vez
        else if n == 0 { text(fill: rgb("#AA0000"),[_#str(it.dest)_]) } // o termo non está (ou está mal escrito)
        else if n > 1  { text(fill: rgb("#00AA00"),[_#str(it.dest)_]) } // está máis dunha vez
    }
    show heading.where(level: 2): set text(size: 11pt) // termos (headings de nivel 2)
    set columns(gutter: 1cm)
    heading(depth: 1, hide[Termos])
    show: columns
    doc
}


// Estilo para o anexo final do vocabulario trilingüe
#let estilo_vocabulario(doc) = {
    set page(
        margin  : (outside: 2cm, inside: 1cm, top: 1.5cm, bottom: 1.5cm),
        footer  : crear_pe(),
        header  : context {
            let n = counter(page).get().first()
            let bloque = block(
                width: 100%+2em,
                grid(
                    columns: (50%, 50%),
                    rows   : (1em, 3pt),
                    align  : (left, right),
                    grid.cell(
                        x: if calc.even(n) {0} else {1}, y: 0,
                        smallcaps[Vocabulario]
                    ),
                    grid.cell(
                        x: if calc.even(n) {0} else {1}, y: 1,
                        line(length: 50%, stroke: 0.6pt)
                    )
                )
            )
            if calc.even(n) { set align(right); bloque }
            else            { set align(left); bloque}
        }
    )
    set par(justify: false, first-line-indent: 0pt)
    show link: it => {
        // obtemos cantos destinos ten o ligazón
        let n = query(it.dest).len()
        if n == 1      { text(fill: rgb("#000000"), it) }           // o termo está unha vez
        else if n == 0 { text(fill: rgb("#AA0000"), str(it.dest)) } // o termo non está (ou está mal escrito)
        else if n > 1  { text(fill: rgb("#00AA00"), str(it.dest)) } // está máis dunha vez
    }
    set columns(gutter: 2cm)
    heading(depth: 1, hide[Vocabulario])
    show: columns
    doc
}


// Xunta todas as partes do dicionario e xera o PDF, aplicando os estilos
// correspondentes a cada unha das partes.
#let crear_pdf(
    portada        : true,
    dereitos       : true,
    agradecementos : true,
    termos         : true,
    vocabulario    : true,
    bibliografia   : true,
    contraportada  : true
) = {

    show: estilo_xeral_pdf

    if portada        { include("/partes/portada.typ") }
    if dereitos       { include("/partes/dereitos.typ") }
    if agradecementos { include("/partes/agradecementos.typ") }

    if termos {
        show: estilo_termos
        include("/xerados/typst/termos.typ")
    }

    if vocabulario {
        show: estilo_vocabulario
        include("/xerados/typst/vocabulario.typ")
    }

    if bibliografia  { include("/partes/bibliografia.typ") }
    if contraportada { include("/partes/contraportada.typ") }
}


// Función que aplica o estilo ao borrador en HTML
#let estilo_borrador(doc) = {
    // envolvemos as figuras para que sexan frames
    show figure: html.frame
    // Mesmo apaño para os ligazóns das palabras relacionadas ca no caso PDF.
    // A diferenza é que dependendo dos casos, envolvo as palabras cun 'html.span(class: ...)'
    // para poder colorealas despois con 'estilo.css'
    show link: it => {
        let n = query(it.dest).len()
        if n == 1      { html.span(class: "dest-1", [_#it;_]) }
        else if n == 0 { html.span(class: "dest-0", [_#str(it.dest)_]) }
        else if n > 1  { html.span(class: "dest-2", [_#str(it.dest)_]) }
    }
    html.html(
        {
            html.head(
                {
                    html.meta(charset: "utf-8")
                    html.title[Dicionario]
                    html.style(read("/estilo.css"))
                }
            )
            html.body(html.main(doc))
        }
    )
}


// Usa o estilo do borrador e xera os ficheiros HTML e OTF (fontes)
#let crear_borrador(
    termos      : true,
    vocabulario : true
) = {
    document(
        "/dicionario.html",
        {
            show: estilo_borrador
            if termos {
                include("/xerados/typst/termos.typ")
            }
            // :FACER: link no HTML para o vocabulario
            if vocabulario {
                include("/xerados/typst/vocabulario.typ")
            }
        }
    )
    asset("/fontes/CommonSerif-VF.ttf", read("/fontes/CommonSerif/CommonSerif-VF.ttf", encoding: none))
    asset("/fontes/CommonSerif-Italic-VF.ttf", read("/fontes/CommonSerif/CommonSerif-Italic-VF.ttf", encoding: none))
    asset("/fontes/LibertinusMath-Regular.otf", read("/fontes/Libertinus/LibertinusMath-Regular.otf", encoding: none))
}


// Función que se usa para un termo individual, como:
// #termo(
//     denominacion: "aberración",
//     acepcions: (
//         (
//             definicion : [En astronomía, ...],
//             simbolo    : none,
//             sinonimos  : none
//         ),
//         (
//             definicion : [En óptica, ... ],
//             simbolo    : none,
//             sinonimos  : none
//         ),
//     ),
//     relacionadas: ("aberración cromática", "aberracións xeométricas", "sistema óptico",),
// )
#let termo(
    denominacion : none,
    acepcions    : none,
    relacionadas : none
) = context {
    // Caso de xerar un PDF
    if target() == "paged" {
        // O termo, movido un chisco á esquerda
        box[#move(dx: -1em, [#heading(depth: 3, denominacion)#label(denominacion)])]
        // iteramos polas distintas acepcións
        for (i, acepcion) in acepcions.enumerate(start: 1) {
            let d = acepcion.definicion
            let s = acepcion.simbolo
            {
                if i > 1 { [ ] } // espazo para antes dos 2., 3., etc
                // O número da acepción
                if acepcions.len() > 1 { strong[#i. ] }
                // Os sinónimos
                if acepcion.sinonimos != none { [Sinónimos: _#acepcion.sinonimos.join("; ")_. ] }
                // O símbolo
                if s != none {[Símbolo: #s. ]}
                // A definición
                d
                // As fontes. Fai a referencia, pero non a mostra.
                if acepcion.fontes.len() > 0 [#acepcion.fontes.map(f => cite(label(f), form: none)).join()]
            }
        }
        // As palabras relacionadas
        if relacionadas != none {
            linebreak()
            // mapeamos cada palabra a un ligazón ao termo correspondente, e unimos o array final con "; "
            [*Véxase*: #relacionadas.map(r => link(label(r), r)).join("; ").]
        }
    // Caso de xerar o borrador en formato HTML
    } else if target() == "html" { // HTML porque isto está dentro de dicionario.html
        html.div(
            class: "acepcions",
            {
                linebreak()
                // O termo
                html.div(
                    class: "termo",
                    html.strong([#heading(depth: 3, denominacion)#label(denominacion)])
                )
                // As acepcions
                for (i, acepcion) in acepcions.enumerate(start: 1) {
                    let d = acepcion.definicion
                    let s = acepcion.simbolo
                    html.div(
                        class: "acepcion",
                        {
                            // Números das acepcións
                            if acepcions.len() > 1 { strong[#i.] }
                            // Sinónimos
                            if acepcion.sinonimos != none {
                                html.div(
                                    class: "sinonimos",
                                    [Sinónimos: _#acepcion.sinonimos.join("; ")_]
                                )
                            }
                            // Símbolo
                            if s != none {[Símbolo: #s.]}
                            // A definición
                            d
                        }
                    )
                }
                // As palabras relacionadas
                if relacionadas != none {
                    html.div(
                        class: "relacionadas",
                        {
                            linebreak()
                            [Véxase: #relacionadas.map(r => link(label(r), r)).join("; ").]
                        }
                    )
                }
            }
        )
    }
}


// Función para mostrar unha nova letra, simplemente '#letra("S")'
#let letra(letra) = context {
    if target() == "paged" {
        block(
            inset  : (top: 1em, bottom: 1em),
            outset : (left: 1em),
            width  : 100%,
            stroke : 2pt + luma(60%),
            radius : 5pt,
            heading(depth: 2, text(size: 2em, fill: luma(60%), letra))
        )
    } else if target() == "html" {
        html.div(
            class: "nova-letra",
            {
                heading(depth: 2, strong(letra))
            }
        )
    }
}


// Función para o vocabulario trilingüe, úsase como
// #vocabulario(
//     gl: "Abbe, invariante de",
//     es: "versión en castelán",
//     en: "versión en inglés"
// )
#let vocabulario(
    gl: none,
    es: none,
    en: none,
) = context {
    // :FACER: engadir tex(lang: "es/en")
    if target() == "paged" {
    // :FACER: ao ter os contidos finais, engadir 'asserts'
        block(
            [
                #text(size: 1.1em, [*#link(label(gl), gl)*])\
                es: _#es;_\
                en: _#en;_
                #v(1em)
            ]
        )
    } else if target() == "html" {
        html.div(
            class: "vocabulario",
            {
                html.div(class: "vocabulario-gl", [*#link(label(gl), gl)*])
                html.div(class: "vocabulario-es", [es: _#es;_])
                html.div(class: "vocabulario-en", [en: _#en;_])
                linebreak()
            }
        )
    }
}
