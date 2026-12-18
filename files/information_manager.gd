extends Node
class_name InformationManager

static var cropName
static var timeLeftToGrow
static var calories
static var waterProduction
static var area


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cropName = ""

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%Info_CropName.text = "Crop: " + cropName
	%Info_TimeLeft.text = "Grown In: " + str(round(timeLeftToGrow)) + "s"
	%Info_FoodProduction.text = "Calories: " + str(calories)
	%Info_WaterProduction.text = "Water: " + str(waterProduction) + "L"
	%Info_Area.text = "Area: " + str(area) + "m^2"
