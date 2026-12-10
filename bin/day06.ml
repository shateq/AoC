let inputs = Advent.read_lines "inputs/day06"
(* let inputs = Advent.read_lines "inputs/06-test" *)

(* 4--9--2 *)
(* |  |  | *)
(* 1--6--5 *)
(* |  |  | *)
(* 3--8--7 *)
(* What is the ID of the light which is exactly in the middle of the grid? *)

(*          ID, connections           adjacency list *)
let tab : (int, int list) Hashtbl.t = Hashtbl.create 1500

let populate_tab str =
  let add_node id con =
    let existing = Hashtbl.find_opt tab id |> Option.value ~default:[] in
    Hashtbl.replace tab id (con :: existing)
  in

  match String.split_on_char '-' str with
  | [ id; cons ] ->
      (* we need to add it both ways, because theres not much data in input *)
      String.split_on_char ',' cons
      |> List.iter (fun con ->
          add_node (int_of_string id) (int_of_string con);
          add_node (int_of_string con) (int_of_string id))
  | _ -> ()

let rec parse_instructions = function
  | [] -> ()
  | h :: t ->
      populate_tab h;
      parse_instructions t

let corners htab =
  Hashtbl.fold
    (fun idx cons acc -> if List.length cons = 2 then idx :: acc else acc)
    htab []

let bf_search corner =
  let htbl = Hashtbl.create 500 in
  Hashtbl.add htbl corner 0;
  let rec search level =
    match level with
    | [] -> ()
    | _ ->
        let next_level =
          List.concat_map
            (fun n ->
              let d = Hashtbl.find htbl n in
              List.filter_map
                (fun con ->
                  if Hashtbl.mem htbl con then None
                  else begin
                    Hashtbl.add htbl con (d + 1);
                    Some con
                  end)
                (Hashtbl.find tab n))
            level
        in
        search next_level
  in
  search [ corner ];
  htbl

(* center has equal distance *)
let center dist_maps nodes =
  List.filter
    (fun n ->
      let ds = List.map (fun dm -> Hashtbl.find dm n) dist_maps in
      match ds with d :: rest -> List.for_all (( = ) d) rest | [] -> false)
    nodes

(* PART TWO *)

(* this part is about 'thing called manhattan distance *)
(* let brute_force _ = *)
(*   let d1 = Hashtbl.find (bf_search 1) 2026 in *)
(*   let d2 = Hashtbl.find (bf_search 2) 2026 in *)
(*   let d3 = Hashtbl.find (bf_search 3) 2026 in *)
(*   for r = 0 to 1500 do *)
(*     for c = 0 to 1500 do *)
(*       if *)
(*         abs (r - 47) + abs (c - 30) = d1 *)
(*         && abs (r - 29) + abs (c - 59) = d2 *)
(*         && abs (r - 56) + abs (c - 35) = d3 *)
(*       then Printf.printf "%d,%d\n" r c *)
(*     done *)
(*   done *)

let rec print_list' = function
  | [] -> ()
  | h :: t ->
      Printf.printf "%i\n" h;
      print_list' t

let () =
  parse_instructions inputs;
  let maps = List.map bf_search (corners tab) in
  print_list' @@ center maps (Hashtbl.to_seq_keys tab |> List.of_seq)
