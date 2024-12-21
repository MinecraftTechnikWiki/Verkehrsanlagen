# Der Wert der Variable wird auf den Grund-Wert gesetzt.
scoreboard players set VarLuftS.1Drehen PZLuftS.1Wert 0

# Prüfung für nach rechts.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if entity @s[scores={PZLuftS.1Wert=2}] store result score VarLuftS.1Unbelegt PZLuftS.1Wert run fill ^-13 ^-3 ^-12 ^-15 ^14 ^12 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. run fill ^-13 ^-3 ^-12 ^-15 ^14 ^12 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1350 run scoreboard players set VarLuftS.1Drehen PZLuftS.1Wert 1

# Prüfung für nach links.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if entity @s[scores={PZLuftS.1Wert=3}] store result score VarLuftS.1Unbelegt PZLuftS.1Wert run fill ^13 ^-3 ^-12 ^15 ^14 ^12 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. run fill ^13 ^-3 ^-12 ^15 ^14 ^12 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1350 run scoreboard players set VarLuftS.1Drehen PZLuftS.1Wert 1

# Prüfung für nach für Drehung um 180°.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if entity @s[scores={PZLuftS.1Wert=4}] store result score VarLuftS.1Unbelegt PZLuftS.1Wert run fill ^-12 ^-3 ^-11 ^12 ^14 ^-15 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. run fill ^-12 ^-3 ^-11 ^12 ^14 ^-15 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 2250 run scoreboard players set VarLuftS.1Drehen PZLuftS.1Wert 1

# Wenn der Spieler das Luftschiff in eine andere Richtung drehen möchte in die das Luftschiff nicht gedreht werden kann, wird eine Fehlermeldung ausgegeben.
execute if score VarLuftS.1Drehen PZLuftS.1Wert matches 0 run tellraw @p[distance=..3,tag=EtiLuftS.1Ausgewaehlt,scores={PZLuftS.1Wert=2..4}] ["Luftschiff.1:\n",{"text":"Das Luftschiff kann an dieser Stelle nicht gedreht werden!","color":"red","bold":true}]

# Hat der Spieler in der Chat-Nachricht die Richtung nach links oder rechts gewählt, wird der Markierer entsprechend rotiert.
execute if score VarLuftS.1Drehen PZLuftS.1Wert matches 1 run teleport @s[scores={PZLuftS.1Wert=2}] ~ ~ ~ ~90 0
execute if score VarLuftS.1Drehen PZLuftS.1Wert matches 1 run teleport @s[scores={PZLuftS.1Wert=3}] ~ ~ ~ ~-90 0
execute if score VarLuftS.1Drehen PZLuftS.1Wert matches 1 run teleport @s[scores={PZLuftS.1Wert=4}] ~ ~ ~ ~180 0

# Dem Luftschiff-Markierer wird die Richtungs-Liste gegeben, welche abhängig der Blickrichtung, richtig geordnet wird.
data modify entity @s data."EigLuftS.1Richtung" set value ['{"bold":true,"color":"gold","text":"Westen"}','{"bold":true,"color":"blue","text":"Norden"}','{"bold":true,"color":"gold","text":"Osten"}','{"bold":true,"color":"blue","text":"Süden"}']

data modify entity @s[y_rotation=135..45] data."EigLuftS.1Richtung" append from entity @s data."EigLuftS.1Richtung"[0]
data remove entity @s[y_rotation=135..45] data."EigLuftS.1Richtung"[0]

data modify entity @s[y_rotation=-135..45] data."EigLuftS.1Richtung" append from entity @s data."EigLuftS.1Richtung"[0]
data remove entity @s[y_rotation=-135..45] data."EigLuftS.1Richtung"[0]

data modify entity @s[y_rotation=-45..45] data."EigLuftS.1Richtung" append from entity @s data."EigLuftS.1Richtung"[0]
data remove entity @s[y_rotation=-45..45] data."EigLuftS.1Richtung"[0]

# Die Luftschiff-Funktion wird von der neuen Position aus geladen.
execute if score VarLuftS.1Drehen PZLuftS.1Wert matches 1 at @s run function luftschiff:v1luftschiff
