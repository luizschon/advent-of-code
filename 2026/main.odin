package aoc2026

import "base:runtime"
import "core:flags"
import "core:log"
import "core:os"

main :: proc() {
	Options :: struct {
		days: [dynamic]int `usage: Day solutions to be run"`,
	}

	opt: Options
	flags.parse_or_exit(&opt, os.args, .Unix)

	context.logger = log.create_console_logger()
	run()
}
