package solutions

import "core:strings"
import "core:testing"

Waypoint :: enum {
	Red,
	Orange,
	Yellow,
	Green,
	Blue,
	Violet,
}

as_waypoint :: proc(c: rune) -> (w: Waypoint) {
	switch c {
	case 'r':
		w = .Red
	case 'o':
		w = .Orange
	case 'y':
		w = .Yellow
	case 'g':
		w = .Green
	case 'b':
		w = .Blue
	case 'v':
		w = .Violet
	case:
		panic("invalid waypoint character")
	}
	return
}

distance :: proc(from, to: Waypoint) -> int {
	d := int(to) - int(from)
	if d <= 0 {
		d += 6
	}
	return d
}

day_02_part_1 :: proc(input: string) -> (res: int) {
	// Starting point of the robot
	curr := Waypoint.Red

	for c in strings.trim_space(input) {
		next := as_waypoint(c)
		res += distance(curr, next)
		curr = next
	}
	return
}

day_02_part_2 :: proc(input: string) -> int {
	return 0
}

// --------------------------------------
// Test code

@(test)
test_day_02_part_1 :: proc(t: ^testing.T) {
	test_input: []string = {"obbvb", "roygbv", "vbgyor", "vvvvvv"}
	expected: []int = {16, 11, 30, 35}

	for test, i in test_input {
		testing.expectf(
			t,
			day_02_part_1(test) == expected[i],
			"A robot with program '%s' should travel a total distance of %d",
			test,
			expected[i],
		)
	}
}

@(test)
test_day_02_part_2 :: proc(t: ^testing.T) {
	unimplemented()
}
