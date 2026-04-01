(* Reads from a file and runs the lexer/parser on it *)

let run_parser lexbuf =
  try Parser.main Lexer.token lexbuf with
  | Parser.Error ->
    let pos = lexbuf.Lexing.lex_curr_p in
    Printf.fprintf
      stderr
      "Parse error at line %d, column %d\n"
      pos.pos_lnum
      (pos.pos_cnum - pos.pos_bol + 1);
    exit 1
;;

let process_file input_path =
  let chan = open_in input_path in
  try
    let lexbuf = Lexing.from_channel chan in
    (* First, let's just run the parser *)
    run_parser lexbuf;
    print_endline "Parsing successful!";
    close_in chan
  with
  | Lexer.LexError msg ->
    close_in_noerr chan;
    prerr_endline ("Lexer error: " ^ msg);
    exit 1
  | exn ->
    close_in_noerr chan;
    raise exn
;;

let () =
  let input_path =
    if Array.length Sys.argv > 1 then
      Sys.argv.(1)
    else
      "test/input.txt"
  in
  if not (Sys.file_exists input_path) then (
    prerr_endline ("File not found: " ^ input_path);
    exit 1
  );
  process_file input_path
;;
