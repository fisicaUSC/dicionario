# Este é un "pequeno" filtro de JQ que usei para completar os campos de info de
# todos os termos automaticamente con valores baleiros. Basicamente o que fai é
# reconstruír os obxectos do array principal un a un pero con campos novos. Xa
# non debería usarse para nada, pero deixoo por aquí no caso de que teña que
# tornar esta contribución e refacer algo disto

[
    .[] |
    {
        termo: .termo,
        ten_ecuacions: .ten_ecuacions,
        ten_figuras: .ten_figuras,
        relacionadas: .relacionadas,
        acepcions: [
            .acepcions[] |
            {
                areas: [],
                lingua: {
                    gl:{
                        Denominacion          : .lingua.gl.termo,
                        VarianteXeografica    : "",
                        Definicion            : .lingua.gl.definicion,
                        Simbolo               : .lingua.gl.simbolo,
                        Sinonimos             : .lingua.gl.sinonimos,
                        Fontes                : ["dicfb"],
                        Feminino              : "",
                        Xenero                : "",
                        Numero                : "",
                        TipoDenominacion      : "",
                        ValorNormativo        : "",
                        ClasePalabra          : "",
                        Rexistro              : "",
                        TipoAbreviacion       : "",
                        CodLingua             : "GL",
                        AtributoTemporal      : "",
                        AtributoPropiedade    : "",
                        AtributoPlanificacion : ""
                    },
                    en:{
                        Denominacion          : "",
                        VarianteXeografica    : "",
                        Definicion            : "",
                        Simbolo               : "",
                        Sinonimos             : [],
                        Fontes                : [],
                        Feminino              : "",
                        Xenero                : "",
                        Numero                : "",
                        TipoDenominacion      : "",
                        ValorNormativo        : "",
                        ClasePalabra          : "",
                        Rexistro              : "",
                        TipoAbreviacion       : "",
                        CodLingua             : "EN",
                        AtributoTemporal      : "",
                        AtributoPropiedade    : "",
                        AtributoPlanificacion : ""
                    },
                    es:{
                        Denominacion          : "",
                        VarianteXeografica    : "",
                        Definicion            : "",
                        Simbolo               : "",
                        Sinonimos             : [],
                        Fontes                : [],
                        Feminino              : "",
                        Xenero                : "",
                        Numero                : "",
                        TipoDenominacion      : "",
                        ValorNormativo        : "",
                        ClasePalabra          : "",
                        Rexistro              : "",
                        TipoAbreviacion       : "",
                        CodLingua             : "ES",
                        AtributoTemporal      : "",
                        AtributoPropiedade    : "",
                        AtributoPlanificacion : ""
                    },
                }
            }
        ]
    }
]
