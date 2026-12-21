extends Node
#put your path to nophenia api!! the api functions wont work without this const preload
const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/nophenia_api.gd")

func _init() -> void:
	print("[basicmod] init - game=", API.get_game() != null)
	# input actions if you need custom keys:
	API.ensure_input_actions({"my_toggle": KEY_F5}) 

func _ready() -> void:
	print("[basicmod] ready - player=", API.get_player(), " stage=", API.get_stage_path())
