class_name InventorySystem
extends System

func add_item(inventory: C_Inventory, item: ItemInstance):
	if item.definition.max_stack > 1:
		for exisiting_item in inventory.items:
			if exisiting_item.definition.id == item.definition.id:
				var space = exisiting_item.definition.max_stack - exisiting_item.quantity
				
				if space > 0:
					var amount = min(space, item.quantity)
					
					exisiting_item.quantity += amount
					item.quantity -= amount
					
					if item.quantity <= 0:
						return true
	if inventory.items.size() < inventory.max_slots:
		inventory.items.append(item)
		return true
	
	# could not insert all items
	return false 
