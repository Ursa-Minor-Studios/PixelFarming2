extends Node2D
class_name UserPlacement
###########################################################
###  SCRIPT SECTION #1: USER PLACEMENT
###  DESCRIPTION: Contains the user placement system
###########################################################

var Crops = {
	beetroot = preload("res://Assets/Crops/Beetroot.tscn"),
	garlic = preload("res://Assets/Crops/Garlic.tscn"),
	onion = preload("res://Assets/Crops/Onion.tscn"),
	sweetPotato = preload("res://Assets/Crops/SweetPotato.tscn"),
	turnip = preload("res://Assets/Crops/Turnip.tscn"),
	watermelon = preload("res://Assets/Crops/Watermelon.tscn"),
	potato = preload("res://Assets/Crops/Potato.tscn"),
	carrot = preload("res://Assets/Crops/Carrot.tscn"),
	radish = preload("res://Assets/Crops/Radish.tscn"),
}

var buildingModes = ["SingleBuild", "Multi-Build", "Delete", "View"] # Array contining different building modes

# Declared Variables
static var selectedCrop
var cropInstance
var currentBuildMode
static var isActivelyBuilding: bool
static var buildingPlaced: bool = true
var tileSize = Vector2(128, 128)
var crop = get_tree().get_nodes_in_group("Crops")
var mousePositon = get_global_mouse_position()
var targetCrop
static var can_place
static var crop_checked


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	can_place = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(buildingPlaced == false && isActivelyBuilding == true):
		cropInstance.position = get_global_mouse_position().snapped(tileSize)
	if ResourceManager.Resources.money < targetCrop["cost"]:
		can_place = false


func placementSystem():
	isActivelyBuilding = true
	if (isActivelyBuilding == true && can_place == true):
		if currentBuildMode != buildingModes[2] && currentBuildMode != buildingModes[3]:
			cropInstance = selectedCrop.instantiate()
			cropInstance.input_event.connect(_on_crop_clicked.bind(cropInstance))
			cropInstance.area_entered.connect(_on_area_entered.bind(cropInstance))
			$Game.add_child(cropInstance)

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if can_place == true:
				buildingPlaced = true
				if(currentBuildMode == buildingModes[0]):
					if(isActivelyBuilding == true):
						cropInstance.position = get_global_mouse_position().snapped(tileSize)
						ResourceManager.Resources.money -= targetCrop["cost"]
					elif(currentBuildMode == buildingModes[1]):
						if(isActivelyBuilding == true):
							placementSystem()
						isActivelyBuilding = false
						cropInstance.position = get_global_mouse_position().snapped(tileSize)
						isActivelyBuilding = true

func _on_area_entered(viewport, event, shape_idx):
	queue_free()

# Runs when someone presses the delete button. Deletes the crop once someone clicks on it.
func _on_crop_clicked(viewport, event, shape_idx, unwanted_crop):
	if event is InputEventMouseButton and event.is_pressed() and currentBuildMode == buildingModes[2]:
		unwanted_crop.queue_free()

func _on_build_button_pressed() -> void:
	currentBuildMode = buildingModes[0]

func _on_multi_build_button_pressed() -> void:
	currentBuildMode = buildingModes[1]

func _on_delete_button_pressed() -> void:
	currentBuildMode = buildingModes[2]

func _on_view_button_pressed() -> void:
	currentBuildMode = buildingModes[3]
	
func _on_radish_pressed() -> void:
	selectedCrop = Crops.radish
	targetCrop = ResourceManager.Radish
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_garlic_button_pressed() -> void:
	selectedCrop = Crops.garlic
	targetCrop = ResourceManager.Garlic
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_potato_button_pressed() -> void:
	selectedCrop = Crops.potato
	targetCrop = ResourceManager.Potato
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_watermelon_button_pressed() -> void:
	selectedCrop = Crops.watermelon
	targetCrop = ResourceManager.Watermelon
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_sweet_potato_button_pressed() -> void:
	selectedCrop = Crops.sweetPotato
	targetCrop = ResourceManager.SweetPotatoes
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_turnip_button_pressed() -> void:
	selectedCrop = Crops.turnip
	targetCrop = ResourceManager.Turnip
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_beetroot_button_pressed() -> void:
	selectedCrop = Crops.beetroot
	targetCrop = ResourceManager.Beetroot
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_carrot_button_pressed() -> void:
	selectedCrop = Crops.carrot
	targetCrop = ResourceManager.Carrot
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
func _on_onion_button_pressed() -> void:
	selectedCrop = Crops.onion
	targetCrop = ResourceManager.Onions
	if ResourceManager.Resources.money >= targetCrop["cost"]:
		buildingPlaced = false
		placementSystem()
