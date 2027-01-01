> [!WARNING]
> O proxecto inda está algo verde. O formato dos contidos (actualmente en JSON), o proceso de compilación, dependencias ou fluxo de traballo pode cambiar sen avisar.

> [!NOTE]
> Orixinalmente, os contidos eran ficheiros DOCX, e o paso `DOCX -> JSON` por degraza non é 100% correcto polo que precisa traballo manual. Actualmente estamos a realizar dito traballo, e os resultados en PDF ou noutro formato non son publicables.

> [!NOTE]
> Os contidos están en [RI.json](./RI.json), onde RI significa *Representación Intermedia*, xa que probablemente este non sexa o formato final onde gardar os contidos.

# Dicionario de Física

Os contidos deste proxectos están suxeitos á licencia [[`CC BY-NC-SA 4.0`](https://creativecommons.org/licenses/by-nc-sa/4.0/)], con respaldo da Universidade de Santiago de Compostela e no seu nome, o Servizo de Normalización Lingüística.

Para calquera dúbida sobre este código, contactar con _Deivis_ na Facultade de Física da USC (correo nas contribucións de git).

## Que temos neste repositorio

Neste repositorio gárdanse os contidos do **Dicionario de Física** en formato JSON, orixinalmente da Editorial Bahía, para súa reedición e distribución da información terminolóxica por outras fontes. Inclúese o código necesario para filtrar o contido orixinal en formato DOCX, os ficheiros de estilo e diversos trebellos para xerar un PDF novo e tamén unha previsualización dos contidos en formato HTML.

O fluxo de traballo _actual_ é o seguinte:
1. **`[ 525 / 4374: 12.0%]`** Limpar os contidos en formato JSON manualmente
2. **`[   0 / 4374:  0.0%]`** Engadir variantes en Español e Inglés, e outra información terminolóxica, traballo feito polo SNL. Para compartir os contidos con eles, usamos o formato YAML (véxase máis abaixo como xerar os contidos para o SNL)
3. **`[   0 / 4374:  0.0%]`** Facer unha clasificación temática dos contidos. Por un lado, fai falla unha clasificación _da física_ e por outro, implementala nos contidos _termo a termo_.

## Dependencias

### Obrigado
1. Para manexar o proceso de compilación, [[Make](https://www.gnu.org/software/make/)]
2. Para filtrar os contidos en JSON, [[jq](https://jqlang.org/manual/)]
3. Para compilar o dicionario, [[typst](https://github.com/typst/typst)]

### Opcional
1. Para validar os contidos en formato JSON, Python, usando [[uv](https://docs.astral.sh/uv/)]
2. Para xerar unha versión en YAML dos contidos, [[yq](https://github.com/mikefarah/yq)]
3. Para non perder a cordura ao comparar ficheiros de YAML, [[dyff](https://github.com/homeport/dyff)]

## Como compilar o proxecto

### Xerar o dicionario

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

### Xerar o contido en YAML para o SNL

O formato JSON é excepcionalmente robusto pero é bastante complexo de ler e modificar. Acordouse compartir o contido co Servizo de Normalización en formato YAML, que eles poden transformar e logo usar nos seus fluxos de traballo orixinais. Inclúese unha regra de make para xerar o YAML de todos os termos dunha letra específica:

```bash
make snl LETRA=s
```

Isto xera `dicionario/xerados/yaml/s.yaml`, o cal se lle pode enviar directamente ao SNL.

### Outras regras

Engádense varias regras por comodidade
```bash
make validar # valida o JSON co seu esquema
make contar  # usa un filtro de JQ para contar os termos
make limpar  # elimina os ficheiros produto da compilación
```

## Información dos termos

A información atópase en [RI.json](./RI.json), e sigue o esquema (véxase [JsonSchema](https://json-schema.org/specification)) especificado en [trebellos/esquema_RI.json](./trebellos/esquema_RI.json). O esquema está feito de cero para poder incluír toda a información terminolóxica de distintos termos en varias linguas, e aseméllase lixeiramente (pero non é igual) á especificación TBX. Pode verse un exemplo pequeno e máis sinxelo de ler en [trebellos/exemplo_RI.json](./trebellos/exemplo_RI.json).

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

<details>
<summary>Os valores posibles son:</summary>
<ul>
  <li>
    <code>Denominacion</code>: O propio termo, na lingua correspondente. Unha cadea de texto arbitraria.
  </li>
  <li>
    <code>VarianteXeografica</code> : Posible variante do termo noutras rexións da mesma lingua. Unha cadea de texto arbitraria.
  </li>
  <li>
    <code>Definicion</code>: A definición específica da acepción actual. Unha cadea de texto arbitraria.
  </li>
  <li>
    <code>Simbolo</code>: Símbolo que representa o termo, de habelo. Por exemplo,
    <code>$angstrom$</code>, o cal renderizado en Typst é o símbolo correcto do termo
    <em>angstrom</em>.
  </li>
  <li>
    <code>Sinonimos</code>: Unha lista de sinónimos. Cada elemento é unha cadea de texto arbitraria.
  </li>
  <li>
    <code>Fontes</code>: Unha lista das fontes de información para o termo e acepción actual. Cada elemento é unha cadea de texto arbitraria.
  </li>
  <li>
    <code>Feminino</code>: Versión en feminino do termo. Unha cadea de texto arbitraria.
  </li>
  <li>
    <code>Xenero</code>: Xénero do termo, unha cadea de texto curta destas opcións:
    <ul>
      <li>
        <code>m</code>: masculino
      </li>
      <li>
        <code>f</code>: feminino
      </li>
      <li>
        <code>m/f</code>: non binario
      </li>
      <li>
        <code>n</code>: neutro
      </li>
    </ul>
  </li>
  <li>
    <code>Numero</code>: cardinalidade do termo. Unha cadea de texto curta de entre as seguintes opcións:
    <ul>
      <li>
        <code>s</code>: singular
      </li>
      <li>
        <code>p</code>: plural
      </li>
    </ul>
  </li>
  <li>
    <code>TipoDenominacion</code>: unha cadea curta destas opcións:
    <ul>
      <li>
        <code>prin.</code>: denominación principal
      </li>
      <li>
        <code>sin.</code>: a denominación é un sinónimo
      </li>
      <li>
        <code>var.</code>: a denominación é unha variante
      </li>
    </ul>
  </li>
  <li>
    <code>ValorNormativo</code>: Preferencias de uso do termo. Unha cadea de entre estas opcións:
    <ul>
      <li>
        <code>PFRD</code>: variante preferida
      </li>
      <li>
        <code>ADMT</code>: variante admitida
      </li>
      <li>
        <code>RXTD</code>: variante rexeitada
      </li>
    </ul>
  </li>
  <li>
    <code>ClasePalabra</code>: O tipo de palabra que é. Unha cadea de entre as seguintes opcións:
    <ul>
      <li>
        <code>s</code>: substantivo
      </li>
      <li>
        <code>a</code>: adxectivo
      </li>
      <li>
        <code>av</code>: adverbio
      </li>
      <li>
        <code>vi</code>: verbo intransitivo
      </li>
      <li>
        <code>vt</code>: verbo transitivo
      </li>
      <li>
        <code>fpp</code>: frase preposicional
      </li>
      <li>
        <code>fs</code>: frase substantiva
      </li>
      <li>
        <code>l_la</code>: locución latina
      </li>
      <li>
        <code>lav</code>: locución adverbial
      </li>
      <li>
        <code>v</code>: verbo
      </li>
      <li>
        <code>vp</code>: verbo pronominal
      </li>
      <li>
        <code>ls</code>: locución substantiva
      </li>
      <li>
        <code>la</code>: locución adxectiva
      </li>
      <li>
        <code>lv</code>: locución verbal
      </li>
      <li>
        <code>pref</code>: prefixo
      </li>
      <li>
        <code>lpp</code>: locución preposicional
      </li>
      <li>
        <code>ix</code>: interxección
      </li>
      <li>
        <code>clau</code>: cláusula
      </li>
    </ul>
  </li>
  <li>
    <code>Rexistro</code>: Unha cadea de texto de entre as seguintes:
    <ul>
      <li>
        <code>t</code>: rexistro técnico
      </li>
      <li>
        <code>p</code>: rexistro popular
      </li>
      <li>
        <code>v</code>: rexistro vulgar
      </li>
      <li>
        <code>n</code>: rexistro neutro
      </li>
      <li>
        <code>e</code>: rexistro empresa
      </li>
    </ul>
  </li>
  <li>
    <code>TipoAbreviacion</code>: Unha cadea curta de entre:
    <ul>
      <li>
        <code>abrev</code>: forma abreviada
      </li>
      <li>
        <code>sg</code>: sigla
      </li>
      <li>
        <code>comp</code>: forma completa
      </li>
      <li>
        <code>acurt</code>: acurtamento
      </li>
      <li>
        <code>acr</code>: acrónimo
      </li>
    </ul>
  </li>
  <li>
    <code>CodLingua</code>: Un código que determina a lingua do termo. Unha cadea curta destas posibilidades:
    <ul>
      <li>
        <code>GL</code>: galego
      </li>
      <li>
        <code>ES</code>: español
      </li>
      <li>
        <code>EN</code>: inglés
      </li>
    </ul>
  </li>
  <li>
    <code>AtributoTemporal</code>: Uso temporal do termo. Unha cadea curta das seguintes opcións:
    <ul>
      <li>
        <code>antigo</code>: termos antigos
      </li>
      <li>
        <code>obsoleto</code>: termos obsoletos
      </li>
    </ul>
  </li>
  <li>
    <code>AtributoPropiedade</code>: Pertenza a unha marca rexistrada. Unha cadea curta, cun so valor posible:
    <ul>
      <li>
        <code>trademark</code>: se o termo pertence a unha marca rexistrada.
      </li>
    </ul>
  </li>
  <li>
    <code>AtributoPlanificacion</code>: Uso do termo no proxecto. Unha cadea de texto destas opcións:
    <ul>
      <li>
        <code>RCMDA</code>: recomendada
      </li>
      <li>
        <code>PRPST</code>: proposta
      </li>
      <li>
        <code>NODEN</code>: nova denominación
      </li>
      <li>
        <code>RXTAD</code>: rexeitada
      </li>
    </ul>
  </li>
</ul>
</details>

Moitas destas entradas aceptan como valor unha cadea de texto baleira, `""`. A información para o Español e Inglés tamén está, en xeral, baleira. Está feito ca idea de permitir a inclusión de máis información no futuro.

## Filtros relevantes de `jq`

Algúns filtros útiles para usar con `jq`. Polo xeral devolven un array de obxectos semellante aos contidos, pero restrinxidos a certas condicións. Dependendo do caso pode encaixarse algún filtro posterior coma `.[].termo` para obter os propios termos e non os obxectos. Depende de cada caso.

Que termos teñen figuras
```bash
jq 'map(select(.ten_figuras == true))' RI.json
```

Termos dun xénero específico
```bash
jq 'map(select(.acepcions[].lingua.gl.xenero == "f"))' RI.json
```

O resto de filtros para os outros atributos son equivalentes, mudando `xenero` por `Atributo...` como corresponda.
