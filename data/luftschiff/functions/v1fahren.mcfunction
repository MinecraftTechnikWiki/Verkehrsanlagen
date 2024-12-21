# Die Variable wird auf den Start-Wert gesetzt. Ebenso bekommt der Markierer den Neigungs-Wert in seinen Namen gespeichert, damit er leichter abfragbar ist.
scoreboard players set VarLuftS.1Fahren PZLuftS.1Wert 0
data modify entity @s CustomName set from entity @s data."EigLuftS.1Neigung"

# Prüfung für geradeaus.
execute store result score VarLuftS.1Unbelegt PZLuftS.1Wert positioned ^-12 ^-2 ^16 run fill ^ ^ ^ ^24 ^15 ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. positioned ^-12 ^-2 ^16 run fill ^ ^ ^ ^24 ^15 ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 400 run scoreboard players set VarLuftS.1Fahren PZLuftS.1Wert 1

# Prüfung für geradeaus und nach unten.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1 if entity @s[name=!Oben] store result score VarLuftS.1Unbelegt PZLuftS.1Wert positioned ^-12 ^-3 ^16 run fill ^ ^ ^ ^24 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. positioned ^-12 ^-3 ^16 run fill ^ ^ ^ ^24 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 25 run scoreboard players set VarLuftS.1Fahren PZLuftS.1Wert 2

# Prüfung für geradeaus und nach oben.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1..2 if entity @s[name=!Unten] store result score VarLuftS.1Unbelegt PZLuftS.1Wert positioned ^-12 ^14 ^16 run fill ^ ^ ^ ^24 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1..2 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. positioned ^-12 ^14 ^16 run fill ^ ^ ^ ^24 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 1..2 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 25 run scoreboard players add VarLuftS.1Fahren PZLuftS.1Wert 2

# Prüfung für nach unten.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 2 if entity @s[name=Unten] store result score VarLuftS.1Unbelegt PZLuftS.1Wert positioned ^-12 ^-4 ^-9 run fill ^ ^ ^ ^24 ^ ^25 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 2 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. positioned ^-12 ^-4 ^-10 run fill ^ ^ ^ ^24 ^ ^25 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 2 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 650 run scoreboard players set VarLuftS.1Fahren PZLuftS.1Wert 5

# Prüfung für nach oben.
scoreboard players set VarLuftS.1Unbelegt PZLuftS.1Wert 0
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 3 if entity @s[name=Oben] store result score VarLuftS.1Unbelegt PZLuftS.1Wert positioned ^-12 ^15 ^-9 run fill ^ ^ ^ ^24 ^ ^25 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 3 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 1.. positioned ^-12 ^15 ^-10 run fill ^ ^ ^ ^24 ^ ^25 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 3 if score VarLuftS.1Unbelegt PZLuftS.1Wert matches 650 run scoreboard players set VarLuftS.1Fahren PZLuftS.1Wert 6

# Wenn sich keine Luft voraus befindet, wird der Tempomat deaktiviert, also auf "falsch" gesetzt.
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 0..3 run data modify entity @s[nbt={data:{EigLuftS.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] data."EigLuftS.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 0..3 run tellraw @p[distance=..5,tag=EtiLuftS.1Ausgewaehlt] ["Luftschiff.1:\n",{"text":"Luftraum ist blockiert!","color":"red","bold":true}]

# Wenn der Luftraum frei ist, wird der Luftschiff-Markierer nach vorne und nach oben oder unten teleportiert, abhängig davon wo er hin soll.
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 4..6 run teleport @s ^ ^ ^1
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 5 at @s run teleport @s ~ ~-1 ~
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 6 at @s run teleport @s ~ ~1 ~

# Wenn die Flugbahn frei ist, wird von der aktualisierten Position des Luftschiffs die Luftschiffs-Funktion aufgerufen.
execute if score VarLuftS.1Fahren PZLuftS.1Wert matches 4..6 at @s run function luftschiff:v1luftschiff
