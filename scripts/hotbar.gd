extends Control

@export var gunIcon: Texture2D
@export var lassoIcon: Texture2D

signal slotSelected(slotNumber)
var selectedSlot: int = 1

@onready var slots = [$HBoxContainer/slot1,$HBoxContainer/slot2]
@onready var itemIcons = [$"HBoxContainer/slot1/item icon", $"HBoxContainer/slot2/item icon"]

func _ready() -> void:
	itemIcons[0].texture = gunIcon

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("slot1"):
		update_hotbar(1)
	elif event.is_action_pressed("slot2"):
		update_hotbar(2)
	
func update_hotbar(slotNumber):
	selectedSlot = slotNumber
	slotSelected.emit(slotNumber)
	for i in range(len(slots)):
		if i + 1 == selectedSlot:
			slots[i].modulate = Color(1.3,1.3,1.3)
		else:
			slots[i].modulate = Color.WHITE
