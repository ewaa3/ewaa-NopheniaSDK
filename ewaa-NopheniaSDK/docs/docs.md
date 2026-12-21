## docs.md 

#############important stuff!
get_player() / get_stage() are null on title screen / before stage loads.

Extend pause_menu.gd / freecam.gd / player.gd / global_game.gd with extends "res://gdscript/..."

use queue_free() not free() while iterating children (API.safe_children).

Autoload order matters: #ModLoaderStore > ModLoader > rest.

%menu exists only after pause_menu ready,
 call API.ensure_phone_screen after a stage is loaded (in _process guard like the template).

for new keys use API.ensure_input_actions({...}) in mod_main._init() AND extension _ready().

config vars live on global_config. apply_config() saves em automatically - or just use API.cfg_load/cfg_save if you wanna do ur own file

use Input.is_action_just_pressed("my_toggle") in _unhandled_input. Mouse wheel: MOUSE_BUTTON_WHEEL_UP/DOWN.

```Environment / lights

Use API.snapshot_env() + API.snapshot_lights() !BEFORE! moding.
Restore with API.restore_env(snap) / API.restore_lights(snap) — only on the SAME stage (compare API.get_stage_path()). Across stage changes, drop the snapshot instead of restoring.```

```stage change detection```
var _last := ""
func _process(_d: float) -> void:
	var p := API.stage_changed_since(_last)
	if p != "":
		_last = p
		# cleanup/setup here
