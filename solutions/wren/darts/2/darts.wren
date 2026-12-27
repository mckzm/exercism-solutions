class Darts {
  static score(x,y) {
    var hypot = x * x + y * y

    if (hypot <= 1) return 10
    if (hypot <= 25) return 5
    if (hypot <= 100) return 1
    return 0
  }
}