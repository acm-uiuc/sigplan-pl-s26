{
type token =
  | Tok
  | EOF

let string_of_token = function
  | Tok -> "TOK"
  | EOF -> "EOF"
}

rule token = parse
  | eof { EOF }
  | _ { Tok }
