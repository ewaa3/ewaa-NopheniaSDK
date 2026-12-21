##gotchas.md

	free() during get_children() iteration → index errors. Use queue_free() or API.safe_children().

	ModLoaderStore must be autoload BEFORE ModLoader.

	game.resource_preloader powers API.load_res(name) — use load("res://...") for your own mod's resources.

    Export builds: DirAccess.open("res://...") lists PCK files; if you list user files use user://.

    let the game pause and capture however it wants. just put the state back when you leave. no fighting ok <3

    if you modify config vars on global_config, call game.apply_config() to persist/apply.

    if you change stage from a button, watch _open_cooldown — double-press will bite.

##stage change detection, cus theres no ingame call - poll it with api instead

var _last := ""
func _process(_d: float) -> void:
    var p := API.stage_changed_since(_last)
    if p != "":
        _last = p
        # stage changed — cleanup / setup here

##ordering

    autoloads: ModLoaderStore → ModLoader → (game autoloads).

    in mod_main._init(): install extensions + API.ensure_input_actions(...).

	in an extension's _ready(): repeat API.ensure_input_actions(...) as a safety
	net, and do setup that needs the scene tree.

	don't touch %menu in _init() — it doesn't exist yet. Wait for a stage
	(API.get_stage() != null) in _process like the phone-screen template does.

## Input actions

const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/nophenia_api.gd")
func _init() -> void:
	API.ensure_input_actions({"my_toggle": KEY_F5})
