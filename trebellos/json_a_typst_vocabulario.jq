# O que fai isto é xerar texto en formato Tyspt a partires do JSON, é dicir:
#
# {"termo": "...", "acepcions": [{"lingua": {"gl":{"Denominacion":"en galego"}}}]}
# --->
# #vocabulario(
#     gl: "en galego",
#     es: "en castelán",
#     en: "en inglés"
# )


"#import(\"/funcions.typ\"): *\n",
(
.[]
  | .acepcions[0] # :FACER: ignoramos varias acepcions..?
  | .lingua
  |
"#vocabulario(
    gl: \(.gl.Denominacion | @json),
    es: \(if .es.Denominacion != "" then .es.Denominacion | @json else "none" end),
    en: \(if .en.Denominacion != "" then .en.Denominacion | @json else "none" end)
)"
)
