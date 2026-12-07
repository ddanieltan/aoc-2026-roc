# Advent of Code 2026 in Roc
Trying out https://www.roc-lang.org/

## What I like about Roc

1. Importing a file is so convenient! 
```
import "sample.txt" as sample : Str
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