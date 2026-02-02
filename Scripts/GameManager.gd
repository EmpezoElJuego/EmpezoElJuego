extends Node

var Planta
var Hielo = preload("res://Prefabs/Charcos De agua.tscn")
var PlantasBasicas
var aparicion : int = 10
var PlantaSeleccionada : String
var InstanceLike = true
var CambioDeTiempo : bool = false
var TiempoText : String
var SpecialText : String
var CargaDeHabilidad : int = 0
var EjecutarHabilidad : bool = false
var Ganado : bool = false
var Perdido : bool = false
var Pausado : bool = false
var Nivel : int = 20
var WorldLevel : String
var Mover : bool = true
var TenemosQueHelar : bool = false
var Deshielo : bool = false
var NieveActiva : bool = false
var Bajada : bool = false
var ElectrinoPowerUp : bool = false
var Desbloqueo 

var change_scene : String

var CacheMoney : int
var Money : int 
@export var For : int
func _process(delta):
	
	#Hablidad
	if CargaDeHabilidad == 0:
		SpecialText = "///////"
	if CargaDeHabilidad == 1:
		SpecialText = "S"
	if CargaDeHabilidad == 2:
		SpecialText = "Sp"
	if CargaDeHabilidad == 3:
		SpecialText = "Spe"
	if CargaDeHabilidad == 4:
		SpecialText = "Spec"
	if CargaDeHabilidad == 5:
		SpecialText = "Specia"
	if CargaDeHabilidad >= 6:
		SpecialText = "Special"
	
	#Plantas Seleccionadas
	if PlantaSeleccionada == "Mazorca":
		Planta = preload("res://Prefabs/Exterminadores/mazorca_de_la_plata.tscn")
	if PlantaSeleccionada == "Pidu":
		Planta = preload("res://Prefabs/Exterminadores/Pidu.tscn")
	if PlantaSeleccionada == "Electroposte":
		Planta = preload("res://Prefabs/Exterminadores/Electroposte.tscn")
	if PlantaSeleccionada == "Trampo":
		Planta = preload("res://Prefabs/Exterminadores/Trampo.tscn")
	if PlantaSeleccionada == "HongoArmadillo":
		Planta = preload("res://Prefabs/Exterminadores/HongoArmadillo.tscn")
	if PlantaSeleccionada == "Bastillo":
		Planta = preload("res://Prefabs/Exterminadores/bastillo.tscn")
	if PlantaSeleccionada == "Pinchu":
		Planta = preload("res://Prefabs/Exterminadores/Pinchu.tscn")
	if PlantaSeleccionada == "Arbolin":
		Planta = preload("res://Prefabs/Exterminadores/Arbolin.tscn")
	if PlantaSeleccionada == "Firepapash":
		Planta = preload("res://Prefabs/Exterminadores/Firepapash.tscn")
	if PlantaSeleccionada == "Barrilin":
		Planta = preload("res://Prefabs/Exterminadores/Barrilin.tscn")
	if PlantaSeleccionada == "Fueguidu":
		Planta = preload("res://Prefabs/Exterminadores/Fueguidu.tscn")
	if PlantaSeleccionada == "HieloHelado":
		Planta = preload("res://Prefabs/Exterminadores/hielo_helado.tscn")
	if PlantaSeleccionada == "AlguinoSalvaje":
		Planta = preload("res://Prefabs/Exterminadores/Alguino Salvaje.tscn")
	if PlantaSeleccionada == "AcidoSuperAcido":
		Planta = preload("res://Prefabs/Exterminadores/Acido super acido.tscn")
	if PlantaSeleccionada == "PixelPidu":
		Planta = preload("res://Prefabs/Exterminadores/PixelPidu.tscn")
