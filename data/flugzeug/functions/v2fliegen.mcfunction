# Die Variable wird auf den Start-Wert gesetzt. Ebenso bekommt der Markierer den Neigungs-Wert in seinen Namen gespeichert, damit er leichter abfragbar ist.
scoreboard players set VarFlugz.2Fliegen PZFlugz.2Wert 0
data modify entity @s CustomName set from entity @s data."EigFlugz.2Neigung"

# Prüfung für geradeaus.
execute store result score VarFlugz.2Unbelegt PZFlugz.2Wert positioned ^-14 ^-2 ^15 run fill ^ ^ ^ ^28 ^9 ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 1.. positioned ^-14 ^-2 ^15 run fill ^ ^ ^ ^28 ^9 ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 290 run scoreboard players set VarFlugz.2Fliegen PZFlugz.2Wert 1

# Prüfung für geradeaus und nach unten.
scoreboard players set VarFlugz.2Unbelegt PZFlugz.2Wert 0
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1 if entity @s[name=!"Oben"] store result score VarFlugz.2Unbelegt PZFlugz.2Wert positioned ^-14 ^-3 ^15 run fill ^ ^ ^ ^28 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 1.. positioned ^-14 ^-3 ^15 run fill ^ ^ ^ ^28 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 29 run scoreboard players set VarFlugz.2Fliegen PZFlugz.2Wert 2

# Prüfung für geradeaus und nach oben.
scoreboard players set VarFlugz.2Unbelegt PZFlugz.2Wert 0
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1..2 if entity @s[name=!"Unten"] store result score VarFlugz.2Unbelegt PZFlugz.2Wert positioned ^-14 ^8 ^15 run fill ^ ^ ^ ^28 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1..2 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 1.. positioned ^-14 ^8 ^15 run fill ^ ^ ^ ^28 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 1..2 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 29 run scoreboard players add VarFlugz.2Fliegen PZFlugz.2Wert 2

# Prüfung für nach unten.
scoreboard players set VarFlugz.2Unbelegt PZFlugz.2Wert 0
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 2 if entity @s[name="Unten"] store result score VarFlugz.2Unbelegt PZFlugz.2Wert positioned ^-14 ^-4 ^-15 run fill ^ ^ ^ ^28 ^ ^28 minecraft:structure_void replace minecraft:air
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 2 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 1.. positioned ^-14 ^-4 ^-15 run fill ^ ^ ^ ^28 ^ ^28 minecraft:air replace minecraft:structure_void
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 2 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 841 run scoreboard players set VarFlugz.2Fliegen PZFlugz.2Wert 5

# Prüfung für nach oben.
scoreboard players set VarFlugz.2Unbelegt PZFlugz.2Wert 0
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 3 if entity @s[name="Oben"] store result score VarFlugz.2Unbelegt PZFlugz.2Wert positioned ^-14 ^9 ^-15 run fill ^ ^ ^ ^28 ^ ^28 minecraft:structure_void replace minecraft:air
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 3 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 1.. positioned ^-14 ^9 ^-15 run fill ^ ^ ^ ^28 ^ ^28 minecraft:air replace minecraft:structure_void
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 3 if score VarFlugz.2Unbelegt PZFlugz.2Wert matches 841 run scoreboard players set VarFlugz.2Fliegen PZFlugz.2Wert 6

# Wenn sich keine Luft voraus befindet, wird eine Meldung ausgegeben und der Markierer wird an die alte Position zurück versetzt.
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 0..3 run tellraw @p[distance=..32,tag=EtiFlugz.2Ausgewaehlt] ["Flugzeug.2:\n",{"text":"Luftraum ist blockiert!","color":"red","bold":true}]
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 0..3 run teleport @s @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2AltePosition,sort=nearest,limit=1]

# Wenn der Luftraum frei ist, wird der Flugzeug-Markierer nach vorne und nach oben oder unten teleportiert, abhängig davon wo er hin soll.
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 4..6 run teleport @s ^ ^ ^1
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 5 at @s run teleport @s ~ ~-1 ~
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 6 at @s run teleport @s ~ ~1 ~

# Der Rüstungsständer der die lore trägt, wird an die neue Position gebracht.
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 4..6 at @s run teleport @e[type=minecraft:armor_stand,tag=EtiFlugz.2Halter,sort=nearest,limit=1] ^ ^ ^8

# Wenn der Luftraum frei ist, wird von der aktualisierten Position des Flugzeugs die Flugzeug-Funktion aufgerufen.
execute if score VarFlugz.2Fliegen PZFlugz.2Wert matches 4..6 at @s run function flugzeug:v2flugzeug
