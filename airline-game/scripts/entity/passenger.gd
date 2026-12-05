class_name Passenger
extends RefCounted

var start_airport: String
var dest_airport: String

static func create_passenger(start: Airport, dest: Airport) -> Passenger:
	var new_passenger = Passenger.new()
	new_passenger.start_airport = start.iata_code
	new_passenger.dest_airport = dest.iata_code
	return new_passenger
