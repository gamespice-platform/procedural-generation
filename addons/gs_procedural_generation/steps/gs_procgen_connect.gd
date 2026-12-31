@tool
class_name GSProcGenConnect
extends GSProcGenStep

## Joins every room to every other, and then adds a few loops on purpose.
##
## A minimum spanning tree first, because that is the cheapest set of corridors that
## guarantees the map is one piece — and then [member extra_loops] more, because
## **a spanning tree is a bad level**. A tree has exactly one route between any two rooms,
## so every fight is a corridor, every retreat is the way you came, and the map reads as a
## sequence rather than as a place. Every hand-built level in the genre has loops in it.
##
## The MST is Prim's rather than Kruskal's for one practical reason: Prim's needs no
## union-find and no sort, and **no sort means nothing here is ever sorted by
## [StringName]** — which is the shape of a bug this family has already paid for, where
## two peers got two different orders out of one list and two different wire ids from it.

## How many corridors beyond the spanning tree. Zero is a tree, which is a bad level.
@export_range(0, 100, 1) var extra_loops: int = 3

## Corridor width in cells.
##
## One is the classic and is worth thinking about before shipping: a one-cell corridor
## cannot be walked past somebody in, which in a co-operative game means the slowest player
## sets the pace of the whole map.
@export_range(1, 8, 1) var corridor_width: int = 1

## Whether corridors turn once (L-shaped) or go straight.
@export var elbow: bool = true

@export var floor_value: int = GSProcGenDoc.FLOOR


func _fingerprint_keys() -> PackedStringArray:
	return PackedStringArray(["extra_loops", "corridor_width", "elbow", "floor_value"])


func apply(doc: GSProcGenDoc, stream: GSProcGenRandom) -> GSResult:
	GSSimProcgen.connect_rooms(self, doc, stream)
	return GSResult.success(null)
