package solutions

import "core:strings"
import "core:testing"

instructions_required :: proc(barcode: string) -> (res: int) {
	// Try all possible pattern lengths
	for pat_len in 1 ..= len(barcode) {
		valid := true
		// Since '?' colors could change for different pattern sizes, restarts pattern array
		pattern: [2048]u8

		pattern_test: for p in 0 ..< pat_len {
			for i := p; i < len(barcode); i += pat_len {
				if barcode[i] == '?' do continue

				if pattern[p] == {} {
					pattern[p] = barcode[i]
				} else if pattern[p] != barcode[i] {
					valid = false
					break pattern_test
				}
			}
		}

		if valid {
			res = pat_len
			return
		}
	}
	return
}

day_04_part_1 :: proc(input: string) -> (res: int) {
	trimmed := strings.trim_space(input)

	for line in strings.split_lines_iterator(&trimmed) {
		barcode := strings.trim_space(line)
		res += instructions_required(barcode)
	}
	return
}

day_04_part_2 :: proc(input: string) -> int {
	trimmed := strings.trim_space(input)
	lines := strings.split_lines(trimmed)
	defer delete(lines)
	barcode := strings.concatenate(lines)
	defer delete(barcode)

	return instructions_required(barcode)
}

// --------------------------------------
// Test code

@(test)
test_day_04_part_1 :: proc(t: ^testing.T) {
	test_input := `
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
  `

	testing.expect_value(t, day_04_part_1(test_input), 16)
}

@(test)
test_day_04_part_2 :: proc(t: ^testing.T) {
	test_input := `
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
	`

	testing.expect_value(t, day_04_part_2(test_input), 16)
}
