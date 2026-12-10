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

greatest_distance :: proc(
	from: Waypoint,
	available: ^map[Waypoint]int,
) -> (
	d: int,
	next: Waypoint,
) {
	for offset in 0 ..< len(Waypoint) {
		next = Waypoint((int(from) - offset) %% len(Waypoint))

		if next in available {
			d = distance(from, next)
			if available[next] > 1 {
				available[next] -= 1
			} else {
				delete_key(available, next)
			}
			return
		}
	}
	panic("i shouldn't be here")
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

day_02_part_2 :: proc(input: string) -> (res: int) {
	// Store the count of every available waypoint into a hash map
	waypoints := make(map[Waypoint]int)
	defer delete(waypoints)

	for c in strings.trim_space(input) {
		w := as_waypoint(c)
		waypoints[w] = (waypoints[w] or_else 0) + 1
	}

	// Starting point of the robot
	curr := Waypoint.Red

	for len(waypoints) > 0 {
		d, next := greatest_distance(curr, &waypoints)
		res += d
		curr = next
	}
	return
}

// --------------------------------------
// Test code

@(test)
test_day_02_part_1 :: proc(t: ^testing.T) {
	test_input: []string = {"obbvb", "roygbv", "vbgyor", "vvvvvv"}
	expected: []int = {16, 11, 30, 35}

	for test, i in test_input {
		testing.expect_value(t, day_02_part_1(test), expected[i])
	}
}

@(test)
test_day_02_part_2 :: proc(t: ^testing.T) {
	test_input: []string = {"rybryb", "vrvbvg", "groovyyoyo", "roygbvroygbvroygbv"}
	expected: []int = {32, 33, 55, 103}

	for test, i in test_input {
		testing.expect_value(t, day_02_part_2(test), expected[i])
	}
}
