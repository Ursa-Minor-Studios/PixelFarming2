extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.foodProduction += ResourceManager.Carrot["food"]
		ResourceManager.Resources.money -= ResourceManager.Carrot["cost"]
		ResourceManager.Resources.water -= ResourceManager.Carrot["water"]
		#ResourceManager.Resources.power -= ResourceManager.Potato["powerConsumption"]
		set_process(false)


func _on_area_entered(area: Area2D) -> void:
	UserPlacement.can_place = false
	
	

func _on_area_exited(area: Area2D) -> void:
	UserPlacement.can_place = true
	InformationManager.cropName = ""
	InformationManager.timeLeftToGrow = 0
	InformationManager.calories = 0
	InformationManager.waterProduction = 0
	InformationManager.area = 0



func _on_carrot_timer_timeout() -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.Resources.money -= ResourceManager.Carrot["cost"]
		ResourceManager.Resources.food += ResourceManager.Carrot["food"]
		ResourceManager.Resources.water += ResourceManager.Carrot["water"]
		ResourceManager.hasRan = true


func _on_mouse_entered() -> void:
	InformationManager.cropName = "Carrot"
	InformationManager.timeLeftToGrow = %CarrotTimer.time_left
	InformationManager.calories = ResourceManager.Carrot["food"]
	InformationManager.waterProduction = ResourceManager.Carrot["water"]
	InformationManager.area = ResourceManager.Carrot["area"]


func _on_mouse_exited() -> void:
	InformationManager.cropName = ""
	InformationManager.timeLeftToGrow = 0
	InformationManager.calories = 0
	InformationManager.waterProduction = 0
	InformationManager.area = 0
