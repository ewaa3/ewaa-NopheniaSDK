extends Node
const MOD_PATH := "res://mods-unpacked/templates/ewaa-PhoneScreenTemplate/"
func _init() -> void:
	ModLoaderMod.install_script_extension(MOD_PATH + "extensions/gdscript/ui/pause_menu.gd")
