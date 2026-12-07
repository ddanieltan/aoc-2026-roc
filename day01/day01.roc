import "sample.txt" as sample : Str
import "input.txt" as input : Str

parse_counts_descending : Str -> List((U64, U64))
parse_counts_descending = |text| {
	text
		|> Str.trim
		|> Str.split_on("\n")
		|> List.keep_oks(U64.from_str)
		|> List.fold(
			Dict.empty(),
			|acc, n| {
				current = acc.get(n) ?? 0
				acc.insert(n, current + 1)
			},
		)
		|> Dict.to_list
		|> List.sort_by_reversed(|(_, count)| count)
}

id_product : List((U64, U64)) -> U64
id_product = |list| list.fold(1, |acc, (id, _)| acc * id)

part1 = |inp| {
	inp |> parse_counts_descending |> List.take_first(3) |> id_product
}

part2 = |inp| {
	inp |> parse_counts_descending |> List.take_last(3) |> id_product
}

main! = |_| {
	echo!("Part 1: ${Str.inspect(part1(input))}\n")
	echo!("Part 2: ${Str.inspect(part2(input))}\n")

	Ok({})
}

expect part1(sample) == 186276
expect part2(sample) == 193050
