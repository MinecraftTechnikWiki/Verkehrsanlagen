# Bevor das Luftschiff in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace #luftschiff:v2droppen
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace

# Ein Konstruktionsblock mit entsprechenden Daten wird platziert.
execute at @s run setblock ~ ~-2 ~ minecraft:structure_block{mode:"LOAD",name:"luftschiff:v2luftschiff",posY:0} replace

# Je nach Blickrichtung wird der Konstruktionsblock mit entsprechender Rotations-Daten befüllt.
execute at @s[y_rotation=45..135] run data merge block ~ ~-2 ~ {rotation:"NONE",posX:-17,posZ:-10}
execute at @s[y_rotation=135..-135] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_90",posX:10,posZ:-17}
execute at @s[y_rotation=-135..-45] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_180",posX:17,posZ:10}
execute at @s[y_rotation=-45..45] run data merge block ~ ~-2 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-10,posZ:17}

# Unter dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren.
execute at @s run setblock ~ ~-1 ~ minecraft:redstone_block replace

# Der Markierer der alten Position wird an die neue Position gebracht.
execute at @s run teleport @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] ~ ~ ~ ~ ~
