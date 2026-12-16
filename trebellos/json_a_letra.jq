# Este é un pequeniño programa de 'JQ' que nos devolve as entradas que comezan
# por unha determinada letra. Para a letra 's', por exemplo:
# jq --arg LETRA s -f trebellos/json_a_letra.jq RI.json
[
    .[] |
    select(
        .termo
        | ascii_downcase
        | gsub("[áà]"; "a") # Todo isto pa ignorar maiúsculas e tils
        | gsub("[éè]"; "e")
        | gsub("[íì]"; "i")
        | gsub("[óò]"; "o")
        | gsub("[úù]"; "u")
        | startswith($LETRA) # $LETRA métese dende a invocación de JQ con '--arg LETRA s'
    )
]
