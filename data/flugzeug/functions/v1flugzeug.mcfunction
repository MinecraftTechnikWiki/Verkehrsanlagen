# Bevor das Flugzeug in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden.
fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace #flugzeug:v1drop-bloecke

# Wenn der Spieler das Flugzeug um 90° oder 180° dreht würden manche Teile davon weiterhin in der Luft bleiben, diese werden überprüft und entfernt
execute rotated ~ 0 run fill ^-1 ^-1 ^-15 ^1 ^4 ^-18 minecraft:air replace

execute rotated ~ 0 if block ^11 ^ ^ minecraft:white_concrete run fill ^3 ^-2 ^-3 ^15 ^4 ^10 minecraft:air replace
execute rotated ~ 0 if block ^-11 ^ ^ minecraft:white_concrete run fill ^-3 ^-2 ^-3 ^-15 ^4 ^10 minecraft:air replace

execute rotated ~ 0 if block ^ ^-1 ^5 minecraft:white_concrete run fill ^-7 ^-2 ^5 ^7 ^4 ^15 minecraft:air replace

data modify entity @s CustomName set from entity @s data."EigFlugz.1Neigung"

# Der Flugzeug-Markierer wie auch der Spieler werden von ihrer Position je nach Neigung entsprechend nach vorne teleportiert.
execute if entity @s[name="Geradeaus"] rotated ~ 0 run teleport @s ^ ^ ^1
execute if entity @s[name="Geradeaus"] rotated ~ 0 run teleport @p[distance=..10,team=TMFlugz.1Pilot] ^ ^ ^1
execute if entity @s[name="Oben"] run teleport @s ^ ^1 ^1
execute if entity @s[name="Unten"] run teleport @s ^ ^-1 ^1
execute unless entity @s[name=!"Unten",name=!"Oben"] run teleport @p[distance=..10,team=TMFlugz.1Pilot] ~ ~ ~

data modify entity @s CustomName set from entity @s data."EigFlugz.1Richtung"

setblock ~ ~-2 ~ minecraft:structure_block{mode:"LOAD",name:"flugzeug:v1flugzeug",posY:0} replace

# Je nach Name des Markierers, welcher von dem Blickwinkel abhängt, wird ein Konstruktionsblock mit entsprechender Rotation platziert
execute if entity @s[name="Osten"] run data merge block ~ ~-2 ~ {rotation:"NONE",posX:-14,posZ:-10}
execute if entity @s[name="Süden"] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_90",posX:10,posZ:-14}
execute if entity @s[name="Westen"] run data merge block ~ ~-2 ~ {rotation:"CLOCKWISE_180",posX:14,posZ:10}
execute if entity @s[name="Norden"] run data merge block ~ ~-2 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-10,posZ:14}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren
setblock ~ ~-1 ~ minecraft:redstone_block replace
