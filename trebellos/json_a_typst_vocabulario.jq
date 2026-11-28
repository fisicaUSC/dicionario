# O que fai isto é xerar texto en formato Tyspt a partires do JSON, é dicir:
#
# { "termo": "...", "acepcions": [{"lingua": {"gl":{...}}}]}
# --->
# #vocabulario(
#     gl: "ab-",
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
    gl: \(.gl.termo | @json),
    es: \(if .es.termo != null then .es.termo | @json else "none" end),
    en: \(if .en.termo != null then .en.termo | @json else "none" end)
)"
)
