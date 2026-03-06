(* Reads from test/input.txt and runs lexer on it *)

let rec print_tokens lexbuf =
  match Lexer.token lexbuf with
  | Lexer.EOF -> print_endline (Lexer.string_of_token Lexer.EOF)
  | tok ->
    print_endline (Lexer.string_of_token tok);
    print_tokens lexbuf
;;

let print_file_tokens input_path =
  let chan = open_in input_path in
  try
    let lexbuf = Lexing.from_channel chan in
    print_tokens lexbuf;
    close_in chan
  with
  | exn ->
    close_in_noerr chan;
    raise exn
;;

let () =
  let input_path = "test/input.txt" in
  try print_file_tokens input_path with
  | Sys_error msg ->
    prerr_endline ("Failed to read " ^ input_path ^ ": " ^ msg);
    exit 1
;;
