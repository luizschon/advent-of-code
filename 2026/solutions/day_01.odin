package solutions

import "base:intrinsics"
import pq "core:container/priority_queue"
import "core:log"
import "core:math"
import "core:strconv"
import "core:strings"
import "core:testing"

Ordering :: enum {
	Less,
	Greater,
}

ValueIdx :: struct($T: typeid) {
	value: T,
	index: int,
}

top_k_elements_idx_by :: proc(
	slice: []$T,
	$K: int,
	ord: Ordering,
) -> [K]int where intrinsics.type_is_ordered(T) {
	assert(K > 0)
	assert(K <= len(slice))

	pq_cmp: proc(a, b: ValueIdx(T)) -> bool
	loop_cmp: proc(a, b: T) -> bool

	switch ord {
	case Ordering.Less:
		pq_cmp = proc(a, b: ValueIdx(T)) -> bool {return a.value > b.value}
		loop_cmp = proc(a, b: T) -> bool {return a < b && a > 0}
	case Ordering.Greater:
		pq_cmp = proc(a, b: ValueIdx(T)) -> bool {return a.value < b.value}
		loop_cmp = proc(a, b: T) -> bool {return a > b}
	}

	heap: pq.Priority_Queue(ValueIdx(T))
	pq.init(&heap, pq_cmp, pq.default_swap_proc(ValueIdx(T)), capacity = K)
	defer pq.destroy(&heap)

	i := 0
	for count := 0; count < K && i < len(slice); i += 1 {
		if slice[i] > 0 {
			pq.push(&heap, ValueIdx(T){slice[i], i})
			count += 1
		}
	}

	assert(len(heap.queue) == 3)

	result: [K]int

	for ; i < len(slice); i += 1 {
		if loop_cmp(slice[i], pq.peek(heap).value) {
			pq.pop(&heap)
			pq.push(&heap, ValueIdx(T){slice[i], i})
		}
	}

	for &value in result {
		value = pq.pop(&heap).index
	}

	return result
}

solve :: proc(input: string, ord: Ordering) -> int {
	histogram: [1000]int
	input := input

	for line in strings.split_lines_iterator(&input) {
		id, ok := strconv.parse_int(strings.trim_space(line))
		if !ok {
			log.errorf("failed to parse line (%v)", line)
			return {}
		}

		histogram[id] += 1
	}

	top_3 := top_k_elements_idx_by(histogram[:], 3, ord)
	res := math.prod(top_3[:])
	return res
}

day_01_part_1 :: proc(input: string) -> int {
	return solve(input, Ordering.Greater)
}

day_01_part_2 :: proc(input: string) -> int {
	return solve(input, Ordering.Less)
}

// --------------------------------------
// Test code

@(test)
test_day_01_part_1 :: proc(t: ^testing.T) {
	testing.expect_value(t, day_01_part_1(test_input_01), 186276)
}

@(test)
test_day_01_part_2 :: proc(t: ^testing.T) {
	testing.expect_value(t, day_01_part_2(test_input_01), 193050)
}

test_input_01 :: """
		57
		57
		55
		57
		76
		78
		57
		45
		43
		78
		43
		76
		43
		78
		57
		45
		57
		76
		43
		43
		76
	"""
