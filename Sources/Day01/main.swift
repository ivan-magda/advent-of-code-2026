import Foundation

let input = String(decoding: FileHandle.standardInput.readDataToEndOfFile(), as: UTF8.self)

// Добавьте решение здесь.
print("Непустых строк: \(input.split(whereSeparator: \.isNewline).count)")
