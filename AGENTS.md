# Project instructions

## Run a day

From the repository root, set `day` to the two-digit day number. Save your puzzle input as `inputs/dayNN.txt`, replacing `NN` with that number. Create the `inputs/` directory if needed. Git ignores it.

```sh
day=01
swift run "Day${day}" < "inputs/day${day}.txt"
```

## Add a day

Use the same two-digit number in the source path, target name, and input filename.

1. Create `Sources/DayNN/main.swift`. Read the puzzle input from standard input.
2. Add `.executableTarget(name: "DayNN")` to the `targets` array in `Package.swift`, replacing `NN` with the day number.
3. Print each part's answer on its own line, in puzzle order. Use the command above to run the new target.
