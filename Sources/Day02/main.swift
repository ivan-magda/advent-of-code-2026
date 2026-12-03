enum Waypoint: Character, CaseIterable {
  case red = "r"
  case orange = "o"
  case yellow = "y"
  case green = "g"
  case blue = "b"
  case violet = "v"

  func distance(to next: Self) -> Int {
    let waypoints = Self.allCases

    let currentIndex = waypoints.firstIndex(of: self)!
    let nextIndex = waypoints.firstIndex(of: next)!

    let offset = nextIndex - currentIndex
    if offset > 0 {
      return offset
    }

    return offset + waypoints.count
  }
}

let input = readLine() ?? ""

func part1() {
  var current = Waypoint.red
  var totalDistance = 0

  for instruction in input {
    let next = Waypoint(rawValue: instruction)!
    totalDistance += current.distance(to: next)
    current = next
  }

  print(totalDistance)
}

func part2() {
  var remaining = [Waypoint: Int]()
  for instruction in input {
    let waypoint = Waypoint(rawValue: instruction)!
    remaining[waypoint, default: 0] += 1
  }

  var current = Waypoint.red
  var totalDistance = 0

  for _ in input {
    var farthest: Waypoint?
    var farthestDistance = 0

    for (candidate, count) in remaining where count > 0 {
      let distance = current.distance(to: candidate)
      if distance > farthestDistance {
        farthest = candidate
        farthestDistance = distance
      }
    }

    let next = farthest!
    remaining[next]! -= 1
    totalDistance += farthestDistance
    current = next
  }

  print(totalDistance)
}

part1()
part2()
