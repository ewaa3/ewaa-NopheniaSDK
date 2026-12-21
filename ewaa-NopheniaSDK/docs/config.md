## config.md

## Adding config
easiest way: extend global_config.gd, 
add a var my_setting: int = 0,
and apply_config() saves it to user://config.ini on its own. 
then just read config.get("my_setting") and listen for game.config_updated.
