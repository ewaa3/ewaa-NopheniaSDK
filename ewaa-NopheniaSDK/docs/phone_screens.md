##phone_screens.md
## Adding a phone screen (sorry there was no jokes)
see `templates/phone_screen_mod/` for a  example of adding a phone option
 key points:
- first of all extend `res://gdscript/ui/pause_menu.gd` and install via `ModLoaderMod.install_script_extension(...)` in your `mod_main._init()`.

- in `_process`, wait until `API.get_stage() != null` (pause_menu exists only after a stage loads).

- `API.ensure_phone_screen("myscreen", "My Screen")` creates the standard
 `margin_container/scroll_container/v_box_container` 
and meta `title`/`left_text`/`right_text`.

- add content to `v_box_container`.

API.clone_option_button("option_myscreen", "myscreen", "My Screen", "res://...icon.png") — it clones a real styled option button so phone_button.gd styling applies.

- `change_screen(index)` is handled by the base; your button wiring is done inside `clone_option_button`.
