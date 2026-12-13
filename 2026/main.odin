package aoc2026

import "base:runtime"
import "core:flags"
import "core:log"
import "core:os"
import "core:strconv"
import "core:strings"

Day_Set :: distinct bit_set[1 ..= 25]

parse_day_set :: proc(
	data: rawptr,
	data_type: typeid,
	unparsed_value: string,
	args_tag: string,
) -> (
	error: string,
	handled: bool,
	alloc_error: runtime.Allocator_Error,
) {
	if data_type != Day_Set {
		return
	}
	handled = true
	ptr := cast(^Day_Set)data

	for split in strings.split(unparsed_value, ",") {
		v, ok := strconv.parse_int(split)

		if !ok || v < 1 || v > 25 {
			error = "Should be a list of integers between 1 and 25"
			return
		}
		ptr^ |= {v}
	}
	return
}

main :: proc() {
	Options :: struct {
		days: Day_Set `usage: Day solutions to be run"`,
	}

	opt: Options
	flags.register_type_setter(parse_day_set)
	flags.parse_or_exit(&opt, os.args, .Unix)

	context.logger = log.create_console_logger()
	run(opt.days)
}
