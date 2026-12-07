# Advent of Code 2026 in Roc
Trying out https://www.roc-lang.org/

## What I like about Roc

1. Importing a file and `dbg` is so convenient! 
```
import "sample.txt" as sample : Str
```

```
# function can have a non-string type return
total_distance : List(U64) -> U64
total_distance = |positions| {
	var $current = 0
	var $distance = 0

	for idx in positions {
		... logic

        # but `dbg` can print Str representation of any variable mid function!
        dbg $current
	}
}
```


## What I did not like/confused me

1. Language allows both `|>` and dot operator chaining which confused me in some instances
```
text
    |> Str.trim
    |> Str.split_on("\n")
```

```
text
    .trim
    .split_on("\n")
```