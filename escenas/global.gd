extends Node


var inventory: Array[ItemData] = []
const MAX_SLOTS := 6

var escena_actual = null

var nivel_actual : int

var nivel_final : int

var botellaGlobal : int

var telePrendida : bool = false
var mochilaAbierta : bool = false
var billetera_agarrada : bool = false
var botella_agarrada : bool = false
var encendedor_agarrado : bool = false
var puchos_agarrados : bool = false
var llaves_agarradas : bool = false
var celular_agarrado : bool = false
var agua_agarrada : bool = false
var controlRemoto_agarrado : bool = false 
var teleCanal : int = 1

var todosLosObjetos : bool = false

enum colorLuz {
	ROJO,
	VERDE,
	AZUL
}

signal color_changed(nuevo_color)

var color_actual = colorLuz.ROJO

@export var conteo_final = 300.0

@export var change_time = 5.0

func _ready():
	
	var root = get_tree().root
	escena_actual = root.get_child(-1)
	nivel_actual = 1
	
	botellaGlobal = 1 
	
	color_changed.emit(color_actual)
	loop_colors()
	
	
	
func goto_scene(path):
	_deferred_goto_scene.call_deferred(path)


func _deferred_goto_scene(path):
	#elimina la escena actual
	print(escena_actual)
	escena_actual.free()

	var s = ResourceLoader.load(path)

	escena_actual = s.instantiate()
	#añade la nueva escena
	get_tree().root.add_child(escena_actual)

func add_item(item: ItemData) -> bool:
	
	
	inventory.append(item)
	print("Inventario actual:", inventory)
	return true

func get_color():
	match color_actual:
		colorLuz.ROJO:
			return Color(1.0, 0.204, 0.086, 1.0)
		colorLuz.VERDE:
			return Color(0.102, 0.922, 0.125, 1.0)
		colorLuz.AZUL:
			return Color(0.0, 0.369, 0.69, 1.0)
			

func loop_colors() -> void:
	while true:
		await get_tree().create_timer(change_time).timeout
		color_actual = (color_actual + 1) % 3
		color_changed.emit(color_actual)
		print("el color actual es:", color_actual)

func tiempo_total() -> void:
		await get_tree().create_timer(conteo_final).timeout
		inventory = []
		telePrendida = false
		mochilaAbierta  = false
		billetera_agarrada  = false
		botella_agarrada  = false
		encendedor_agarrado  = false
		puchos_agarrados = false
		llaves_agarradas = false
		celular_agarrado  = false
		agua_agarrada = false
		controlRemoto_agarrado  = false 
		teleCanal  = 1
		Global.goto_scene("res://escenas/escena_final_malo.tscn")
		
