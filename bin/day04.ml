let inputs = Advent.read_lines "inputs/day04"
(* let inputs = Advent.read_lines "inputs/04-test" *)

(* PART ONE *)
(* What is the total number of required instructions? *)

(* Printer simulation *)
let printer instr len =
  let cost = String.length instr in
  String.init len (fun i -> instr.[i mod cost])

let check_instr barcode instr =
  let r = String.replace_all ~sub:"?" ~by:"." barcode |> Str.regexp in
  let s = printer instr @@ String.length barcode in
  Str.string_match r s 0

(* first valid is smallest *)
let smallest_len barcode =
  let len = String.length barcode in

  (* something like check instr length *)
  let possible k =
    let slots = Array.make k ' ' in
    let rec fill_slots i =
      if i >= len then true
      else if barcode.[i] = '?' then fill_slots (i + 1)
      else
        let rest = i mod k in
        (* we apparently need begin/end when branching with unit *)
        if slots.(rest) = ' ' then begin
          slots.(rest) <- barcode.[i];
          fill_slots (i + 1)
        end
        (* here the contradiction happens by && *)
          else slots.(rest) = barcode.[i] && fill_slots (i + 1)
    in
    fill_slots 0
  in

  let rec search k = if possible k then k else search (k + 1) in
  search 1

(* which lengths are possible? *)
let rec solve_len = function
  | [] -> 0
  | barcode :: lst -> smallest_len barcode + solve_len lst

(* PART TWO *)
let part_two = smallest_len (String.concat "" inputs)

let () =
  Printf.printf "%i\n" @@ solve_len inputs;
  Printf.printf "%i\n" @@ part_two

(* Printf.printf "%b\n" @@ check_instr "??b?" "bbbbb" *)
(* Printf.printf "%s\n" @@ printer "rgb" 10 *)
