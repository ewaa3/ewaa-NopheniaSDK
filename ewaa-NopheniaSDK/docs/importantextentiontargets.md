
#importantextentiontargets.md
yah :>
pause menu/ phone
res://gdscript/ui/pause_menu.gd >
adding phone screens/interactions and some hud tweaks

options
res://gdscript/ui/phone_button.gd >
changing how every button is stylized and behaves

free cam / photo mode
res://gdscript/freecam.gd >
ingame camera stuff

player
res://gdscript/player.gd >
movement and stuff related to player

global game
res://gdscript/global_game.gd >
game-wide hooks, transitions, stage flow.

global config
res://gdscript/global_config.gd >
adding persistent settings

stage base
res://gdscript/stage.gd >
stage behavior - inherited by all stages

interactable
res://gdscript/interactable.gd >
well custom interactables

door handler
res://gdscript/door_handler.gd >
doors and transitions

## useful nodes!!
pause menu
(inside res://gdscript/ui/pause_menu.gd, the phone CanvasLayer)
%menu > Container holding all phone screens (children = screens).
%screen > The phone screen surface (projection target).
%screen_view > SubViewport shown on the phone.
%menu/music > Screen added by PhoneRework (if installed).
%menu/stats > Screen added by PhoneRework (if installed).
%menu/fun > Screen added by PhoneRework (if installed).
%menu/options/margin_container/scroll_container/v_box_container > Option buttons list.
%phone_anim > Phone open/close animation.
%menu_cam > 3D phone view.
%menu_view > 3D phone view.
Inside the Player
(inside res://gdscript/player.gd)
%view > Camera used by the player.
%cam_box > Camera rotation.
%cam_arm > Spring arm for the camera.
%freecam > Freecam Camera3D node.
%photo_mode_layer > Photo mode HUD.
%ray_interact > Interaction raycast.
chara > The visible Nia model (hide for FP, scale, etc.).
acc_hair_ribbon > Accessory.
acc_hair_loop > Accessory.
acc_angel_wings > Accessory.
