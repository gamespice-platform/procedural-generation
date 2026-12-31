@tool
class_name GSProcGenMarkers
extends GSProcGenStep

## Puts a kind of thing in the world: spawns, loot, monsters, lights.
##
## One step, configured, rather than a class per kind. A spawn point and a chest are both
## "a kind, a count, and a rule about where" — which is the same reduction GameSpice Effects
## made when it found nineteen of twenty-one status effects were the same six fields.

enum Placement {
	## One per room, at its centre. Spawns, objectives.
	ROOM_CENTRE,
	## Anywhere walkable, spread out.
	SCATTERED,
	## In the room furthest from the first one. An exit, a boss.
	FURTHEST_ROOM,
}

@export var kind: StringName = &"spawn"

@export var placement: Placement = Placement.ROOM_CENTRE

## How many to place. Zero with ROOM_CENTRE means one per room.
@export_range(0, 1000, 1) var count: int = 0

## Cells that must be clear of any other marker. Zero allows them to stack.
##
## [b]The setting that stops two players spawning inside each other[/b], and the one that
## makes a scattered placement look designed rather than clumped: rejection against a
## minimum distance is what turns uniform noise into something a person would have drawn.
@export_range(0, 64, 1) var min_separation: int = 3

## How many placements to try before giving up on one. Bounded, so a full map terminates.
@export_range(1, 1000, 1) var attempts_each: int = 40


func _fingerprint_keys() -> PackedStringArray:
	return PackedStringArray(["kind", "placement", "count", "min_separation", "attempts_each"])


func validate() -> GSResult:
	if kind == &"":
		return GSResult.fail(GSError.CODE_INVALID, "a marker step with no kind")
	return GSResult.success(null)


func apply(doc: GSProcGenDoc, stream: GSProcGenRandom) -> GSResult:
	return _answer(GSSimProcgen.markers(self, doc, stream))
