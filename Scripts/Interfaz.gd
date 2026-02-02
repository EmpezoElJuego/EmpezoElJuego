extends CanvasLayer

var progresoMAX1 : int
@export var progresoMAX2 : int
var TickMoney : int = 1
@export var nieve : bool = false
@export var nieveint : int = 0
@export var NivelBajada : bool = false
func _ready():
	progresoMAX1 = int(GameManager.TiempoText)
	GameManager.Pausado = false
	GameManager.CargaDeHabilidad = 0
	GameManager.Ganado = false
	GameManager.Perdido = false
	if NivelBajada == true:
		GameManager.Bajada = true
	$Perdido.process_mode = Node.PROCESS_MODE_DISABLED
	$Ganado.process_mode = Node.PROCESS_MODE_DISABLED
func _process(delta):
	if GameManager.Perdido == true && GameManager.Ganado == false:
		$Perdido.visible = true
		$Perdido.process_mode = Node.PROCESS_MODE_ALWAYS
		GameManager.Pausado = true
		GameManager.CacheMoney = 0
	if GameManager.Ganado == true && GameManager.Perdido == false:
		$Ganado.visible = true
		$Ganado.process_mode = Node.PROCESS_MODE_ALWAYS
		GameManager.Pausado = true
		TickMoney -= 1
		if TickMoney == 0:
			GameManager.Money += GameManager.CacheMoney
	if GameManager.Pausado == true:
		$Control.visible = false
	if int(GameManager.TiempoText) == 0:
		$Control/CTQ.max_value = progresoMAX2
		$Control/CTQ/Luna.visible = false
		$Control/CTQ/Win.visible = true
	if nieve == true:
		GameManager.Deshielo = false
		GameManager.NieveActiva = true
		if int(GameManager.TiempoText) <= nieveint && GameManager.TenemosQueHelar == false && GameManager.CambioDeTiempo == false:
			$"Control/Dia normal".visible = false
			$"Control/Dia de calor".visible = true
			GameManager.Deshielo = true
			GameManager.NieveActiva = false
		if GameManager.CambioDeTiempo == true || GameManager.TenemosQueHelar == true:
			$"Control/Dia normal".visible = true
			$"Control/Dia de calor".visible = false
			GameManager.Deshielo = false
			GameManager.NieveActiva = true
			
	$Control/CTQ.value = int(GameManager.TiempoText)
	$Control/Special.text = GameManager.SpecialText
	$Control/TiempoSpecial.text = str(int(round($Timer.time_left)))
	if GameManager.CargaDeHabilidad == 6:
		$Timer.start()
		GameManager.CargaDeHabilidad = 7





func _on_timer_timeout():
	GameManager.CargaDeHabilidad = 0
