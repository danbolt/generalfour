@tool
class_name ProcessMap extends EditorScript

func _run() -> void:
	var scene_root := EditorInterface.get_edited_scene_root()
	if scene_root == null:
		push_error("No editor scene found to process map")
		return
		
	print("Processing map: `%s`..." % scene_root.name)
	
	var maps := scene_root.find_children("", "FuncGodotMap", true, false)
	print("Found %d FuncGodotMap%s.%s"% [maps.size(), "s" if maps.size() != 1 else "", "" if maps.is_empty() else " Processing..."])
	for map: FuncGodotMap in maps:
		print("Building map: `%s`..." % map.local_map_file)
		map.build()
	
	var navigation_regtions := scene_root.find_children("", "NavigationRegion3D", true, false)
	print("Found %d navigation region%s.%s"% [navigation_regtions.size(), "s" if navigation_regtions.size() != 1 else "", "" if navigation_regtions.is_empty() else " Processing..."])
	for navigation_region: NavigationRegion3D in navigation_regtions:
		print("Baking naivgation: `%s`..." % navigation_region.name)
		navigation_region.bake_navigation_mesh()
	
	print_rich("[color=green]Done![/color]")
