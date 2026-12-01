let read_lines (file : string) =
  In_channel.with_open_text file In_channel.input_all |> Str.(split (regexp "\n"))
;;
