extends Control

@onready var InventoryLabel = $InventoryLabel


var IsOpen := false
	
	
func UpdateInventoryLabel(Items : Array):
	for Item in Items:
		InventoryLabel.text += "%s\n" % Item

func _unhandled_input(_event):
	if Input.is_action_just_pressed("OpenInventory"):
		if not IsOpen:
			Open()
			

func Open():
	visible = true
	IsOpen = true
	get_tree().paused = true
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED

func Close():
	visible = false
	IsOpen = false
	get_tree().paused = false
	process_mode = Node.PROCESS_MODE_ALWAYS
	


func _on_button_pressed():
	Close()
