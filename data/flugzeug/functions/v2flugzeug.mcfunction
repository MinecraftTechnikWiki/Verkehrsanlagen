# Bevor das Flugzeug in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace #flugzeug:v2drop-bloecke

# Wenn der Spieler das Flugzeug um 90° oder 180° dreht, würden manche Teile davon weiterhin in der Luft bleiben, diese werden überprüft und entfernt.
execute rotated ~ 0 run fill ^-6 ^3 ^-22 ^6 ^9 ^-26 minecraft:air replace

execute rotated ~ 0 if block ^16 ^ ^ minecraft:red_concrete run fill ^6 ^-2 ^14 ^22 ^8 ^-6 minecraft:air replace
execute rotated ~ 0 if block ^-16 ^ ^ minecraft:red_concrete run fill ^-6 ^-2 ^14 ^-22 ^8 ^-6 minecraft:air replace

execute rotated ~ 0 if block ^ ^-1 ^7 minecraft:red_concrete run fill ^-15 ^-4 ^7 ^15 ^9 ^21 minecraft:air replace

title @p[distance=..32,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] actionbar ["",{"text":"richtung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.2Richtung\"","interpret":true}," ",{"text":"neigung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.2Neigung\"","interpret":true}]

# Der Copilot wird an die Position des Spielers teleportiert, wenn dieser in der Nähe ist und nicht in der Aussenansicht sich befindet.
#execute at @p[distance=..10,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] run teleport @e[distance=..10,type=minecraft:villager,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] ~ ~ ~ ~ ~

data modify entity @s CustomName set from entity @s data."EigFlugz.2Neigung"

# Der Flugzeug-Rüstungsständer wie auch der Spieler werden von ihrer Position, entsprechend der Neigung, um einen Meter nach vorne teleportiert
execute if entity @s[name="Oben"] run teleport @s ^ ^1 ^1
execute if entity @s[name="Geradeaus"] rotated ~ 0 run teleport @s ^ ^ ^1
execute if entity @s[name="Geradeaus"] rotated ~ 0 run teleport @p[distance=..10,team=TMFlugz.2Pilot] ^ ^ ^1
execute if entity @s[name="Unten"] run teleport @s ^ ^-1 ^1
execute unless entity @s[name=!"Oben",name=!"Unten"] run teleport @p[distance=..10,team=TMFlugz.2Pilot] ~ ~ ~
#execute if entity @s[name="Unten"] run teleport @p[distance=..10,team=TMFlugz.2Pilot] ~ ~ ~

data modify entity @s CustomName set from entity @s data."EigFlugz.2Richtung"

setblock ~ ~-4 ~ minecraft:structure_block{mode:"LOAD",name:"flugzeug:v2flugzeug",posY:0} replace

# Je nach Blickrichtung des Spielers wird ein Konstruktionsblock mit entsprechender Rotation platziert.
execute if entity @s[name="Osten"] run data merge block ~ ~-4 ~ {rotation:"NONE",posX:-21,posZ:-15}
execute if entity @s[name="Süden"] run data merge block ~ ~-4 ~ {rotation:"CLOCKWISE_90",posX:15,posZ:-21}
execute if entity @s[name="Westen"] run data merge block ~ ~-4 ~ {rotation:"CLOCKWISE_180",posX:21,posZ:15}
execute if entity @s[name="Norden"] run data merge block ~ ~-4 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-15,posZ:21}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren.
setblock ~ ~-3 ~ minecraft:redstone_block replace
