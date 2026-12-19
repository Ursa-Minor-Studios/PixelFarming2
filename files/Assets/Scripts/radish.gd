extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.Resources.food += ResourceManager.Radish["food"]
		ResourceManager.Resources.water -= ResourceManager.Radish["water"]
		ResourceManager.Resources.money -= ResourceManager.Radish["cost"]
		set_process(false)



func _on_area_entered(area: Area2D) -> void:
	UserPlacement.can_place = false


func _on_area_exited(area: Area2D) -> void:
	UserPlacement.can_place = true


func _on_radish_timer_timeout() -> void:
	ResourceManager.Resources.food += ResourceManager.Radish["food"]
	ResourceManager.Resources.water -= ResourceManager.Radish["water"]



func _on_mouse_entered() -> void:
	InformationManager.cropName = ResourceManager.Radish["name"]
	InformationManager.timeLeftToGrow = %RadishTimer.time_left
	InformationManager.calories = ResourceManager.Radish["food"]
	InformationManager.waterProduction = ResourceManager.Radish["water"]
	InformationManager.area = ResourceManager.Radish["area"]
	
	


func _on_mouse_exited() -> void:
	InformationManager.cropName = ""
	InformationManager.timeLeftToGrow = 0
	InformationManager.calories = 0
	InformationManager.waterProduction = 0
	InformationManager.area = 0
