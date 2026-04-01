{
  open Parser
  exception LexError of string

  let string_of_token = function
    | LET -> "LET"
    | BE -> "BE"
    | CHANGE -> "CHANGE"
    | TO -> "TO"
    | IF -> "IF"
    | IS -> "IS"
    | BEGIN -> "BEGIN"
    | END -> "END"
    | LOOP -> "LOOP"
    | BREAK -> "BREAK"
    | FUNCT -> "FUNCT"
    | TAKES -> "TAKES"
    | RETURNS -> "RETURNS"
    | CALL -> "CALL"
    | WITH -> "WITH"
    | AS -> "AS"
    | THAT -> "THAT"
    | ARISE -> "ARISE"
    | MEMBER -> "MEMBER"
    | OF -> "OF"
    | PRODUCT -> "PRODUCT"
    | CONTAINS -> "CONTAINS"
    | SUM -> "SUM"
    | MATCH -> "MATCH"
    | RETURN -> "RETURN"
    | INT1 -> "INT1"
    | INT2 -> "INT2"
    | INT4 -> "INT4"
    | INT8 -> "INT8"
    | INTU1 -> "INTU1"
    | INTU2 -> "INTU2"
    | INTU4 -> "INTU4"
    | INTU8 -> "INTU8"
    | INT_LIT i -> Printf.sprintf "INT_LIT(%d)" i
    | IDENT s -> Printf.sprintf "IDENT(%s)" s
    | PLUS -> "PLUS"
    | MINUS -> "MINUS"
    | STAR -> "STAR"
    | SLASH -> "SLASH"
    | COMMA -> "COMMA"
    | EOF -> "EOF"
}

let digit = ['0'-'9']
let alpha = ['a'-'z' 'A'-'Z' '_']
let alnum = alpha | digit
let ws = [' ' '\t' '\r']

rule token = parse
  | ws+         { token lexbuf }
  | '\n'        { token lexbuf }

  | digit+ as n { INT_LIT (int_of_string n) }

  | "let"       { LET }
  | "be"        { BE }
  | "change"    { CHANGE }
  | "to"        { TO }
  | "if"        { IF }
  | "is"        { IS }
  | "begin"     { BEGIN }
  | "end"       { END }
  | "loop"      { LOOP }
  | "break"     { BREAK }
  | "funct"     { FUNCT }
  | "takes"     { TAKES }
  | "returns"   { RETURNS }
  | "call"      { CALL }
  | "with"      { WITH }
  | "as"        { AS }
  | "that"      { THAT }
  | "arise"     { ARISE }
  | "member"    { MEMBER }
  | "of"        { OF }
  | "product"   { PRODUCT }
  | "contains"  { CONTAINS }
  | "sum"       { SUM }
  | "match"     { MATCH }
  | "return"    { RETURN }

  | "intu1"     { INTU1 }
  | "intu2"     { INTU2 }
  | "intu4"     { INTU4 }
  | "intu8"     { INTU8 }
  | "int1"      { INT1 }
  | "int2"      { INT2 }
  | "int4"      { INT4 }
  | "int8"      { INT8 }

  | alpha alnum* as id { IDENT id }

  | '+'         { PLUS }
  | '-'         { MINUS }
  | '*'         { STAR }
  | '/'         { SLASH }
  | ','         { COMMA }

  | eof         { EOF }

  | _ as c      { raise (LexError (Printf.sprintf "Unexpected character: %c" c)) }
