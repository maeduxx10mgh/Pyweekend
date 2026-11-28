## Escena de PRUEBA: muestra cómo reaccionar a las señales de los Interactable.
## Se puede borrar sin afectar a los demás scripts.
extends Node2D

@onready var _info: Label = $HUD/Info


func _ready() -> void:
	# Todos los Interactable se registran solos en el grupo "interactables".
	for node in get_tree().get_nodes_in_group("interactables"):
		node.blocked.connect(func(_player, message): _info.text = message)
		node.interacted.connect(func(_player): _info.text = "Inventario: %s" % [Inventory.get_items()])


## Conectada desde el editor a la señal "interacted" del diablito.
## Aquí iría el inicio del combate por turnos.
func _on_devil_interacted(player: Player) -> void:
	_info.text = "¡COMBATE! (controles bloqueados 2 s)"
	player.controls_enabled = false
	await get_tree().create_timer(2.0).timeout
	player.controls_enabled = true
	_info.text = "Fin del combate de prueba"
