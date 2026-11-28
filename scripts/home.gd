extends Control # Или Node, смотря что у тебя в корне Home

# Пути к твоим узлам (проверь названия!)
@onready var results_panel = $Panel # Панель, которую ты только что создала
@onready var results_text = $Panel/Label # Текст внутри панели

func _ready():
	# Скрываем панель при запуске игры
	results_panel.visible = false

# --- Кнопка СТАРТ ---
func _on_button_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/CubeRoot.tscn")

# --- Кнопка ВЫХОД ---
func _on_button_exit_pressed() -> void:
	get_tree().quit()

# --- Кнопка РЕЗУЛЬТАТЫ ---
func _on_button_result_pressed() -> void: # Название функции под твою кнопку
	# Показываем/скрываем панель
	results_panel.visible = not results_panel.visible
	
	# Если панель открылась, загружаем результаты
	if results_panel.visible:
		load_results()

# --- Чтение файла с результатами ---
func load_results() -> void:
	# Открываем файл, который мы сохраняли в игре
	var file = FileAccess.open("user://results.txt", FileAccess.READ)
	if file:
		var content = file.get_as_text()
		file.close()
		
		if content == "":
			results_text.text = "Пока нет результатов."
		else:
			results_text.text = content
	else:
		results_text.text = "Файл с результатами не найден."
