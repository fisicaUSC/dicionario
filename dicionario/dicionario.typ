// Este é o ficheiro principal a compilar.
//
// Úsase con:
//     make pdf      -> xera o PDF
//     make borrador -> xera o borrador en HTML

#import("/funcions.typ"): *

#context {
    // No caso de compilar un PDF
    if target() == "paged" {
        crear_pdf(
            portada        : true,
            dereitos       : true,
            agradecementos : true,
            contidos       : true,
            vocabulario    : true,
            bibliografia   : true,
            contraportada  : true
        )
    // No caso de compilar o borrador en formato BUNDLE.
    // Ollo, un ficheiro individual pode ser HTML, PAGED, etc. no estilo dos
    // ficheiros hai que usar 'target() == html'
    } else if target() == "bundle" {
        crear_borrador(
            contidos    : true,
            vocabulario : true
        )
    }
}
