help_text = """
h Get this help text
m I I make a move at I I position
p Print Board
w whose move is it now?
"""
defmodule TTT do
  def mainloop do
    input = IO.gets("Enter Command: ") |> String.trim
    case input do
      "h" -> IO.puts("""
h Get this help text
m I I make a move at I I position
p Print Board
w whose move is it now?
""")
      "p" -> IO.puts("Printing Board")
      "m" <> rest -> IO.puts("Making move at #{rest}")
      "w" -> IO.puts("Who is it now?")
      _ -> IO.puts("Unknown")
    end
    mainloop()
  end
end

IO.puts("Welcome to tic tac toe")
IO.puts(help_text)
TTT.mainloop()
