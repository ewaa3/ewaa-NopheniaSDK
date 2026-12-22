# NopheniaSDK

helperAPI + templates for modding **nophenia**.

## install
1. Make sure ModLoader is installed.
2. Drop the `ewaa-NopheniaSDK` folder into the game's `mods-unpacked/`.
Alternatively, just drop nophenia_api.gd into your mod without installing the rest of SDK.

but make sure to get the path to it RIGHT!!

## use in ur mod
```
const API = preload("res://mods-unpacked/name-yourmod/nophenia_api.gd") < this thing always has to lead to api.gd!!
```
afterwards call stuff through API.func()

every function is documented in nophenia_api.gd (docs are ## comments right above each function).

**!!!!!!!!!!!!!!!!! IMPORTANT PLEASE!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!**

NopheniaSDK is a HELPER LIBRARY ya? you gotta install it with your mod
> it doesn't need load-order priority

mods ship with dependencies: [],
**why?**
cause it doesnt work for some reason if you put into ur mods dependencies: [ewaa-NopheniaSDK];
so be careful!!!
