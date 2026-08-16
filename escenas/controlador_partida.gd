class_name ControladorPartida
extends Node

@export var partida : DatosPartida

var _ruta: String = "user://partida.tres"

func guardar_partida():
	partida.nivel_actual = Global.nivel_actual
	
	ResourceSaver.save(partida, _ruta)
	
func cargar_partida():
	if ResourceLoader.exists(_ruta):
		partida = load(_ruta)
		
		Global.nivel_actual = partida.nivel_actual	
