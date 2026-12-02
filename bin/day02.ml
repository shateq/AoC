let inputs = Advent.read_lines "inputs/day02"

(* PART ONE *)
(* roygbv -> 11 *)
(* vbgyor -> 30 *)
(* vvvvvv -> 35 *)

(* watch mod 6 *)
let char_of_position pos =
  match abs (pos mod 6) with
  | 0 -> 'r'
  | 1 -> 'o'
  | 2 -> 'y'
  | 3 -> 'g'
  | 4 -> 'b'
  | 5 -> 'v'
  | _ -> ' '

let rec travel position steps =
  match steps with
  | [] -> 0
  (* Looping the remaining steps *)
  | h :: t ->
      let next = if h = char_of_position position then t else h :: t in
      1 + travel (position + 1) next

let travel_program program = String.to_seq program |> List.of_seq |> travel 1

(* PART TWO *)
(* rybryb (16) -> rrbbyy (32) *)
(* vrvbvg (21) -> rvvvbg (33) *)
(* groovyyoyo (_) -> _ 55 *)
(* roygbvroygbvroygbv (_) -> _ 103 *)

let jumps = [ 'r'; 'v'; 'b'; 'g'; 'y'; 'o' ]

let rec optimize colour lst =
  if colour >= 6 then ""
  else
    (* find which char corresponds to the color, then check if colour is a member of our list *)
    let h = List.nth jumps colour in
    if List.mem h lst then
      let n = List.length @@ List.filter (fun ch -> ch = h) lst in
      String.make n h ^ optimize colour @@ List.filter (fun ch -> ch <> h) lst
    else optimize (colour + 1) lst

let optimize_program program =
  String.to_seq program |> List.of_seq |> optimize 0

let () =
  Printf.printf "%i\n" @@ travel_program @@ List.hd inputs;
  (* Printf.printf "%s\n" @@ optimize_program (List.hd inputs) *)
  Printf.printf "%i\n" @@ travel_program @@ optimize_program @@ List.hd inputs
