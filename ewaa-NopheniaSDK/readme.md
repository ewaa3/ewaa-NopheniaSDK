# NopheniaSDK

helperAPI + templates for modding **nophenia**.

## install
1. Make sure ModLoader is installed.
2. Drop the `ewaa-NopheniaSDK` folder into the game's `mods-unpacked/`.

## use in ur mod
```
const API = preload("res://mods-unpacked/ewaa-NopheniaSDK/nophenia_api.gd")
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
