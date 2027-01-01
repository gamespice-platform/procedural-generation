extends RefCounted

## GameSpice Procedural Generation's API level. The rule for bumping it is on [GSAddonApi].
##
## LEVEL rises for anything new a game could call; OLDEST rises to LEVEL when a callable
## is removed or changes meaning.

# 1: everything before this file existed.
# 2: gs_procgen_native.gd is gone: the generators call GameSpice Sim themselves (needs 1129).
const LEVEL := 2
const OLDEST := 2
