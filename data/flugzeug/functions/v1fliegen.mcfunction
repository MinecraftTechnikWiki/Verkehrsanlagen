# Die Variable wird auf den Start-Wert gesetzt. Ebenso bekommt der Markierer den Neigungs-Wert in seinen Namen gespeichert, damit er leichter abfragbar ist.
scoreboard players set VarFlugz.1Fliegen PZFlugz.1Wert 0
data modify entity @s CustomName set from entity @s data."EigFlugz.1Neigung"

# Prüfung für geradeaus.
execute store result score VarFlugz.1Unbelegt PZFlugz.1Wert positioned ^-10 ^ ^6 run fill ^ ^ ^ ^20 ^2 ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 1.. positioned ^-10 ^ ^6 run fill ^ ^ ^ ^20 ^2 ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 63 run scoreboard players set VarFlugz.1Fliegen PZFlugz.1Wert 1

# Prüfung für geradeaus und nach unten.
scoreboard players set VarFlugz.1Unbelegt PZFlugz.1Wert 0
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1 if entity @s[name=!"Oben"] store result score VarFlugz.1Unbelegt PZFlugz.1Wert positioned ^-10 ^-1 ^6 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 1.. positioned ^-10 ^-1 ^6 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 21 run scoreboard players set VarFlugz.1Fliegen PZFlugz.1Wert 2

# Prüfung für geradeaus und nach oben.
scoreboard players set VarFlugz.1Unbelegt PZFlugz.1Wert 0
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1..2 if entity @s[name=!"Unten"] store result score VarFlugz.1Unbelegt PZFlugz.1Wert positioned ^-10 ^3 ^6 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1..2 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 1.. positioned ^-10 ^3 ^6 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 1..2 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 21 run scoreboard players add VarFlugz.1Fliegen PZFlugz.1Wert 2

# Prüfung für nach unten.
scoreboard players set VarFlugz.1Unbelegt PZFlugz.1Wert 0
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 2 if entity @s[name="Unten"] store result score VarFlugz.1Unbelegt PZFlugz.1Wert positioned ^-10 ^-2 ^-13 run fill ^ ^ ^ ^20 ^ ^19 minecraft:structure_void replace minecraft:air
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 2 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 1.. positioned ^-10 ^-2 ^-13 run fill ^ ^ ^ ^20 ^ ^19 minecraft:air replace minecraft:structure_void
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 2 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 420 run scoreboard players set VarFlugz.1Fliegen PZFlugz.1Wert 5

# Prüfung für nach oben.
scoreboard players set VarFlugz.1Unbelegt PZFlugz.1Wert 0
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 3 if entity @s[name="Oben"] store result score VarFlugz.1Unbelegt PZFlugz.1Wert positioned ^-10 ^4 ^-13 run fill ^ ^ ^ ^20 ^ ^19 minecraft:structure_void replace minecraft:air
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 3 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 1.. positioned ^-10 ^4 ^-13 run fill ^ ^ ^ ^20 ^ ^19 minecraft:air replace minecraft:structure_void
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 3 if score VarFlugz.1Unbelegt PZFlugz.1Wert matches 420 run scoreboard players set VarFlugz.1Fliegen PZFlugz.1Wert 6

# Wenn sich keine Luft voraus befindet, wird der Tempomat deaktiviert, also auf "falsch" gesetzt.
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 0..3 run data modify entity @s[nbt={data:{EigFlugz.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 0..3 run tellraw @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt] ["Flugzeug.1:\n",{"text":"Luftraum ist blockiert!","color":"red","bold":true}]

# Wenn der Luftraum frei ist, wird der Flugzeug-Markierer nach vorne und nach oben oder unten teleportiert, abhängig davon wo er hin soll.
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 4..6 run teleport @s ^ ^ ^1
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 5 at @s run teleport @s ~ ~-1 ~
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 6 at @s run teleport @s ~ ~1 ~

# Wenn die Fahrbahn frei ist, wird von der aktualisierten Position des Autos die Auto-Funktion aufgerufen.
execute if score VarFlugz.1Fliegen PZFlugz.1Wert matches 4..6 at @s run function flugzeug:v1flugzeug
