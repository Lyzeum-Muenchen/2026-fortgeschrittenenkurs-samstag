extends Node2D


func _ready() -> void:
	var importer = AirportImporter.new()
	var airports = importer.load_airports()
	GameState.airports = airports
