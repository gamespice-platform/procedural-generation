@tool
class_name GSProcGenCave
extends GSProcGenStep

## Cellular automata: noise, then smooth it until it looks like caves.
##
## The classic four-four rule, and the two things worth knowing about it are both about
## what it does NOT give you:
##
## [b]It produces disconnected caverns, always.[/b] Smoothing noise makes pockets, and
## some of them are sealed. That is not a bug to be tuned out — it is what the algorithm
## is — and the answer is [GSProcGenConnect] or [GSProcGenValidate] afterwards, not a
## better rule. A generator that ships this step alone ships unreachable treasure.
##
## [b]The iteration order matters and must not be in place.[/b] Reading the grid you are
## writing means a cell sees its left neighbour's new value and its right neighbour's old
## one, which biases every feature to the right and is invisible in a screenshot. Two
## buffers, swapped.

## Fraction of cells that start solid.
@export_range(0.0, 1.0, 0.01) var fill_chance: float = 0.45

## How many smoothing passes. Three or four is usually enough; more erases detail.
@export_range(0, 20, 1) var iterations: int = 4

## A cell becomes solid when it has at least this many solid neighbours.
@export_range(1, 8, 1) var birth_limit: int = 5

## A solid cell stays solid when it has at least this many.
@export_range(0, 8, 1) var death_limit: int = 4

## Whether the border is forced solid.
@export var solid_border: bool = true


func _fingerprint_keys() -> PackedStringArray:
	return PackedStringArray([
		"fill_chance", "iterations", "birth_limit", "death_limit", "solid_border"
	])


func apply(doc: GSProcGenDoc, stream: GSProcGenRandom) -> GSResult:
	return _answer(GSSimProcgen.cave(self, doc, stream))
