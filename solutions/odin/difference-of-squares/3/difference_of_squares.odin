package difference_of_squares

square_of_sum :: proc(n: int) -> int {
	return square(n * (n + 1) / 2)
}

sum_of_squares :: proc(n: int) -> int {
	return n * (n + 1) * (2 * n + 1) / 6
}

difference :: proc(n: int) -> int {
	return square_of_sum(n) - sum_of_squares(n)
}

square :: #force_inline proc(n: int) -> int {
    return n * n
}
