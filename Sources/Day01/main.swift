import Foundation

let input = String(decoding: FileHandle.standardInput.readDataToEndOfFile(), as: UTF8.self)

let ids = input.split(whereSeparator: \.isNewline).compactMap { Int.init($0) }

var counter = [Int: Int]()
for id in ids {
  counter[id, default: 0] += 1
}

let idsByFrequency =
  counter
  .sorted { $0.value > $1.value }
  .map(\.key)

let part1 = idsByFrequency.prefix(3).reduce(1, *)
let part2 = idsByFrequency.suffix(3).reduce(1, *)

print(part1)
print(part2)
