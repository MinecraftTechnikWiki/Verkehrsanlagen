# Es wird ein Eichenholzbrett 24 Meter über der aktuellen Position gesetzt, auf dem nachher der Spieler hinkommt, falls das Laden des Luftschiffes länger dauert.
setblock ~ ~24 ~ minecraft:oak_planks replace

# Das Schwert, dass der Spieler geworfen hat, bekommt die Eigenschaft, dass es sofort wieder aufgehoben werden kann und es wird 25 Meter höher teleportiert, wie auch der Spieler selbst.
data merge entity @e[distance=..5,type=minecraft:item,nbt={Item:{tag:{EigLuftS.3Alle:true} } },sort=nearest,limit=1] {PickupDelay:0s}
teleport @e[distance=..5,type=minecraft:item,nbt={Item:{tag:{EigLuftS.3Alle:true} } },sort=nearest,limit=1] ~ ~25 ~
teleport @s ~ ~25 ~

# Es wird der Rüstungsständer für das Luftschiff erstellt und er erhält den Wert 0, das später für das Fahren benutzt wird.
summon minecraft:marker ~ ~25 ~ {Tags:["EtiLuftS.3Alle","EtiLuftS.3Luftschiff"]}
execute positioned ~ ~25 ~ run scoreboard players set @e[distance=..1,type=minecraft:marker,tag=EtiLuftS.3Luftschiff,sort=nearest,limit=1] PZLuftS.3Steuer 0

#summon minecraft:armor_stand ~ ~25 ~ {Small:true,Marker:true,Invisible:true,NoGravity:true,Tags:["EtiLuftS.3Alle","EtiLuftS.3Halter"],Passengers:[{id:"minecraft:chest_minecart",CustomNameVisible:true,CustomName:'{"text":"Steuern","bold":true}',Items:[{Slot:13b,id:"minecraft:lead",Count:1b},{Slot:22b,id:"minecraft:white_wool",Count:1b}],Tags:["EtiLuftS.3Alle","EtiLuftS.3Menu"]}]}

# Der Name des Andockplatz-Rüstungsständers wird grau gefärbt und er bekommt ein Etikett, um zu markieren, dass der Pilot an diesem gestartet ist.
data merge entity @e[distance=..1,tag=EtiLuftS.3Andockplatz,tag=!EtiLuftS.3PilotVorhanden,sort=nearest,limit=1] {CustomName:'{"text":"Andockplatz","color":"gray","bold":true}'}
tag @e[distance=..1,type=minecraft:armor_stand,tag=EtiLuftS.3Andockplatz,tag=!EtiLuftS.3PilotVorhanden] add EtiLuftS.3PilotVorhanden
