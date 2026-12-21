extends "res://gdscript/ui/pause_menu.gd"
#extension

#here is supposed to be the path to nophenia_api.gd.. just incase!
const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/nophenia_api.gd")
var _init_done: bool = false

func _process(_delta: float) -> void:
	if _init_done: return
	if API.get_stage() == null: return
	var screen := API.ensure_phone_screen("example", "Example")
	if screen == null: return
	var vbox := screen.get_node_or_null("margin_container/scroll_container/v_box_container")
	if vbox != null and vbox.get_child_count() == 0:
		var lbl := Label.new()
		lbl.text = "america nyannn"
		vbox.add_child(lbl)
		var btn := Button.new()
		btn.text = "HAWOOOOOOOOOOO!!!!!!!!!!! HAWOOO! HAWOOO!!"
		btn.pressed.connect(func(): API.play_sfx("awoo", 0.1, 0.4))
		vbox.add_child(btn)
	API.clone_option_button("option_example", "example", "Example") #- wanted function call
	_init_done = true #- turns the boolean var vrom above into true on end of process <3
