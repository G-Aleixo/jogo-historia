class_name EquipmentDefinition
extends ItemDefinition

@export var slot: EquipmentSlot
@export var modifiers: Array[StatModifier]
@export var weapon_data: WeaponData

enum EquipmentSlot {
	HEAD,
	BODY,
	HANDS,
	LEGS,
	FEET,
	WEAPON
}
