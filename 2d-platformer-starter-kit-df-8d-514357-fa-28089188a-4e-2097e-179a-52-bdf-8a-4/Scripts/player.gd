extends CharacterBody2D

# Asegúrate de que estas variables estén en la plantilla, si no, añádelas:
@export var projectile_scene: PackedScene # Asignar Projectile.tscn en el Inspector
const SHOOT_COOLDOWN = 0.3 # Cadencia de disparo

# --- Función de Disparo (Integrada al controlador de la plantilla) ---
func shoot():
	# Solo dispara si el temporizador está detenido
	if $ShootTimer.is_stopped(): 
		
		# 1. Instanciar y posicionar
		var projectile = projectile_scene.instantiate()
		projectile.global_position = $Muzzle.global_position
		
		# 2. Determinar la dirección
		var direction = 1.0 
		# Adaptar a cómo la plantilla voltea el sprite: si usa flip_h o scale.x
		if $ColorRect.scale.x < 0: # Adaptado a la implementación nativa de ColorRect
			direction = -1.0 
		
		# 3. Iniciar y añadir al nivel
		projectile.start(direction)
		get_parent().add_child(projectile)
		
		# 4. Reiniciar el temporizador
		$ShootTimer.start(SHOOT_COOLDOWN)


# --- Input de Disparo (Añadir al manejo de input de la plantilla) ---
# Si la plantilla usa _physics_process para inputs, añádelo allí. 
# Si usa _unhandled_input, añádelo así:
func _unhandled_input(event):
	# Aquí iría el input original de la plantilla (ej. movimiento)
	# ...
	
	# Input para el disparo
	if event.is_action_pressed("shoot"): 
		shoot()

# NOTA: El código de movimiento (velocity.x, velocity.y, move_and_slide) 
# debe mantenerse del controlador de la plantilla para aprovechar su suavidad.
