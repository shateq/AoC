let inputs = Advent.read_lines "inputs/day03"

(* PART ONE *)
(* How many squares does this 141x141 map contain? *)

(* Could be needed to calculate matrix length from the first inputs element *)
(* it isn't a matrix, adress one cell by using matrix.(m).[n] *)
let matrix = Array.of_list inputs

(* let matrix = [| "#..#"; ".##."; ".##."; "#..#" |] *)
let len = Array.length matrix

(* I don't know if it's gonna be fast but I'd loop over
   a Matrix which is 'a array array in Ocaml btw
   until the first # and then verify for square (without loops)
   Then go to the next columns, after the last columns we begin 
   but from the second row: m x n *)
let rec count_squares m n : int =
  (* both edges covered *)
  if m >= len then 0
  else if n >= len then count_squares (m + 1) 0
  else
    let row : string = matrix.(m) in

    if row.[n] <> '#' then count_squares m (n + 1)
    else
      let verify_square dist =
        m + dist < len
        (* check if its not out of bounds *)
        && row.[n + dist] = '#'
        && matrix.(m + dist).[n] = '#'
        && matrix.(m + dist).[n + dist] = '#'
      in

      (* we look for another one *)
      let rec scan_at i =
        match String.index_from_opt row i '#' with
        | None -> 0 (* no more in row *)
        | Some index ->
            (if verify_square (index - n) then 1 else 0) + scan_at (index + 1)
      in

      scan_at (n + 1) + count_squares m (n + 1)

(* PART TWO *)

let () = Printf.printf "%i\n" @@ count_squares 0 0

(* let rec print_multiline = function *)
(*   | [] -> () *)
(*   | h :: t -> *)
(*       Printf.printf "%s\n" h; *)
(*       print_multiline t *)
(* let print_multiline' str = Str.split (Str.regexp "\n") str |> print_multiline *)
