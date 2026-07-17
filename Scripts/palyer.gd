extends CharacterBody3D
@onready var camera = $Camera3D
# @export para ver la variable desde el inspector y cambiarla a gusto
@export var Sensibility = 0.003
const SPEED = 5.0
const JUMP_VELOCITY = 4.5

## Variables para la rotación de la camara
var rotation_y : float = 0.0
var rotation_x : float = 0.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
## Funcion nativa para recepcion de datos
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:  ##Condicional si se recibe rotacion del Mouse
		rotate_camera(event)  ##funcion si el evento de rotar camara ocurre
	
##Funcion para la rotación
func rotate_camera (event):
	if event is InputEventMouseMotion:
		#Rotación sobre el eje y va a ser igual a el movimiento en x del raton rotado de alli el menos.
		rotate_y(-event.relative.x * Sensibility)
		## La rotacion en x se hace sobre la camara y no sobre el objeto
		camera.rotate_x(-event.relative.y * Sensibility)
		#Limite Clamp y se hace el limite sobre la rotacion de la camara
		camera.rotation.x = clamp(camera.rotation.x,deg_to_rad(-90),deg_to_rad(90)) 
	
##Función de inicio se ejecuta cuando carga el nodo en la escena
func  _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
