@tool
extends Node

@export var compute : bool:
	get: return false
	set(value): make_cubemap()

func make_cubemap():
	var images = [
		load("res://assets/cubemap/background_clouds_x_z.png"),
		load("res://assets/cubemap/background_clouds_x_z.png"),
		load("res://assets/cubemap/background_solid_sky_py.png"),
		load("res://assets/cubemap/background_solid_cloud_ny.png"),
		load("res://assets/cubemap/background_clouds_x_z.png"),
		load("res://assets/cubemap/background_clouds_x_z.png")
	]

	var cubemap = Cubemap.new()
	cubemap.create_from_images(images)
	ResourceSaver.save(cubemap, "res://cubemap.res", ResourceSaver.FLAG_COMPRESS)
