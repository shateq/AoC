let inputs = "[1->9] [oct] [*9] [3] [0->9] [bksp] [/2] [*8] [7]"
(* let inputs = "[9] [*9] [/2] [1->9] [oct] [bksp]" *)

(* PART ONE *)

(* int_of_char returns the ascii *)
let int_of_digit c = Char.code c - Char.code '0'

let a_to_b a b n =
  int_of_string
    (String.replace_all ~sub:(string_of_int a) ~by:(string_of_int b)
       (string_of_int n))

type button =
  | Append of int
  | Mult of int
  | Div of int
  | Replace of int * int
  | Oct
  | Bksp

let button_act n = function
  | Append m -> (n * 10) + m
  | Mult m -> n * m
  | Div m -> n / m (* unguarded, but the exercise input hasn't got this *)
  | Replace (sub, by) -> a_to_b sub by n
  | Oct -> Printf.sprintf "%o" n |> int_of_string
  | Bksp -> n / 10

let button_of_string s =
  let inside =
    String.to_seq s
    |> Seq.filter (fun c -> c <> '[' && c <> ']')
    |> String.of_seq
  in
  match inside with
  | "oct" -> Oct
  | "bksp" -> Bksp
  | _ when String.contains inside '>' ->
      Replace (int_of_digit inside.[0], int_of_digit inside.[3])
  | _ -> (
      match inside.[0] with
      | '*' -> Mult String.(length inside - 1 |> sub inside 1 |> int_of_string)
      | '/' -> Div String.(length inside - 1 |> sub inside 1 |> int_of_string)
      | c when c >= '0' && c <= '9' -> Append (int_of_digit c)
      | _ -> failwith "Invalid_argument")

let parse_buttons str : button list =
  String.split_on_char ' ' str |> List.map button_of_string

(* newton's symbol in practice *)
let rec choose n from =
  if n = 0 then [ [] ]
  else
    List.concat_map
      (fun x -> List.map (fun rest -> x :: rest) (choose (n - 1) from))
      from

let sum_permutations blst =
  List.concat_map (fun n -> choose n blst) [ 1; 2; 3 ]
  |> List.map (List.fold_left (fun acc button -> button_act acc button) 0)
  |> List.sort_uniq compare |> List.fold_left ( + ) 0

(* PART TWO *)
let visited = Array.make 10000 false

(* need to return to this to understand it correctly *)
let four_digits blst =
  visited.(0) <- true;
  let q = Queue.create () in
  Queue.push 0 q;
  while not (Queue.is_empty q) do
    let n = Queue.pop q in
    List.iter
      (fun b ->
        let m = button_act n b in
        if m <= 9999 && not visited.(m) then begin
          visited.(m) <- true;
          Queue.push m q
        end)
      blst
  done;
  (* instead of using ref and Array.iteri *)
  Array.mapi (fun i v -> (i, v)) visited
  |> Array.fold_left (fun acc (i, v) -> if v then acc + i else acc) 0

let () =
  Printf.printf "%i\n" @@ sum_permutations @@ parse_buttons inputs;
  Printf.printf "%i\n" @@ four_digits @@ parse_buttons inputs
