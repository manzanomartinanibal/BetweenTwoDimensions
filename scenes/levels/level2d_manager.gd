extends Node2D

class_name level2d

signal switch3d

var direction : int
@export var player : CharacterBody2D

@onready var tilemap_layer : TileMapLayer = $TileMapLayer

var leveldata : Array

@export var finish_element : Node

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("switch_dimension"):
		switch3d.emit(direction,player.global_position)
