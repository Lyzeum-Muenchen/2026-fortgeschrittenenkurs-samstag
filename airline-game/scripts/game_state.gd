extends Node

signal airports_updated(airports: Array[Airport])

signal airport_updated(airport: Airport)

var airports_by_iata: Dictionary[String, Airport] = {}

var airports : Array[Airport]:
	set(new_val):
		airports = new_val
		
		airports_by_iata = {}
		for airport in airports:
			airports_by_iata[airport.iata_code] = airport
			
		airports_updated.emit(new_val)
		
func add_passenger(passenger: Passenger) -> void:
	var airport = airports_by_iata[passenger.start_airport]
	airport.passengers.append(passenger)
	airport_updated.emit(airport)
	
