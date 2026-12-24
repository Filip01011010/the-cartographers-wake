class_name ModTectonicDrift
extends ChronicleModule
## Tier-3 Pluggable Mechanics Module (`Mod_Tectonic_Drift`).

func _init() -> void:
	module_id = "Mod_Tectonic_Drift"

func bury_hearth_stone(cairn_id: String, stone_item: String) -> Dictionary:
	return emit_semantic_action("BURY_HEARTH_STONE", cairn_id, stone_item)
