# Bevor das Flugzeug in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
execute at @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.1AltePosition,sort=nearest,limit=1] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace #flugzeug:v1droppen
execute at @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.1AltePosition,sort=nearest,limit=1] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace

# Der Konstruktionsblock wird mit den allgemeinen Daten platziert.
setblock ~ ~-1 ~ minecraft:structure_block{mode:"LOAD",name:"flugzeug:v1flugzeug",posY:0} replace

# Je nach Blickrichtung des Markierers, wird der Konstruktionsblock mit entsprechende Rotations-Daten befüllt.
execute if entity @s[y_rotation=-135..-45] run data merge block ~ ~-1 ~ {rotation:"NONE",posX:-14,posZ:-10}
execute if entity @s[y_rotation=-45..45] run data merge block ~ ~-1 ~ {rotation:"CLOCKWISE_90",posX:10,posZ:-14}
execute if entity @s[y_rotation=45..135] run data merge block ~ ~-1 ~ {rotation:"CLOCKWISE_180",posX:14,posZ:10}
execute if entity @s[y_rotation=135..-135] run data merge block ~ ~-1 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-10,posZ:14}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren.
setblock ~ ~ ~ minecraft:redstone_block replace

# Der Spieler wird an die neue Position teleportiert und der Markierer der alten Position wird an die neue Position gebracht.
teleport @p[distance=..10,team=TMFlugz.1Pilot] ^ ^ ^1
teleport @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.1AltePosition,sort=nearest,limit=1] ~ ~ ~ ~ ~
