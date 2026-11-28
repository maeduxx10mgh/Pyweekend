## Inventario global del jugador (NO necesita Autoload).
## Al ser "static", los datos sobreviven al cambiar de escena.
##
## Uso:  Inventory.add_item("cerbatana")
##       Inventory.has_item("dardo_fuego")
##
## IDs de objetos del juego (sugeridos): "cerbatana", "dardo_fuego", "agua_bendita"
class_name Inventory
extends RefCounted

static var _items: Array[String] = []


static func add_item(id: String) -> void:
	if not _items.has(id):
		_items.append(id)


static func has_item(id: String) -> bool:
	return _items.has(id)

## ¿Que contiene el inventario?
static func get_items() -> Array[String]:
	return _items.duplicate()


## Llamar al reiniciar la partida (Game Over / volver al menú).
static func reset() -> void:
	_items.clear()
