class_name ModLiveCartography
extends ChronicleModule
## Tier-3 Pluggable Mechanics Module (`Mod_Live_Cartography`).

func _init() -> void:
	module_id = "Mod_Live_Cartography"

func survey_horizon(landmark: String, sextant_item: String) -> Dictionary:
	return emit_semantic_action("SURVEY_HORIZON", landmark, sextant_item)

func publish_chart(dock_id: String, folio_item: String) -> Dictionary:
	return emit_semantic_action("PUBLISH_CHART", dock_id, folio_item)
