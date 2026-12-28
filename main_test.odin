package main

import "core:testing"

/*
A starting point, and the reason `just test` works in a new project: `odin test` fails on a package
that has no `@(test)` procedures.

This file is part of the package, so ordinary builds compile it too. If the small cost of importing
`core:testing` matters, move the tests to a package of their own.
*/
@(test)
test_main_program :: proc(t: ^testing.T) {
	testing.expect_value(t, main_program(), 0)
}
