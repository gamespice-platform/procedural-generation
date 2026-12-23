extends RefCounted

## The grid loops of the generator in gs-sim's `GSSimProcgen`: cave smoothing, the flood, and sealing what it missed.
## Same cells and same order as the script, so a peer without the library builds the same fingerprint.

const HOOKS_PATH := "res://addons/gs_core/core/gs_native_hooks.gd"

## What the kernels read of a document. A document class that overrides one keeps the script's loops.
const DOC_HOOKS: PackedStringArray = ["at", "in_bounds", "is_walkable", "set_at"]

## Whether gs-sim runs the loops where the build has it.
static var native: bool = true


## The kernel for [param doc], or null when the script must run: no library, [member native] off, a document that
## overrides [constant DOC_HOOKS], or cells that are not `width * height`.
static func kernel(doc: GSProcGenDoc) -> Object:
	if not native or doc.cells.size() != doc.width * doc.height or not ClassDB.class_exists(&"GSSimProcgen"):
		return null
	if overrides(doc, GSProcGenDoc, DOC_HOOKS):
		return null
	return ClassDB.instantiate(&"GSSimProcgen")


## Whether [param owner]'s class overrides one of [param hooks] of [param base].
static func overrides(owner: Object, base: Script, hooks: PackedStringArray) -> bool:
	if owner.get_script() == base:
		return false
	return not ResourceLoader.exists(HOOKS_PATH) or load(HOOKS_PATH).overridden(owner, base, hooks, "generation")
