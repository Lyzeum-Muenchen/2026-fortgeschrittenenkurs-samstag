class_name AirportImporter
extends RefCounted

var csv_path: String = "res://assets/airports_europe.csv"

func load_airports() -> Array[Airport]:
	var airports: Array[Airport] = []
	
	if not FileAccess.file_exists(csv_path):
		push_error("CSV-File not found: %s" % csv_path)
		return []
	
	var file = FileAccess.open(csv_path, FileAccess.READ)
	
	var line_index = 0
	while not file.eof_reached():
		var row = file.get_csv_line(",")
		line_index += 1
		
		if row.size() < 7:
			continue
		# skip first line
		if line_index == 1:
			continue
		var entry = Airport.new()
		entry.rank = row[0].to_int()
		entry.iata_code = row[1]
		entry.airport_name = row[2]
		entry.latitude = row[3].to_float()
		entry.longitude = row[4].to_float()
		entry.passengers_millions = row[5].to_int()
		entry.country = row[6]
		
		var enabled_airports = [2, 10, 78] # AMS, MUC,IBZ aktiv
		entry.enabled = line_index in enabled_airports
		
		airports.append(entry)
	file.close()
	return airports
