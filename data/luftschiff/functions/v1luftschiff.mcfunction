# Bevor das Luftschiff in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.1AltePosition,sort=nearest,limit=1] run fill ^-12 ^-3 ^-10 ^12 ^14 ^15 minecraft:air replace #luftschiff:v1droppen
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.1AltePosition,sort=nearest,limit=1] run fill ^-12 ^-3 ^-10 ^12 ^14 ^15 minecraft:air replace

# Der Konstruktionsblock wird mit den allgemeinen Daten platziert.
setblock ~ ~-3 ~ minecraft:structure_block{mode:"LOAD",name:"luftschiff:v1luftschiff",posY:0} replace

# Je nach Blickrichtung des Markierers, wird der Konstruktionsblock mit entsprechenden Rotations-Daten befüllt.
execute if entity @s[y_rotation=45..135] run data merge block ~ ~-3 ~ {rotation:"NONE",posX:-15,posZ:-12}
execute if entity @s[y_rotation=135..-135] run data merge block ~ ~-3 ~ {rotation:"CLOCKWISE_90",posX:12,posZ:-15}
execute if entity @s[y_rotation=-135..-45] run data merge block ~ ~-3 ~ {rotation:"CLOCKWISE_180",posX:15,posZ:12}
execute if entity @s[y_rotation=-45..45] run data merge block ~ ~-3 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-12,posZ:15}

# Über dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren
setblock ~ ~-2 ~ minecraft:redstone_block replace

# Der Spieler wird an die neue Position teleportiert und der Markierer der alten Position wird an die neue Position gebracht.
teleport @p[distance=..10,tag=EtiLuftS.1Ausgewaehlt] ^ ^ ^1
teleport @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.1AltePosition,sort=nearest,limit=1] ~ ~ ~ ~ ~
