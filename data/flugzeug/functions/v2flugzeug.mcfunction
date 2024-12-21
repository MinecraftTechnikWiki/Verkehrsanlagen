# Bevor das Flugzeug in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
execute at @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2AltePosition,sort=nearest,limit=1] run fill ^-14 ^-3 ^-14 ^14 ^8 ^14 minecraft:air replace #flugzeug:v2droppen
execute at @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2AltePosition,sort=nearest,limit=1] run fill ^-14 ^-3 ^-14 ^14 ^8 ^14 minecraft:air replace

# Der Konstruktionsblock wird mit den allgemeinen Daten platziert.
setblock ~ ~-1 ~ minecraft:structure_block{mode:"LOAD",name:"flugzeug:v2flugzeug",posY:-2} replace

# Je nach Blickrichtung des Markierers, wird der Konstruktionsblock mit entsprechende Rotations-Daten befüllt.
execute if entity @s[y_rotation=-135..-45] run data merge block ~ ~-1 ~ {rotation:"NONE",posX:-14,posZ:-14}
execute if entity @s[y_rotation=-45..45] run data merge block ~ ~-1 ~ {rotation:"CLOCKWISE_90",posX:14,posZ:-14}
execute if entity @s[y_rotation=45..135] run data merge block ~ ~-1 ~ {rotation:"CLOCKWISE_180",posX:14,posZ:14}
execute if entity @s[y_rotation=135..-135] run data merge block ~ ~-1 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-14,posZ:14}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren.
setblock ~ ~ ~ minecraft:redstone_block replace

# Der Markierer der alten Position wird an die neue Position gebracht und der dritte-Person-Ansicht-Markierer ebenso, allerdings wird seine Ausrichutng belassen.
teleport @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2AltePosition,sort=nearest,limit=1] ~ ~ ~ ~ ~
execute as @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2Sicht,sort=nearest,limit=1] rotated as @s run teleport @s ~ ~ ~ ~ ~

# Der Spieler bekommt eine Title-Nachricht, die ihm anzeigt in welche Richtung und mit welcher Neigung er fliegt.
title @p[distance=..32,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] actionbar ["",{"text":"richtung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.2Richtung\"","interpret":true}," ",{"text":"neigung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.2Neigung\"","interpret":true}]
