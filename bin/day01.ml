let inputs = Advent.read_lines "inputs/day01"

(* PART ONE *)
let table = Hashtbl.create 1500

let rec populate_table (lst : string list) =
  match lst with
  | [] -> ()
  | h :: t ->
      let key = int_of_string h in
      Hashtbl.replace table key
        (match Hashtbl.find_opt table key with
        | Some n -> n + 1 (* Replace could be used instead of add *)
        | None -> 1);
      populate_table t

(* returns [(5, 5), (2, 1)] *)
let list_of_hashtbl tbl = Hashtbl.to_seq tbl |> List.of_seq

(* compare isn't sufficient, we need to compare against the snd of tuple *)
(* we are using a lambda here to compare these, notice b a for descending top -> bot *)
let sort_tuple_list compare_fun (lst : ('a * 'b) list) =
  List.sort compare_fun lst

(* added for part 2*)
let compare_desc (_, a) (_, b) = compare b a
let sort_list_desc = sort_tuple_list compare_desc

(* had this thing with [] -> (), side effects right? *)
(* so we change it to 1, and also return x * recursion at the second branch  *)
(* PUREST MAGIC, INNOCENT SORCERERS *)
let rec print_tuple_list lst =
  match lst with
  | [] -> 1
  | (x, _) :: rest ->
      Printf.printf "%d\n" x;
      x * print_tuple_list rest

(* PART TWO *)
let compare_asc (_, a) (_, b) = compare a b
let sort_list_asc = sort_tuple_list compare_asc

let () =
  populate_table inputs;
  list_of_hashtbl table |> sort_list_desc |> List.take 3 |> print_tuple_list
  |> Printf.printf "%d\n";

  list_of_hashtbl table |> sort_list_asc |> List.take 3 |> print_tuple_list
  |> Printf.printf "%d\n"
