extends RefCounted
## NopheniaSDK API — the helper modders use :3
##
## HOW TO USE:
##   const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/addons/nophenia_sdk/nophenia_api.gd")
##   ...then later...
## do your wanted call through API.(wantedcall) like 
##   API.get_player()
## or 
##   API.get_stage()
## you get the point i hope!!!! 
## or just explore the list below, every func has a comment
#-----
## quick rules so NOTHING EXPLODES : 
##   - ALWAYS null-check. get_player()/get_stage() give null before a stage is in.
##   - everything is static. never instantiate this script.
##   - autoloads get looked up by name, so calling from _init() is fine.

#----  AUTOLOADS --------------------------------------

## pulls an autoload node out of the root by name. null during very early boot.
static func _autoload(n: String) -> Node:
	var ml := Engine.get_main_loop()
	if ml == null: return null
	if not (ml is SceneTree): return null
	return ml.root.get_node_or_null(n)

## game autoload (global_game.gd).
static func get_game() -> Node: return _autoload("game")

## config autoload (global_config.gd).
static func get_config() -> Node: return _autoload("config")

## audio autoload
static func get_audio() -> Node: return _autoload("audio")

# ---- player/stage stuff -------------------------------------

## Returns the current player node (`game.nia`), or null if no stage is loaded.
## The player node is `player.gd` (a CharacterBody3D).
static func get_player() -> Node:
	var g := get_game()
	if g == null: return null
	if not ("nia" in g): return null
	if not is_instance_valid(g.nia): return null
	return g.nia

## Returns the current stage node (`game.active_stage`), or null if not loaded.
## Stages extend `stage.gd` (Node3D or Node).
static func get_stage() -> Node:
	var g := get_game()
	if g == null: return null
	if not ("active_stage" in g): return null
	if not is_instance_valid(g.active_stage): return null
	return g.active_stage

## Current stage scene path, e.g. "res://stage/stage_beach.tscn". "" if none.
## Keep it somewhere and compare it to detect stage changes.
static func get_stage_path() -> String:
	var s := get_stage()
	if s == null: return ""
	return s.scene_file_path

## Change stage through the game's normal fade.
## name_or_path = short name ("stage_beach") or "res://..." path.
## No-op if a transition is already running.
static func change_stage(name_or_path: String) -> void:
	var g := get_game()
	if g == null or not g.has_method("change_stage"): return
	g.change_stage(name_or_path)

## Picks a random unvisited stage (same as the game's normal progression).
static func change_stage_random() -> void:
	var g := get_game()
	if g == null: return
	if g.has_method("change_stage_rand"): g.change_stage_rand()

## Returns the current stage's display name key (e.g. "stage_name_beach"), or "".
## Use `tr(API.stage_name())` to get the localized name.
static func stage_name() -> String:
	var s := get_stage()
	if s == null: return ""
	if "stage_name" in s: return String(s.stage_name)
	return ""

#---- game helpers ------------------------------------

## Finds a node by group name (same as game.find). Returns the first node, or null.
static func find(id: String) -> Node:
	var g := get_game()
	if g == null or not g.has_method("find"): return null
	return g.find(id)

## Returns all nodes in a group (same as game.findall). Returns an Array (maybe empty).
static func findall(id: String) -> Array:
	var g := get_game()
	if g == null or not g.has_method("findall"): return []
	return g.findall(id)

## Finds all descendants of `type` (a class name string like "Light3D") in the current scene.
static func findall_type(type: String) -> Array:
	var g := get_game()
	if g == null or not g.has_method("findall_type"): return []
	return g.findall_type(type)

## Loads a game resource by short name via the game's resource_preloader (e.g. "awoo", "mat_player").
## Returns null if not found.
static func load_res(name: String):
	var g := get_game()
	if g == null or not g.has_method("loadres"): return null
	return g.loadres(name)

## Play a sound through the game's audio helper.
## name = resource short name ("awoo", "step_regular"...).
## pitch_range: 1.0 = fixed (default). 0.1 = ±10% random, 0.2 = ±20%. vol = linear gain.
## bus = audio bus ("snd"); "" = game default.
static func play_sfx(name: String, pitch_range: float = 1.0, vol: float = 0.5, bus: String = "") -> void:
	var a := get_audio()
	if a == null or not a.has_method("play_snd"): return
	var stream = load_res(name)
	if stream == null: return
	var pitch := 1.0
	if pitch_range != 1.0:
		pitch = randf_range(1.0 - pitch_range, 1.0 + pitch_range)
	if bus == "":
		a.play_snd(stream, pitch, vol)
	else:
		a.play_snd(stream, pitch, vol, bus)

## True if the player is currently in freecam/photo mode.
static func is_freecam() -> bool:
	var p := get_player()
	if p == null: return false
	if "is_freecam" in p: return bool(p.is_freecam)
	return false

## True if the player is paused (e.g. while the phone menu is open).
static func is_paused() -> bool:
	var p := get_player()
	if p == null: return false
	if "is_paused" in p: return bool(p.is_paused)
	return false

#----- environments -------------------------------

## Returns the current stage's Environment (from its WorldEnvironment), or null.
static func get_env() -> Environment:
	var s := get_stage()
	if s == null: return null
	for c in s.get_children():
		if c is WorldEnvironment and c.environment != null:
			return c.environment
	return null

## Returns all Light3D descendants of the stage (or of `root` if given).
static func get_lights(root: Node = null) -> Array:
	if root == null: root = get_stage()
	if root == null: return []
	return root.find_children("*", "Light3D", true, false)

## Captures the current environment's common properties as a Dictionary.
## Pair with restore_env(). Returns {} if there's no env.
static func snapshot_env() -> Dictionary:
	var env := get_env()
	if env == null: return {}
	return {
		"fog_enabled": env.fog_enabled,
		"fog_light_color": env.fog_light_color,
		"ambient_light_source": env.ambient_light_source,
		"ambient_light_color": env.ambient_light_color,
		"ambient_light_energy": env.ambient_light_energy,
		"background_energy_multiplier": env.background_energy_multiplier,
		"adjustment_saturation": env.adjustment_saturation,
		"adjustment_contrast": env.adjustment_contrast,
	}

## Apply a snapshot_env() dict to the current env.
##ok real talk : if the stage changed since you've snapshotted, this'll paint old vibes on the new stage. only  restore on the same stage, or skip <3
static func restore_env(snap: Dictionary) -> void:
	if snap.is_empty(): return
	var env := get_env()
	if env == null: return
	for k in snap:
		if k in env:
			env.set(k, snap[k])

## Captures each light's shadow_enabled + light_energy into a Dictionary.
## Pair with restore_lights(). Keys are node references (check is_instance_valid).
static func snapshot_lights(root: Node = null) -> Dictionary:
	var out := {}
	for n in get_lights(root):
		out[n] = {"shadow": n.shadow_enabled, "energy": n.light_energy}
	return out

## Restores lights captured with snapshot_lights(). Skips freed nodes safely.
static func restore_lights(snap: Dictionary) -> void:
	for n in snap:
		if not is_instance_valid(n): continue
		n.shadow_enabled = snap[n]["shadow"]
		n.light_energy = snap[n]["energy"]

#---- safe node utils --------------------------------

## A copy of node.get_children(). Iterate this, not the live list, if you're
## going to free() anything during the loop.
static func safe_children(node: Node) -> Array:
	if node == null: return []
	return node.get_children().duplicate()

## queue_free()s all children whose name starts with `prefix` (safe iteration).
static func free_children_matching(node: Node, prefix: String) -> void:
	if node == null: return
	for c in safe_children(node):
		if c.name.begins_with(prefix):
			c.queue_free()

## True if the object has a property with that name (works on Nodes/Resources).
static func node_has_prop(node: Object, prop: String) -> bool:
	if node == null: return false
	return prop in node

#---------- input --------------------------------------------------------

## Ensures InputMap actions exist (adds them with defaults if missing).
## `actions`: Dictionary of `{ "action_name": KEY_X }` or `{ "action_name": InputEvent }`.
## Mouse wheel: use MOUSE_BUTTON_WHEEL_UP / MOUSE_BUTTON_WHEEL_DOWN.
## Safe to call multiple times. Call from mod_main._init() AND your extension's _ready().
static func ensure_input_actions(actions: Dictionary) -> void:
	for a in actions:
		if InputMap.has_action(a): continue
		InputMap.add_action(a)
		var v = actions[a]
		if v is InputEvent:
			InputMap.action_add_event(a, v)
		elif v is int:
			if v in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
				var ev := InputEventMouseButton.new()
				ev.button_index = v
				InputMap.action_add_event(a, ev)
			else:
				var ev := InputEventKey.new()
				ev.physical_keycode = v
				InputMap.action_add_event(a, ev)

# ---- cfg (config) helpers --------------------------------------------------

## Loads one value from a ConfigFile. Returns `default` on missing file/key.
## `section` and `key` are strings. Path is usually "user://yourmod.cfg".
static func cfg_load(path: String, section: String, key: String, default = null):
	var cfg := ConfigFile.new()
	if cfg.load(path) != OK: return default
	return cfg.get_value(section, key, default)

## Saves one value into a ConfigFile (loads existing file first so other keys survive).
static func cfg_save(path: String, section: String, key: String, value) -> void:
	var cfg := ConfigFile.new()
	cfg.load(path)
	cfg.set_value(section, key, value)
	cfg.save(path)

# ----- phone screen helpers---------------------------------
## if you wanna like, do phone

## Get or create a phone screen under %menu with the standard
## margin_container/scroll_container/v_box_container layout.
## Set meta title/left_text/right_text. slap your stuff into v_box_container and go ham mweh
## then use screen.get_node("margin_container/scroll_container/v_box_container")
static func ensure_phone_screen(screen_name: String, title: String, left_text: String = "menu_nav_back", right_text: String = "menu_nav_close") -> Control:
	var menu_node := _find_menu_node()
	if menu_node == null: return null
	var screen = menu_node.get_node_or_null(screen_name)
	if screen != null: return screen

	screen = Control.new()
	screen.name = screen_name
	screen.set_anchors_preset(Control.PRESET_FULL_RECT)
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	screen.visible = false

	var margin := MarginContainer.new()
	margin.name = "margin_container"
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_top", 30)
	margin.add_theme_constant_override("margin_left", 4)
	margin.add_theme_constant_override("margin_right", 4)
	screen.add_child(margin)

	var scroll := ScrollContainer.new()
	scroll.name = "scroll_container"
	scroll.set_anchors_preset(Control.PRESET_FULL_RECT)
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	margin.add_child(scroll)

	var vbox := VBoxContainer.new()
	vbox.name = "v_box_container"
	vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(vbox)

	screen.set_meta("title", title)
	screen.set_meta("left_text", left_text)
	screen.set_meta("right_text", right_text)
	menu_node.add_child(screen)
	return screen

## Duplicate the first existing option button (phone_button.gd styling) into a
## new one that opens target_screen. for when you want a fancy new button that opens a screen! 
## icon_path = optional image for %preview_tex.
## must match a screen created via ensure_phone_screen / an existing screen name
static func clone_option_button(btn_name: String, target_screen_name: String, text: String, icon_path: String = "") -> Button:
	var menu_node := _find_menu_node()
	if menu_node == null: return null
	var options_vbox = menu_node.get_node_or_null("options/margin_container/scroll_container/v_box_container")
	if options_vbox == null or options_vbox.get_node_or_null(btn_name) != null: return null
	if options_vbox.get_child_count() == 0: return null
	var btn: Button = options_vbox.get_child(0).duplicate()
	btn.name = btn_name
	btn.text = text
	btn.tooltip_text = text
	if btn.has_node("%display_title"):
		btn.get_node("%display_title").text = text
	for c in btn.pressed.get_connections():
		btn.pressed.disconnect(c.callable)
	var screen = menu_node.get_node_or_null(target_screen_name)
	if screen:
		btn.pressed.connect(func(): _call_change_screen(screen.get_index()))
	if icon_path != "" and ResourceLoader.exists(icon_path):
		var prev = btn.get_node_or_null("%preview_tex")
		if prev:
			prev.texture = load(icon_path)
			prev.visible = true
	options_vbox.add_child(btn)
	return btn

static func _call_change_screen(idx: int) -> void:
	var ml := Engine.get_main_loop()
	if ml == null or not (ml is SceneTree): return
	var tree := ml as SceneTree
	if tree.current_scene == null: return
	for pm in tree.current_scene.find_children("*", "CanvasLayer", true, false):
		if pm.has_method("change_screen"):
			pm.change_screen(idx)
			return

## Internal: locates the %menu node under the pause_menu CanvasLayer.
static func _find_menu_node() -> Node:
	var ml := Engine.get_main_loop()
	if ml == null or not (ml is SceneTree): return null
	var tree := ml as SceneTree
	if tree.current_scene == null: return null
	for pm in tree.current_scene.find_children("*", "CanvasLayer", true, false):
		if pm.has_method("_toggle_menu") or pm.has_method("change_screen"):
			return pm.get_node_or_null("%menu")
	return null

# ----- stage changer poll helper -----------------

## Returns the stage path when it changes vs last_path, else "".
## Usage:
##   var _last := ""
##   func _process(d):
##       var p := API.stage_changed_since(_last)
##       if p != "":
##           _last = p
##           # stage changed: redo setup/cleanup here
static func stage_changed_since(last_path: String) -> String:
	var p := get_stage_path()
	if p != last_path: return p
	return ""
