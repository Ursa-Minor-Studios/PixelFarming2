extends Area2D
var timeLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.foodProduction += ResourceManager.Potato["food"]
		ResourceManager.Resources.money -= ResourceManager.Potato["cost"]
		ResourceManager.Resources.water -= ResourceManager.Potato["water"]
		# ResourceManager.powerConsumption += ResourceManager.Potato["powerConsumption"]
		set_process(false)


func _on_area_entered(area: Area2D) -> void:
	UserPlacement.can_place = false

func _on_area_exited(area: Area2D) -> void:
	UserPlacement.can_place = true

func _on_potato_timer_timeout() -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.Resources.food += ResourceManager.Potato["food"]
		ResourceManager.Resources.water += ResourceManager.Potato["water"]
		ResourceManager.hasRan = true


func _on_mouse_entered() -> void:
	InformationManager.cropName = "Potato"
	InformationManager.timeLeftToGrow = %PotatoTimer.time_left
	InformationManager.calories = ResourceManager.Potato["food"]
	InformationManager.waterProduction = ResourceManager.Potato["water"]
	InformationManager.area = ResourceManager.Potato["area"]


func _on_mouse_exited() -> void:
	InformationManager.cropName = ""
	InformationManager.timeLeftToGrow = 0
	InformationManager.calories = 0
	InformationManager.waterProduction = 0
	InformationManager.area = 0
