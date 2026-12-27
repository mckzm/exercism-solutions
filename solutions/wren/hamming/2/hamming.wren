class Hamming {
  static compute(first, second) {
    if (first.count != second.count) { Fiber.abort("strands must be of equal length") }

    return (0...first.count).reduce(0, Fn.new {|acc, i| acc + (first[i] != second[i] ? 1 : 0)})
  }
}
