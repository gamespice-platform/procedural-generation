@tool
class_name GSProcGenRooms
extends GSProcGenStep

## Carves rooms by binary space partition: split the area, put a room in each leaf.
##
## BSP rather than "place rectangles at random and reject overlaps", which is the obvious
## approach and is wrong in a way that only shows on a big map: rejection sampling gets
## slower as the map fills, so a 64x64 map generates instantly and a 256x256 one with the
## same settings takes seconds — and the failure is a frame hitch on the one map somebody
## made big, not a bug anybody can find.
##
## BSP also gives a tree, which is a connection plan for free: siblings are adjacent by
## construction, so [GSProcGenConnect] never has to guess which rooms should be joined.

## Smallest a leaf may be before it stops splitting, in cells.
@export_range(3, 200, 1) var min_leaf: int = 9

## How much smaller than its leaf a room is, as a fraction, at most.
@export_range(0.0, 0.9, 0.05) var margin: float = 0.25

## How lopsided a split may be. 0.5 is always down the middle.
@export_range(0.05, 0.5, 0.01) var split_jitter: float = 0.2

## Fewest rooms that count as a success.
@export_range(1, 500, 1) var min_rooms: int = 4

@export var wall_value: int = GSProcGenDoc.SOLID
@export var floor_value: int = GSProcGenDoc.FLOOR


func _fingerprint_keys() -> PackedStringArray:
	return PackedStringArray([
		"min_leaf", "margin", "split_jitter", "min_rooms", "wall_value", "floor_value"
	])


func validate() -> GSResult:
	if min_leaf < 3:
		return GSResult.fail(
			GSError.CODE_INVALID, "a leaf below three cells cannot hold a room with walls"
		)
	if min_rooms < 1:
		return GSResult.fail(GSError.CODE_INVALID, "a room step that wants no rooms")
	return GSResult.success(null)


func apply(doc: GSProcGenDoc, stream: GSProcGenRandom) -> GSResult:
	return _answer(GSSimProcgen.rooms(self, doc, stream))
