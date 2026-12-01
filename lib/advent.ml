let read_lines (file : string) =
  In_channel.with_open_text file In_channel.input_all
  |> Str.(split (regexp "\n"))

(* example of looping a list *)
let rec print_list lst =
  match lst with
  | [] -> ()
  | h :: t ->
      Printf.printf "%s\n" h;
      print_list t
