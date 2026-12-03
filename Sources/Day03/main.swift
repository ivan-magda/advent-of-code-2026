import Foundation

let input = String(decoding: FileHandle.standardInput.readDataToEndOfFile(), as: UTF8.self)

let grid: [[Character]] = input.split(whereSeparator: \.isNewline).map { Array($0) }

let rows = grid.count
let columns = grid.first?.count ?? 0
precondition(rows == columns)

let tree: Character = "#"
let ground: Character = "."

var count = 0

for row in 0..<rows {
  for column in 0..<columns {
    if grid[row][column] != tree {
      continue
    }

    for distance in 1..<min(rows - row, columns - column) {
      if grid[row][column + distance] == tree
        && grid[row + distance][column] == tree
        && grid[row + distance][column + distance] == tree
      {
        count += 1
      }
    }
  }
}

print(count)
