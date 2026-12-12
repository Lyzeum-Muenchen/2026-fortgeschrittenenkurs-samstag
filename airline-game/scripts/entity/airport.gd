class_name Airport
extends RefCounted

var rank: int
var iata_code: String
var airport_name : String
var latitude: float
var longitude: float
var passengers_millions: int
var country: String

var enabled: bool
var passengers: Array[Passenger] = []
