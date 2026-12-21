## `docs/hooks.md`

# hooks - what to extend, where? 

get modloader, it allows extensions (down below)
extends "res://gdscript/.../original.gd

 Install it in your mod_main._init():

`ModLoaderMod.install_script_extension(
	"res://mods-unpacked/yourname-YourMod/extensions/gdscript/ui/pause_menu.gd"
)`

the extension file must start from
extends "res://gdscript/.../original.gd".
and so you know
> super() calls the original.
