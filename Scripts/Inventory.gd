extends Control

@onready var InventoryLabel = $InventoryLabel


var IsOpen := false
	
	
func UpdateInventoryLabel(Items : Array) -> void:
	InventoryLabel.text = ""
	for Item in Items:
		InventoryLabel.text += "%s\n" % Item.ItemName

func _unhandled_input(_Event) -> void:
	if Input.is_action_just_pressed("OpenInventory"):
		if not IsOpen and not get_tree().paused:
			Open()
			

func Open() -> void:
	visible = true
	IsOpen = true
	get_tree().paused = true

func Close() -> void:
	visible = false
	IsOpen = false
	get_tree().paused = false
	


func OnButtonPressed() -> void:
	Close()
