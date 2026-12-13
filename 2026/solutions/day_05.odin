package solutions

import "core:strconv"
import "core:strings"
import "core:testing"

// Types of button
Digit :: distinct int
Mul :: distinct int
Div :: distinct int
Swap_Digit :: struct {
	from, to: int,
}
Oct :: struct {}
Bksp :: struct {}

Button :: union {
	Digit,
	Mul,
	Div,
	Swap_Digit,
	Oct,
	Bksp,
}

parse_button :: proc(b: string) -> (res: Button) {
	assert(strings.starts_with(b, "[") && strings.ends_with(b, "]"))
	trimmed := strings.trim(b, "[]")

	// Handle command case
	switch trimmed {
	case "bksp":
		res = Bksp{}
		return
	case "oct":
		res = Oct{}
		return
	}

	// Handle swap case
	if strings.contains(trimmed, "->") {
		t: Swap_Digit
		digits := strings.split(trimmed, "->")
		defer delete(digits)
		assert(len(digits) == 2)

		d, ok := strconv.parse_int(digits[0])
		assert(ok && d < 10)
		t.from = d

		d, ok = strconv.parse_int(digits[1])
		assert(ok && d < 10)
		t.to = d
		res = t
		return
	}

	// Handle mul/div cases
	switch trimmed[0] {
	case '*':
		d, ok := strconv.parse_int(trimmed[1:])
		assert(ok && d < 10)
		res = Mul(d)
		return
	case '/':
		d, ok := strconv.parse_int(trimmed[1:])
		assert(ok && d < 10)
		res = Div(d)
		return
	}

	// Handle digit case
	d, ok := strconv.parse_int(trimmed)
	assert(ok && d < 10)
	res = Digit(d)
	return
}

press_button :: proc(state: int, button: Button) -> (res: int) {
	switch b in button {
	case Digit:
		res = state * 10 + int(b)
	case Mul:
		res = state * int(b)
	case Div:
		res = state / int(b)
	case Swap_Digit:
		res = swap_digit(state, b.from, b.to)
	case Oct:
		res = to_octal(state)
	case Bksp:
		res = state / 10
	}

	// If pressing a button results in a 5 digit number, does nothing
	if res >= 10000 {
		res = state
	}
	return
}

swap_digit :: proc(v, from, to: int) -> (res: int) {
	curr := v
	digit_pow := 1

	if v == 0 && from == 0 {
		res = to
	}

	for curr > 0 {
		digit := curr % 10

		if digit == from {
			res += to * digit_pow
		} else {
			res += digit * digit_pow
		}
		curr /= 10
		digit_pow *= 10
	}
	return
}

to_octal :: proc(x: int) -> (res: int) {
	SEG_LEN :: 3
	digit_pow := 1

	for seg: uint = 0; seg < size_of(int) * 8 / 3; seg += 1 {
		curr := x >> (seg * SEG_LEN) & 0b111
		res += curr * digit_pow
		digit_pow *= 10
	}
	return
}

day_05_part_1 :: proc(input: string) -> (res: int) {
	trimmed := strings.trim_space(input)
	available_buttons: [dynamic]Button
	defer delete(available_buttons)

	for b in strings.split_iterator(&trimmed, " ") {
		append(&available_buttons, parse_button(b))
	}

	dfs :: proc(bs: []Button, state, depth: int, possible_values: ^map[int]int) {
		MAX_DEPTH :: 3
		possible_values[state] = {}
		if (depth >= MAX_DEPTH) {
			return
		}

		for b in bs {
			dfs(bs, press_button(state, b), depth + 1, possible_values)
		}
	}

	possible_values: map[int]int
	defer delete(possible_values)
	dfs(available_buttons[:], 0, 0, &possible_values)

	for k, _ in possible_values {
		res += k
	}
	return
}

day_05_part_2 :: proc(input: string) -> (res: int) {
	trimmed := strings.trim_space(input)
	available_buttons: [dynamic]Button
	defer delete(available_buttons)

	for b in strings.split_iterator(&trimmed, " ") {
		append(&available_buttons, parse_button(b))
	}

	dfs :: proc(bs: []Button, state, depth: int, possible_values: ^map[int]int) {
		// Stop searching if current value was already reached
		if (state in possible_values) {
			return
		}
		possible_values[state] = {}

		for b in bs {
			dfs(bs, press_button(state, b), depth + 1, possible_values)
		}
	}

	possible_values: map[int]int
	defer delete(possible_values)
	dfs(available_buttons[:], 0, 0, &possible_values)

	for k, _ in possible_values {
		res += k
	}
	return
}

// --------------------------------------
// Test code

@(test)
test_day_05_part_1 :: proc(t: ^testing.T) {
	test_input := "[9] [*9] [/2] [1->9] [oct] [bksp]"
	testing.expect_value(t, day_05_part_1(test_input), 4268)
}

@(test)
test_day_05_part_2 :: proc(t: ^testing.T) {
	test_input := "[9] [*9] [/2] [1->9] [oct] [bksp]"
	testing.expect_value(t, day_05_part_2(test_input), 35332647)
}

@(test)
test_swap_digit :: proc(t: ^testing.T) {
	testing.expect_value(t, swap_digit(101, 1, 8), 808)
	testing.expect_value(t, swap_digit(808, 8, 0), 0)
	testing.expect_value(t, swap_digit(0, 0, 8), 8)
}

@(test)
test_to_octal :: proc(t: ^testing.T) {
	testing.expect_value(t, to_octal(0), 0)
	testing.expect_value(t, to_octal(8), 10)
	testing.expect_value(t, to_octal(123), 173)
	testing.expect_value(t, to_octal(173), 255)
}
