extends Node
class_name ResourceManager

static var income
static var expenses
static var foodProduction
static var waterProduction
static var powerProduction
static var powerConsumption
static var heliumProduction
static var helium3Production
static var timeScale
static var hasRan
static var netPower

static var Resources = {
	population = 4,
	politicalSupport = 0,
	money = 5000,
	food = 360000,
	water = 360,
	power = 2000,
	helium = 0,
	helium3 = 0,
}

static var Radish = {
	"area" = 32,
	"name" = "Radish", # 7000 Radish
	"cost" = 100,
	"food" = 7000,
	"water" = 63,
	"weight" = 105,
	"powerConsumption" = 420,
	"growthRate" = 35,
}

static var Garlic = {
	"area" = 32,
	"name" = "Garlic", # 3100 garlic
	"cost" = 100,
	"food" = 12400,
	"water" = 68.2,
	"weight" = 114.7,
	"powerConsumption" = 456,
	"growthRate" = 250,
}

static var Potato = {
	"area" = 32, # m^2
	"name" = "Potato", # 160 potatoes
	"cost" = 100, # $
	"food" = 26240, # Calories/ # crops in 32m^2
	"water" = 27.2, # Liters / #crops in 32m^2
	"weight" = 59, # Total weight in kg
	"powerConsumption" = 236, # 4W/kg
	"growthRate" = 75 # days
}

static var Watermelon = {
	"area" = 32,
	"name" = "Watermelon", #23 Watermelon
	"cost" = 100,
	"food" = 31165,
	"water" = 207,
	"weight" = 460,
	"powerConsumption" = 1840,
	"growthRate" = 70,
}

static var SweetPotatoes = {
	"area" = 32,
	"name" = "Sweet Potatoes", # 344 Sweet Potatoes
	"cost" = 100,
	"food" = 34400,
	"water" = 34.4,
	"weight" = 78,
	"powerConsumption" = 312,
	"growthRate" = 85,
}

static var Turnip = {
	"area" = 32,
	"name" = "Turnip", # 1050 Turnip
	"cost" = 100,
	"food" = 35700,
	"water" = 117.6,
	"weight" = 128,
	"powerConsumption" = 512,
	"growthRate" = 40,
}

static var Beetroot = {
	"area" = 32,
	"name" = "Beetroot", # 1056 Beetroot
	"cost" = 100,
	"food" = 36960,
	"water" = 73.92,
	"weight" = 132,
	"powerConsumption" = 528,
	"growthRate" = 50,
}

static var Onions = {
	"area" = 32,
	"name" = "Onion", #3100 Onions
	"cost" = 100,
	"food" = 136400,
	"water" = 403,
	"weight" = 340,
	"powerConsumption" = 1360,
	"growthRate" = 85,
}

static var Carrot = {
	"area" = 32,
	"name" = "Carrot", #5500 carrots
	"cost" = 200,
	"food" = 137500,
	"water" = 368.5,
	"weight" = 335.5,
	"powerConsumption" = 1342,
	"growthRate" = 50
}






# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	foodProduction = 0
	timeScale = 1
	hasRan = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%Population.text = "Population: " + str(Resources.population)
	%PoliticalSupport.text = "Political Support: " + str(Resources.politicalSupport)
	%Money.text = "Money: " + str(Resources.money)
	%Food.text = "Food: " + str(Resources.food)
	%Water.text = "Water: " + str(Resources.water)
	%Power.text = "Power: " + str(Resources.power)
	%Helium.text = "Helium-3: " + str(Resources.helium)
	%Helium3.text = "Deuterium: " + str(Resources.helium3)
	netPower = powerProduction - powerConsumption


func _on_resource_timer_timeout() -> void:
	pass
