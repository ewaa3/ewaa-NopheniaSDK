# getting started

so you wanna mod nophenia? ok

## 0. Requirements

- godot - match the version though! 
- **ModLoader** installed and working with the game. (if you run some mods you can skip this) 
> the version of it as of december 2026 is 7.0.1
- A copy of the game project you can open in the Godot editor. (use godot extractor)

## 1. Install the SDK

Drop the `ewaa-NopheniaSDK` folder into the game's `mods-unpacked/` folder:
Launch the game once and check the console for:

[NopheniaSDK] loaded - preload nophenia_api.gd to use helpers

no line? modloader didn't load u. check its log + autoload order.

## 2. Copy a template

Start from `templates/basic_mod/`:

##3  edit `manifest.json`:
- `name` > your mod name
- `namespace` > your name (lowercase, no spaces)
- `version_number`, `description`, `authors` >- you know it urself

Edit `mod_main.gd` - update the `preload(...)` path to match YOUR mod folder
name, and the SDK path if yours differs:

const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/nophenia_api.gd")

4. run it

launch nophenia! you'll see your mod init and ready  lines
you've a working mod..
5. whats next?
	want a phone screen? → phone_screens.md + templates/phone_screen_mod/

	want a setting? > config.md

	want a keybind? > input.md

	want to know where to hook? > hooks.md

	something exploded? > gotchas.md

	want to see the SDK functions ? > open it itself, theres alot of commentaries.
