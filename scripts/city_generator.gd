extends Node3D

class_name CityGenerator

## Generator für die Bergkamen-Stadt

var terrain: CSGBox3D
var buildings: Array[Node3D] = []
var bus_stops: Array[Node3D] = []
var route_line: Path3D

func _ready() -> void:
	print("🏗️ Stadtgenerator startet...")
	generate_terrain()
	generate_buildings()
	generate_bus_stops()
	generate_route_visual()
	print("✅ Stadt generiert!")

func generate_terrain() -> void:
	# Erstelle einfaches Terrain
	terrain = CSGBox3D.new()
	terrain.size = Vector3(2000, 20, 2000)
	terrain.position = Vector3(0, -10, 0)
	terrain.material = StandardMaterial3D.new()
	terrain.material.albedo_color = Color.GREEN
	terrain.material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	add_child(terrain)
	print("  ✓ Terrain erstellt")

func generate_buildings() -> void:
	# Erstelle Gebäude entlang der Route
	var building_positions = [
		Vector3(-50, 0, 0),
		Vector3(50, 0, -30),
		Vector3(-80, 0, 50),
		Vector3(100, 0, 20),
		Vector3(-120, 0, -60),
		Vector3(150, 0, -40),
	]
	
	for pos in building_positions:
		var building = create_building(pos)
		buildings.append(building)
		add_child(building)
	
	print("  ✓ %d Gebäude erstellt" % buildings.size())

func create_building(position: Vector3) -> Node3D:
	var building = Node3D.new()
	building.position = position
	
	# Hauptgebäude
	var box = CSGBox3D.new()
	box.size = Vector3(30, 40, 30)
	box.position = Vector3(0, 20, 0)
	
	var material = StandardMaterial3D.new()
	material.albedo_color = Color(0.7, 0.5, 0.3)  # Braun/Terracotta
	box.material = material
	
	building.add_child(box)
	
	# Dach
	var roof = CSGBox3D.new()
	roof.size = Vector3(32, 8, 32)
	roof.position = Vector3(0, 44, 0)
	
	var roof_material = StandardMaterial3D.new()
	roof_material.albedo_color = Color.RED
	roof.material = roof_material
	
	building.add_child(roof)
	
	return building

func generate_bus_stops() -> void:
	# Erstelle Haltestellen basierend auf der Route
	var stops_data = [
		{"name": "Zentrum Marktplatz", "pos": Vector3(0, 0, 0)},
		{"name": "Bahnhof", "pos": Vector3(30, 0, 30)},
		{"name": "Schulzentrum", "pos": Vector3(60, 0, -20)},
		{"name": "Westerstraße", "pos": Vector3(90, 0, -50)},
		{"name": "Südhang", "pos": Vector3(120, 0, -80)},
	]
	
	for stop in stops_data:
		var stop_marker = create_bus_stop(stop["name"], stop["pos"])
		bus_stops.append(stop_marker)
		add_child(stop_marker)
	
	print("  ✓ %d Haltestellen erstellt" % bus_stops.size())

func create_bus_stop(name: String, position: Vector3) -> Node3D:
	var stop = Node3D.new()
	stop.position = position
	
	# Zylinder für Haltestelle
	var cylinder = CSGCylinder3D.new()
	cylinder.radius = 2.5
	cylinder.height = 0.5
	
	var material = StandardMaterial3D.new()
	material.albedo_color = Color.YELLOW
	cylinder.material = material
	
	stop.add_child(cylinder)
	
	# Stange
	var pole = CSGCylinder3D.new()
	pole.radius = 0.3
	pole.height = 3
	pole.position = Vector3(0, 1.5, 0)
	
	var pole_material = StandardMaterial3D.new()
	pole_material.albedo_color = Color(0.2, 0.2, 0.2)
	pole.material = pole_material
	
	stop.add_child(pole)
	
	# Label
	var label_3d = Label3D.new()
	label_3d.text = name
	label_3d.position = Vector3(0, 3.5, 0)
	label_3d.font_size = 16
	stop.add_child(label_3d)
	
	return stop

func generate_route_visual() -> void:
	# Zeichne die Route als sichtbare Linie
	route_line = Path3D.new()
	route_line.name = "BusRoute"
	
	var curve = Curve3D.new()
	
	# Vereinfachte Route (der echten Route nachempfunden)
	var waypoints = [
		Vector3(0, 0.1, 0),
		Vector3(10, 0.1, 5),
		Vector3(30, 0.1, 30),
		Vector3(50, 0.1, 20),
		Vector3(60, 0.1, -20),
		Vector3(80, 0.1, -35),
		Vector3(100, 0.1, -50),
		Vector3(120, 0.1, -80),
	]
	
	for point in waypoints:
		curve.add_point(point)
	
	route_line.curve = curve
	add_child(route_line)
	
	# Zeichne die Linie visuell
	var immediate_mesh = ImmediateMesh.new()
	var material = StandardMaterial3D.new()
	material.albedo_color = Color.BLUE
	material.line_width = 4.0
	
	var mesh_instance = MeshInstance3D.new()
	mesh_instance.mesh = immediate_mesh
	mesh_instance.material_override = material
	
	immediate_mesh.surface_begin(Mesh.PRIMITIVE_LINE_STRIP)
	for point in waypoints:
		immediate_mesh.surface_add_vertex(point)
	immediate_mesh.surface_end()
	
	route_line.add_child(mesh_instance)
	
	print("  ✓ Route visualisiert")
