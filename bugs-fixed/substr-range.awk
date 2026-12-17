BEGIN {
	s = "abcdef"
	big = 1e300
	inf = big * big

	# length beyond the int range
	print "[" substr("x", 1, 1e10) "]"
	print "[" substr(s, 3, 2^31) "]"
	print "[" substr(s, 2, 2^53) "]"
	print "[" substr(s, 1, big) "]"
	print "[" substr(s, 6, 2^63) "]"
	print "[" substr(s, 1, -big) "]"

	# start beyond the int range
	print "[" substr(s, 2^31) "]"
	print "[" substr(s, 2^31, 2) "]"
	print "[" substr(s, 2^32 + 1, 2) "]"
	print "[" substr(s, 2^53) "]"
	print "[" substr(s, big, 2) "]"

	# both
	print "[" substr(s, -big, big) "]"
	print "[" substr(s, big, big) "]"

	# infinities
	print "[" substr(s, 1, inf) "]"
	print "[" substr(s, inf, 2) "]"
	print "[" substr(s, 2, -inf) "]"
	print "[" substr(s, -inf, inf) "]"
}
