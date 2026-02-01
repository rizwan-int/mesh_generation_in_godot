@tool

extends MeshInstance3D

@export var update = false


func _ready():
	gen_mesh()

func _process(delta:float):
	if update:
		gen_mesh()


func gen_mesh():
	var a_mesh = ArrayMesh.new()
	var vertices := PackedVector3Array([
	#top
	Vector3(0,1,0),
	Vector3(1,1,0),
	Vector3(1,1,1),
	Vector3(0,1,1),
	#bottom
	Vector3(0,0,0),
	Vector3(1,0,0),
	Vector3(1,0,1),
	Vector3(0,0,1)
	
	])
	var indices := PackedInt32Array([
		0,1,2,
		0,2,3,
		3,2,7,
		2,6,7,
		2,1,6,
		1,5,6,
		1,4,5,
		1,0,4,
		0,3,7,
		4,0,7,
		6,5,4,
		4,7,6
		
		
	])
	var array = []
	array.resize(Mesh.ARRAY_MAX) 
	array[Mesh.ARRAY_VERTEX] = vertices
	array[Mesh.ARRAY_INDEX] = indices
	a_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,array)
	mesh = a_mesh
