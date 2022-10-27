# Bevor das Luftschiff in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace #luftschiff:v2droppen
execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace

# Wenn der Spieler das Luftschiff um 90° oder 180° dreht, würden manche Teile davon weiterhin in der Luft bleiben, diese werden überprüft und entfernt
#fill ^-4 ^1 ^-15 ^4 ^15 ^-18 minecraft:air replace
#execute unless block ^11 ^3 ^-1 minecraft:air run fill ^11 ^1 ^4 ^17 ^15 ^-6 minecraft:air replace
#execute unless block ^-11 ^3 ^-1 minecraft:air run fill ^-11 ^1 ^4 ^-17 ^15 ^-6 minecraft:air replace

#title @p[distance=..3,tag=EtiLuftS.2Ausgewaehlt] actionbar ["",{"text":"richtung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Richtung\"","interpret":true}," ",{"text":"neigung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Neigung\"","interpret":true}]

#data modify entity @s CustomName set from entity @s data."EigLuftS.2Neigung"

# Wenn der spieler nach oben oder unten geschaut hat, während er das Luftschiff in eine Richtung bewegt hatte, so wird dieser, wie auch der Luftschiff-Rüstungsständer in die Richtung mit teleportiert
#execute if entity @s[name="Oben"] as @p[distance=..2,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] at @s run teleport @s ~ ~1 ~
#execute if entity @s[name="Oben"] run teleport @s ~ ~1 ~
#execute if entity @s[name="Unten"] run teleport @s ~ ~-1 ~
#execute unless entity @s[name=!"Oben",name=!"Unten"] at @s run teleport @p[distance=..3,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] ~ ~ ~

#data modify entity @s CustomName set from entity @s data."EigLuftS.2Richtung"

execute at @s run setblock ~ ~-2 ~ minecraft:structure_block{mode:"LOAD",name:"luftschiff:v2luftschiff",posY:0} replace

# Je nach Blickrichtung des Spielers wird ein Konstruktionsblock mit entsprechender Rotation platziert
#execute at @s[name="Westen"] run data merge block ~ ~-2 ~ {rotation:"NONE",posX:-17,posZ:-10}
#execute at @s[name="Norden"] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_90",posX:10,posZ:-17}
#execute at @s[name="Osten"] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_180",posX:17,posZ:10}
#execute at @s[name="Süden"] run data merge block ~ ~-2 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-10,posZ:17}

execute at @s[y_rotation=45..135] run data merge block ~ ~-2 ~ {rotation:"NONE",posX:-17,posZ:-10}
execute at @s[y_rotation=135..-135] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_90",posX:10,posZ:-17}
execute at @s[y_rotation=-135..-45] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_180",posX:17,posZ:10}
execute at @s[y_rotation=-45..45] run data merge block ~ ~-2 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-10,posZ:17}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren
execute at @s run setblock ~ ~-1 ~ minecraft:redstone_block replace

#teleport @p[distance=..5,tag=EtiLuftS.2Ausgewaehlt] ^ ^ ^1
execute at @s run teleport @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] ~ ~ ~ ~ ~
