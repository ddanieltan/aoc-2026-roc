import "input.txt" as input : Str

# Pattern that repeats itself
pattern = "roygbv".to_utf8()

color_index : U8 -> Try(U64, [InvalidColor(U8)])
color_index = |ch| match ch {
	'r' => Ok(0)
	'o' => Ok(1)
	'y' => Ok(2)
	'g' => Ok(3)
	'b' => Ok(4)
	'v' => Ok(5)
	_ => Err(InvalidColor(ch))
}

step_distance : U64, U64 -> U64
step_distance = |from, to| {
	if from == to {
		6
	} else if from < to {
		to - from
	} else {
		6 + to - from
	}
}

total_distance : List(U64) -> U64
total_distance = |positions| {
	var $current = 0
	var $distance = 0

	for idx in positions {
		$distance = $distance + step_distance($current, idx)
		$current = idx
	}

	$distance
}

part1 = |inp| {
	positions = inp.to_utf8().keep_oks(color_index)
	total_distance(positions)
}

part2 = |inp| {
	positions = inp.to_utf8().keep_oks(color_index)

	sorted_positions = positions.sort_by_reversed(
		|x| if x == 0 {
			6
		} else {
			x
		},
	)
	total_distance(sorted_positions)
}

main! = |_| {
	echo!("Part 1: ${Str.inspect(part1(input))}\n")
	echo!("Part 2: ${Str.inspect(part2(input))}\n")

	Ok({})
}

expect step_distance(0, 1) == 1
expect step_distance(0, 0) == 6
expect step_distance(1, 0) == 5
expect part1("obbvb") == 16
expect part1("roygbv") == 11
expect part1("vbgyor") == 30
expect part1("vvvvvv") == 35
expect part2("rybryb") == 32
expect part2("vrvbvg") == 33
expect part2("groovyyoyo") == 55
expect part2("roygbvroygbvroygbv") == 103
