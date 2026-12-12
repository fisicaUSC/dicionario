# Dicionario de Física

Os contidos deste proxectos están suxeitos á licencia [[`CC BY-NC-SA 4.0`](https://creativecommons.org/licenses/by-nc-sa/4.0/)], con respaldo da Universidade de Santiago de Compostela e no seu nome, o Servizo de Normalización Lingüística.

Para calquera dúbida sobre este código, contactar con _Deivis_ na Facultade de Física da USC (correo nas contribucións de git).

## Que temos neste repositorio

Neste repositorio gárdanse os contidos do **Dicionario de Física** en formato JSON, orixinalmente da Editorial Bahía, para súa reedición e distribución da información terminolóxica por outras fontes. Inclúese o código necesario para filtrar o contido orixinal en formato DOCX, os ficheiros de estilo e diversos trebellos para xerar un PDF novo e tamén unha previsualización dos contidos en formato HTML.

> [!NOTE]
> Orixinalmente, os contidos eran ficheiros DOCX, e o paso `DOCX -> JSON` por degraza non é 100% correcto polo que precisa traballo manual. Actualmente estamos a realizar dito traballo, e os resultados en PDF ou noutro formato non son publicables.

> [!NOTE]
> Os contidos están en [RI.json](./RI.json), onde RI significa *Representación Intermedia*, xa que probablemente este non sexa o formato final onde gardar os contidos.

## Dependencias
- Para todo, [[Make](https://www.gnu.org/software/make/)]
- Para diversas operacións (`json -> typst`, contar termos, etc.), [[jq](https://jqlang.org/manual/)]
- Para validar os contidos en formato JSON, Python, usando [[uv](https://docs.astral.sh/uv/)]
- Para compilar o dicionario, [[typst](https://github.com/typst/typst)]

## Como compilar o proxecto

Poden xerarse os contidos en formato Typst a partir do JSON
```bash
make termos      # xera a lista de termos
make vocabulario # xera a lista de vocabulario trilingüe
```
o cal xera `dicionario/xerados/typst/termos.typ` e `dicionario/xerados/typst/vocabulario.typ` respectivamente.

Pode xerarse unha **previsualización** dos contidos en formato HTML usando
```bash
make borrador
```
o cal crea `dicionario/xerados/html/*` e comparte ditos ficheiros en `127.0.0.1:3000/dicionario.html`. Moi útil para ir corrixindo cousas.

Pode xerarse un PDF usando
```bash
make pdf # usar METODO=watch para a compilación continuada
```
o cal crea `dicionario/xerados/pdf/dicionario.pdf`. Crea automaticamente os termos e o vocabulario se non existe. O formato e estilo son temporais.

Ademais, engádense varias regras algo útiles:
```bash
make validar # valida o JSON co seu esquema
make contar  # usa un filtro de JQ para contar os termos
make limpar  # elimina os ficheiros produto da compilación
```

## Información dos termos

A información atópase en [RI.json](./RI.json), e sigue o esquema (véxase [JsonSchema](https://json-schema.org/specification)) especificado en [trebellos/esquema_RI.json]. O esquema está feito de certo para poder incluír toda a información terminolóxica de distintos termos en varias linguas, e aseméllase lixeiramente (pero non é igual) á especificación TBX. Pode verse un exemplo pequeno e máis sinxelo de ler en [trebellos/exemplo_RI.json](./trebellos/exemplo_RI.json).

### Termos individuais

Os contidos teñen a estrutura dun array, onde cada elemento contén a información completa dun termo. Cada elemento ten esta forma:
```json
{
  "termo": "variables ocultas",
  "acepcions": [],
  "relacionadas": []
  "ten_ecuacions": false,
  "ten_figuras": true
}
```

- `termo`: O propio termo, non pode estar repetido.
- `relacionadas`: Unha lista de posibles palabras relacionadas. É global ao termo, non ás acepcións individuais. Isto tenta asemellarse ao modelo da RAG, onde ao buscar unha palabra nos aparece unha serie de termos relacionados.
- `ten_ecuacions/ten_figuras`: Valores de verdade para poder extraer termos dependendo de se teñen ou non ecuacións ou figuras nalgunha parte da súa información (normalmente na definición).
- `acepcions`: Un array onde cada elemento ten a información sobre cada posible acepción para as distintas linguas.

### Acepcións

O array `acepcions` ten obxectos desta forma:

```json
{
  "areas": ["área tematica 1", "área temáica 2", "..."],
  "lingua": {
    "gl" : {...},
    "en" : {...},
    "es" : {...},
  }
}
```

A información específica para cada termo está dentro das chaves omitidas `{...}` as cales son obxectos da forma:

```json
{
    "Denominacion"         : "Variables ocultas",
    "VarianteXeografica"   : "Variábels ocultas",
    "Definicion"           : "Nome que designa... $ a = int_0^x y d y $",
    "Simbolo"              : "$alpha$",
    "Sinonimos"            : ["un sinónimo", "outro"],
    "Fontes"               : ["RAG", "A librería de Babel"],
    "Feminino"             : "termo en feminino",
    "Xenero"               : "m",
    "Numero"               : "s",
    "TipoDenominacion"     : "princ.",
    "ValorNormativo"       : "PFRD",
    "ClasePalabra"         : "fs",
    "Rexistro"             : "t",
    "TipoAbreviacion"      : "comp",
    "CodLingua"            : "GL",
    "AtributoTemporal"     : "",
    "AtributoPropiedade"   : "",
    "AtributoPlanificacion": ""
}
```

Os valores posibles son:
- `Denominacion`: O propio termo, na lingua correspondente. Unha cadea de texto arbitraria.
- `VarianteXeografica` : Posible variante do termo noutras rexións da mesma lingua. Unha cadea de texto arbitraria.
- `Definicion`: A definición específica da acepción actual. Unha cadea de texto arbitraria.
- `Simbolo`: Símbolo que representa o termo, de habelo. Por exemplo, `$angstrom$`, o cal renderizado en Typst é o símbolo correcto do termo _angstrom_.
- `Sinonimos`: Unha lista de sinónimos. Cada elemento é unha cadea de texto arbitraria.
- `Fontes`: Unha lista das fontes de información para o termo e acepción actual. Cada elemento é unha cadea de texto arbitraria.
- `Feminino`: Versión en feminino do termo. Unha cadea de texto arbitraria.
- `Xenero`: Xénero do termo, unha cadea de texto curta destas opcións:
  - `m`: masculino
  - `f`: feminino
  - `m/f`: non binario
  - `n`: neutro
- `Numero`: cardinalidade do termo. Unha cadea de texto curta de entre as seguintes opcións:
  - `s`: singular
  - `p`: plural
- `TipoDenominacion`: unha cadea curta destas opcións:
  - `prin.`: denominación principal
  - `sin.`: a denominación é un sinónimo
  - `var.`: a denominación é unha variante
- `ValorNormativo`: Preferencias de uso do termo. Unha cadea de entre estas opcións:
  - `PFRD`: variante preferida
  - `ADMT`: variante admitida
  - `RXTD`: variante rexeitada
- `ClasePalabra`: O tipo de palabra que é. Unha cadea de entre as seguintes opcións:
  - `s`: substantivo
  - `a`: adxectivo
  - `av`: adverbio
  - `vi`: verbo intransitivo
  - `vt`: verbo transitivo
  - `fpp`: frase preposicional
  - `fs`: frase substantiva
  - `l_la`: locución latina
  - `lav`: locución adverbial
  - `v`: verbo
  - `vp`: verbo pronominal
  - `ls`: locución substantiva
  - `la`: locución adxectiva
  - `lv`: locución verbal
  - `pref`: prefixo
  - `lpp`: locución preposicional
  - `ix`: interxección
  - `clau`: cláusula
- `Rexistro`: Unha cadea de texto de entre as seguintes:
  - `t`: rexistro técnico
  - `p`: rexistro popular
  - `v`: rexistro vulgar
  - `n`: rexistro neutro
  - `e`: rexistro empresa
- `TipoAbreviacion`: Unha cadea curta de entre:
  - `abrev`: forma abreviada
  - `sg`: sigla
  - `comp`: forma completa
  - `acurt`: acurtamento
  - `acr`: acrónimo
- `CodLingua`: Un código que determina a lingua do termo. Unha cadea curta destas posibilidades:
  - `GL`: galego
  - `ES`: español
  - `EN`: inglés
- `AtributoTemporal`: Uso temporal do termo. Unha cadea curta das seguintes opcións:
  - `antigo`: termos antigos
  - `obsoleto`: termos obsoletos
- `AtributoPropiedade`: Pertenza a unha marca rexistrada. Unha cadea curta, cun so valor posible:
  - `trademark`: se o termo pertence a unha marca rexistrada.
- `AtributoPlanificacion`: Uso do termo no proxecto. Unha cadea de texto destas opcións:
  - `RCMDA`: recomendada
  - `PRPST`: proposta
  - `NODEN`: nova denominación
  - `RXTAD`: rexeitada

Moitas destas entradas aceptan como valor unha cadea de texto baleira, `""`. A información para o Español e Inglés tamén está, en xeral, baleira. Está feito ca idea de permitir a inclusión de máis información no futuro.

## Filtros relevantes de `jq`

Agora unha lista de filtros útiles para usar con `jq`. Polo xeral devolven un array de obxectos semellante aos contidos, pero restrinxidos a certas condicións. Dependendo do caso pode encaixarse algún filtro posterior coma `.[].termo` para obter os propios termos e non os obxectos. Depende de cada caso.

Que termos teñen figuras
```bash
jq 'map(select(.ten_figuras == true))' RI.json
```

Termos dun xénero específico
```bash
jq 'map(select(.acepcions[].lingua.gl.xenero == "f"))' RI.json
```

O resto de filtros para os outros atributos son equivalentes, mudando `xenero` por `Atributo...` como corresponda.
