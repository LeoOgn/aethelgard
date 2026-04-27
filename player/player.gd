extends CharacterBody2D

@export var speed: float = 200.0

@onready var animated_sprite_2d = $AnimatedSprite2D

func _physics_process(_delta: float) -> void:
	var input_direction := Vector2.ZERO
	
	# Получаем ввод с клавиатуры (стрелки или WASD)
	input_direction.x = Input.get_axis("ui_left", "ui_right")
	input_direction.y = Input.get_axis("ui_up", "ui_down")
	
	# Нормализуем вектор движения для корректной скорости по диагонали
	if input_direction.length() > 0:
		input_direction = input_direction.normalized()
	
	velocity = input_direction * speed
	
	# Обновляем анимацию
	_update_animation(input_direction)
	
	move_and_slide()

func _update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		animated_sprite_2d.play("idle")
	else:
		animated_sprite_2d.play("run")
		
		# Отражаем спрайт по горизонтали в зависимости от направления
		if direction.x < 0:
			animated_sprite_2d.flip_h = true
		elif direction.x > 0:
			animated_sprite_2d.flip_h = false
