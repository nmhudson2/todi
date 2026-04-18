defmodule Demo do
  require Todi

  Todi.todo("Write a hello world function called hello_world using the IO.puts/1 function.", [])

  Todi.todo(
    "Write a function called do_multiply that takes a list of numbers called 'nums', and multiplies them by the second argument called 'multiplier', returning a multiplied list.",
    []
  )
end

Demo.hello_world()
Demo.do_multiply([1, 2, 3], 2) |> dbg
