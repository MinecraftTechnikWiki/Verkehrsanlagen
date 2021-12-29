# Bevor das Luftschiff in die neue Richtung bewegt wird, werden alle Blöcke durch Luft ersetzt, die beim normalen Ersetzen droppen würden
fill ~15 ~15 ~15 ~-15 ~-15 ~-15 minecraft:air replace #luftschiff:v1drop-bloecke

# Wenn der Spieler das Luftschiff um 90° oder 180° dreht, würden manche Teile davon weiterhin in der Luft bleiben, diese werden überprüft und entfernt
execute rotated ~ 0 run fill ^-10 ^-1 ^-11 ^10 ^14 ^-14 minecraft:air replace
execute rotated ~ 0 if block ^13 ^1 ^ minecraft:spruce_planks run fill ^13 ^1 ^-1 ^14 ^2 ^1 minecraft:air replace
execute rotated ~ 0 if block ^-13 ^1 ^ minecraft:spruce_planks run fill ^-13 ^1 ^-1 ^-14 ^2 ^1 minecraft:air replace

# Wenn sich keine Luft voraus befindet, wird der Tempomat deaktiviert, also auf "falsch" gesetzt.
execute unless block ^ ^-1 ^18 minecraft:air run data modify entity @s[nbt={data:{EigLuftS.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] data."EigLuftS.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

data modify entity @s CustomName set from entity @s data."EigLuftS.1Neigung"

# Der Luftschiff-Markierer wie auch der Spieler werden von ihrer Position um einen Meter nach vorne teleportiert.
execute if entity @s[name="Oben"] run teleport @s ~ ~1 ~
execute if entity @s[name="Geradeaus"] rotated ~ 0 run teleport @s ^ ^ ^1
execute if entity @s[name="Unten"] run teleport @s ~ ~-1 ~
execute rotated ~ 0 run teleport @p[distance=..10,team=TMLuftS.1Pilot] ^ ^ ^1

data modify entity @s CustomName set from entity @s data."EigLuftS.1Richtung"

setblock ~ ~-4 ~ minecraft:structure_block{mode:"LOAD",name:"luftschiff:v1luftschiff",posY:0} replace

# Je nach Blickrichtung des Spielers wird ein Konstruktionsblock mit entsprechender Rotation platziert
execute if entity @s[name="Westen"] run data merge block ~ ~-4 ~ {rotation:"NONE",posX:-15,posZ:-12}
execute if entity @s[name="Norden"] run data merge block ~ ~-4 ~ {rotation:"CLOCKWISE_90",posX:12,posZ:-15}
execute if entity @s[name="Osten"] run data merge block ~ ~-4 ~ {rotation:"CLOCKWISE_180",posX:15,posZ:12}
execute if entity @s[name="Süden"] run data merge block ~ ~-4 ~ {rotation:"COUNTERCLOCKWISE_90",posX:-12,posZ:15}

# Neben dem Konstruktionsblock wird ein Redstone-Block platziert um diesen zu aktivieren
setblock ~ ~-3 ~ minecraft:redstone_block replace
