package solutions

import "core:strings"
import "core:testing"

day_04_part_1 :: proc(input: string) -> (res: int) {
	trimmed := strings.trim_space(input)

	for line in strings.split_lines_iterator(&trimmed) {
		barcode := strings.trim_space(line)
		longest_prefix_at: [1000]int
		length := 0
		i := 1

	}
	return
}

day_04_part_2 :: proc(input: string) -> (res: int) {
	return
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
	unimplemented()
}
