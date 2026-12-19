extends Timer
class_name DateManager

static var day
static var month
static var year


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	day = 14
	month = 10
	year = 2029


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if month == 1 || month == 3 || month == 5 || month == 7 || month == 8 || month == 10 || month == 12:
		if day > 31:
			month += 1
			day = 1
	elif month == 4 || month == 6 || month == 9 || month == 11:
		if day > 30:
			month += 1
			day = 1
	elif month == 2 && year % 4 != 0:
		if day > 28:
			month += 1
			day = 1
	elif month == 2 && year % 4 == 0:
		if day > 29:
			month += 1
	if month > 12:
		year += 1
		month = 1
		day = 1
	
	%Day.text = str(day) + "/"
	%Month.text = str(month) + "/"
	%Year.text = str(year)

func _on_timeout() -> void:
	if UserPlacement.buildingPlaced == true:
		day += 1
