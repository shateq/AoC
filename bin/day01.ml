let inputs = Advent.read_lines "inputs/day01"

let rec print_list (lst : string list) = 
  match lst with
  | [] -> ()
  | h :: t -> print_endline h; print_list t

let () = print_endline "start"; print_list inputs;
