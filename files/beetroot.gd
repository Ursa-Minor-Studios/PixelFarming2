extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if UserPlacement.buildingPlaced == true:
		ResourceManager.Resources.food += ResourceManager.Beetroot["food"]
		ResourceManager.Resources.water -= ResourceManager.Beetroot["water"]
		ResourceManager.Resources.money -= ResourceManager.Beetroot["cost"]
		set_process(false)

func _on_area_entered(area: Area2D) -> void:
	UserPlacement.can_place = false

func _on_area_exited(area: Area2D) -> void:
	UserPlacement.can_place = true


func _on_beetroot_timer_timeout() -> void:
	ResourceManager.Resources.food += ResourceManager.Beetroot["food"]
	ResourceManager.Resources.water -= ResourceManager.Beetroot["water"]


func _on_mouse_entered() -> void:
	InformationManager.cropName = ResourceManager.Beetroot["name"]
	InformationManager.timeLeftToGrow = %BeetrootTimer.time_left
	InformationManager.calories = ResourceManager.Beetroot["food"]
	InformationManager.waterProduction = ResourceManager.Beetroot["water"]
	InformationManager.area = ResourceManager.Beetroot["area"]

func _on_mouse_exited() -> void:
	InformationManager.cropName = ""
	InformationManager.timeLeftToGrow = 0
	InformationManager.calories = 0
	InformationManager.waterProduction = 0
	InformationManager.area = 0
