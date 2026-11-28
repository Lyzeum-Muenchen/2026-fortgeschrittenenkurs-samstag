extends Node

signal airports_updated(airports: Array[Airport])

var airports : Array[Airport]:
	set(new_val):
		airports = new_val
		airports_updated.emit(new_val)
