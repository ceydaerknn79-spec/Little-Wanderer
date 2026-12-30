extends Control

func _ready():
	var menu = VBoxContainer.new()
	add_child(menu)
	menu.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	menu.offset_left = -195
	menu.offset_right = 195
	menu.offset_top = -245
	menu.offset_bottom = 245
	menu.add_theme_constant_override("separation", 18)

	var title = Label.new()
	title.text = "LITTLE\nWANDERER"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 56)
	title.add_theme_color_override("font_color", Color("#F6E8BD"))
	menu.add_child(title)

	var space = Control.new()
	space.custom_minimum_size.y = 20
	menu.add_child(space)

	create_button(menu, "OYUNA BAŞLA", "#66834C")
	create_button(menu, "DEVAM ET", "#344E39")
	create_button(menu, "AYARLAR", "#344E39")


func create_button(parent, button_text, color):
	var button = Button.new()
	button.text = button_text
	button.custom_minimum_size = Vector2(390, 72)
	button.add_theme_font_size_override("font_size", 26)
	button.add_theme_color_override("font_color", Color("#FFF1CD"))
	button.add_theme_color_override("font_hover_color", Color("#FFFFFF"))

	var normal = StyleBoxFlat.new()
	normal.bg_color = Color(color)
	normal.border_color = Color("#B7BD85")
	normal.set_border_width_all(3)
	normal.set_corner_radius_all(6)
	normal.shadow_color = Color("#182C24")
	normal.shadow_size = 4
	normal.shadow_offset = Vector2(0, 5)

	var hover = normal.duplicate()
	hover.bg_color = Color("#81995E")

	var pressed = normal.duplicate()
	pressed.bg_color = Color("#263C2C")

	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)

	parent.add_child(button)

	if button_text == "OYUNA BAŞLA":
		button.pressed.connect(start_game)
	elif button_text == "DEVAM ET":
		button.pressed.connect(continue_game)


func start_game():
	var config = ConfigFile.new()
	config.set_value("game", "level", 1)
	config.save("user://save.cfg")
	get_tree().change_scene_to_file("res://Scenes/Levels/Level_01.tscn")


func continue_game():
	var config = ConfigFile.new()
	config.load("user://save.cfg")
	var level = config.get_value("game", "level", 1)

	var path = "res://Scenes/Levels/Level_0" + str(level) + ".tscn"
	get_tree().change_scene_to_file(path)
