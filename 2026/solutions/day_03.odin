package solutions

import "base:runtime"
import "core:log"
import "core:strings"
import "core:testing"

Terrain :: enum {
	Ground,
	Tree,
}

Point :: struct {
	row, col: int,
}

Square :: struct {
	top_left: Point,
	size:     int,
}

get_points :: proc(sq: Square) -> (p1, p2, p3, p4: Point) {
	p1 = sq.top_left
	p2 = Point{p1.row, p1.col + sq.size - 1}
	p3 = Point{p1.row + sq.size - 1, p1.col}
	p4 = Point{p1.row + sq.size - 1, p1.col + sq.size - 1}
	return
}

Grid :: struct {
	data:       []Terrain,
	rows, cols: int,
}

get_element :: proc {
	get_element_point,
	get_element_row_col,
}

get_element_row_col :: proc(g: Grid, row, col: int) -> Terrain {
	return g.data[row * g.cols + col]
}

get_element_point :: proc(g: Grid, p: Point) -> Terrain {
	return g.data[p.row * g.cols + p.col]
}

@(require_results)
make_grid :: proc(
	rows, cols: int,
	allocator := context.allocator,
	loc := #caller_location,
) -> (
	res: Grid,
	err: runtime.Allocator_Error,
) #optional_allocator_error {
	data := make([]Terrain, rows * cols, allocator) or_return
	res = Grid{data, rows, cols}
	return
}

delete_grid :: proc(
	grid: Grid,
	allocator := context.allocator,
	loc := #caller_location,
) -> runtime.Allocator_Error {
	return delete(grid.data, allocator, loc)
}

swap :: proc(a, b: $T) -> (T, T) {
	return b, a
}

is_artificial_forest_simple :: proc(g: Grid, from, to: Point) -> bool {
	if from.row > to.row do swap(from.row, to.row)
	if from.col > to.col do swap(from.col, to.col)

	// All artificial forests are square shaped
	if to.row - from.row != to.col - from.col || to == from {
		log.error("not square")
		return false
	}

	return(
		get_element(g, from.row, from.col) == .Tree &&
		get_element(g, from.row, to.col) == .Tree &&
		get_element(g, to.row, from.col) == .Tree &&
		get_element(g, to.row, to.col) == .Tree \
	)
}

count_artificial_forests_in :: proc(g: Grid, sq: Square) -> (res: int) {
	p1, p2, p3, p4 := get_points(sq)

	for offset in 0 ..< sq.size - 1 {
		if get_element(g, Point{p1.row, p1.col + offset}) == .Tree &&
		   get_element(g, Point{p2.row + offset, p2.col}) == .Tree &&
		   get_element(g, Point{p3.row - offset, p3.col}) == .Tree &&
		   get_element(g, Point{p4.row, p4.col - offset}) == .Tree {
			res += 1
		}
	}
	return
}

parse_day_03 :: proc(input: string) -> (res: Grid) {
	trimmed := strings.trim_space(input)
	lines := strings.split_lines(trimmed)
	defer delete(lines)

	rows := len(lines)
	cols := strings.rune_count(strings.trim_space(lines[0]))

	res = make_grid(rows, cols)

	for line, r in lines {
		for char, c in strings.trim_space(line) {
			res.data[r * cols + c] = .Tree if char == '#' else .Ground
		}
	}
	return
}

day_03_part_1 :: proc(input: string) -> (res: int) {
	grid := parse_day_03(input)
	defer delete_grid(grid)

	for i in 0 ..< grid.rows - 1 {
		for j in 0 ..< grid.cols - 1 {
			from := Point{i, j}
			to := Point{i + 1, j + 1}

			for to.row < grid.rows && to.col < grid.cols {
				if is_artificial_forest_simple(grid, from, to) do res += 1
				to = Point{to.row + 1, to.col + 1}
			}
		}
	}
	return
}

day_03_part_2 :: proc(input: string) -> (res: int) {
	grid := parse_day_03(input)
	defer delete_grid(grid)

	for i in 0 ..< grid.rows - 1 {
		for j in 0 ..< grid.cols - 1 {
			for size in 1 ..= (min(grid.rows - i, grid.cols - j)) {
				square := Square{Point{i, j}, size}
				res += count_artificial_forests_in(grid, square)
			}
		}
	}
	return
}

// --------------------------------------
// Test code

@(test)
test_day_03_part_1 :: proc(t: ^testing.T) {
	test_input: []string = {
		`
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    `,
		`
    .##..
    .##.#
    .....
    #.##.
    ..##.
    `,
		`
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    `,
		`
    #####
    #####
    #####
    #####
    #####
    `,
	}
	expected: []int = {1, 2, 5, 30}

	for test, i in test_input {
		testing.expect_value(t, day_03_part_1(test), expected[i])
	}
}

@(test)
test_day_03_part_2 :: proc(t: ^testing.T) {
	test_input: []string = {
		`
		#...#
		.....
		.....
		.....
		#...#
	 	`,
		`
		.#...
		....#
		.....
		#....
		...#.
	  `,
		`
		..#..
		.....
		#...#
		.....
		..#..
	  `,
		`
		....#..
		.......
		#......
		.......
		......#
		.......
		..#....
	  `,
		`
		#..#..#
		.......
		.......
		#..#..#
		.......
		.......
		#..#..#
	  `,
		`
		..#....
		....#..
		.#....#
		...#...
		#....#.
		..#....
		....#..
	  `,
		`
		#######
		#######
		#######
		#######
		#######
		#######
		#######
	  `,
	}
	expected: []int = {1, 1, 1, 1, 6, 6, 196}

	for test, i in test_input {
		testing.expect_value(t, day_03_part_2(test), expected[i])
	}
}
