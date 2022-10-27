
scoreboard players set VarLuftS.2Frei PZLuftS.2Wert 0
data modify entity @s CustomName set from entity @s data."EigLuftS.2Neigung"

execute store result score VarLuftS.2Belegt PZLuftS.2Wert positioned ^-10 ^-1 ^18 run fill ^ ^ ^ ^20 ^15 ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Belegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-1 ^18 run fill ^ ^ ^ ^20 ^15 ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Belegt PZLuftS.2Wert matches 336 run scoreboard players set VarLuftS.2Frei PZLuftS.2Wert 1

scoreboard players set VarLuftS.2Belegt PZLuftS.2Wert 0
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1 if entity @s[name=!"Oben"] store result score VarLuftS.2Belegt PZLuftS.2Wert positioned ^-10 ^-2 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1 if score VarLuftS.2Belegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-2 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1 if score VarLuftS.2Belegt PZLuftS.2Wert matches 21 run scoreboard players set VarLuftS.2Frei PZLuftS.2Wert 2

scoreboard players set VarLuftS.2Belegt PZLuftS.2Wert 0
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1..2 if entity @s[name=!"Unten"] store result score VarLuftS.2Belegt PZLuftS.2Wert positioned ^-10 ^15 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1..2 if score VarLuftS.2Belegt PZLuftS.2Wert matches 1.. positioned ^-10 ^15 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 1..2 if score VarLuftS.2Belegt PZLuftS.2Wert matches 21 run scoreboard players add VarLuftS.2Frei PZLuftS.2Wert 2

scoreboard players set VarLuftS.2Belegt PZLuftS.2Wert 0
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 2 if entity @s[name="Unten"] store result score VarLuftS.2Belegt PZLuftS.2Wert positioned ^-10 ^-3 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 2 if score VarLuftS.2Belegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-3 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 2 if score VarLuftS.2Belegt PZLuftS.2Wert matches 672 run scoreboard players set VarLuftS.2Frei PZLuftS.2Wert 5

scoreboard players set VarLuftS.2Belegt PZLuftS.2Wert 0
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 3 if entity @s[name="Oben"] store result score VarLuftS.2Belegt PZLuftS.2Wert positioned ^-10 ^16 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 3 if score VarLuftS.2Belegt PZLuftS.2Wert matches 1.. positioned ^-10 ^16 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Frei PZLuftS.2Wert matches 3 if score VarLuftS.2Belegt PZLuftS.2Wert matches 672 run scoreboard players set VarLuftS.2Frei PZLuftS.2Wert 6

# Wenn sich keine Luft voraus befindet, wird der Tempomat deaktiviert, also auf "falsch" gesetzt.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 0..3 run data modify entity @s[nbt={data:{EigLuftS.2Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] data."EigLuftS.2Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 0..3 run tellraw @p[distance=..5,team=TMLuftS.2Pilot] ["Luftschiff.2:\n",{"text":"Luftraum ist blockiert!","color":"red","bold":true}]

execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 run teleport @s ^ ^ ^1
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 5 at @s run teleport @s ~ ~-1 ~
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 6 at @s run teleport @s ~ ~1 ~

# Je nach Blickwinkel des Spielers bekommt der Luftschiff-Rüstungsständer den Namen Oben, Geradeaus oder Unten.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 run data modify entity @s[x_rotation=-90..-45] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 run data modify entity @s[x_rotation=-44.9..44.9] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 run data modify entity @s[x_rotation=45..90] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Wenn die Fahrbahn frei ist, wird von der aktualisierten Position des Autos die Auto-Funktion aufgerufen.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 at @s run function luftschiff:v2luftschiff


# Es wird von der Position des Spielers aus geprüft ob an der neuen Position Luft vorhanden ist, sodass dort das Luftschiff hingelangen kann und nur wenn die Prüfung erfolgreich ist, bekommt der Markierer das Etikett.
#execute rotated ~ 0 if block ~ ~-10 ~ minecraft:air if block ^ ^ ^14 minecraft:air if block ^ ^ ^-14 minecraft:air if block ^-6 ^ ^14 minecraft:air if block ^6 ^ ^14 minecraft:air if block ^-6 ^ ^-14 minecraft:air if block ^6 ^ ^-14 minecraft:air run tag @s add EtiLuftS.2NeueRichtung

# Wenn der Markierer nicht das Etikett besitzt, wird eine Fehlermeldung ausgegeben und der Spieler wird an seine Ausgangsposition zurück teleportiert.
#execute if entity @s[tag=!EtiLuftS.2NeueRichtung] run tellraw @p[distance=..2,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] ["Luftschiff.2:\n",{"text":"Das Schiff kann in diese Richtung nicht gedreht oder gefahren werden.","color":"red","bold":true}]
#execute positioned as @s[tag=!EtiLuftS.2NeueRichtung] run teleport @p[distance=..2,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] ~ ~ ~

#data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=135..-135,name=!"Norden"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"blue","text":"Norden"}'},Rotation:[180.0f,0.0f]}
#data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=-135..-45,name=!"Osten"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"gold","text":"Osten"}'},Rotation:[270.0f,0.0f]}
#data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=-45..45,name=!"Süden"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"blue","text":"Süden"}'},Rotation:[0.0f,0.0f]}
#data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=45..135,name=!"Westen"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"gold","text":"Westen"}'},Rotation:[90.0f,0.0f]}

# Der Luftschiff-Markierer ruft die Luftschiff-Funktion auf, wenn der Spieler mit dem Luftschiff fahren will.
#execute at @s[tag=EtiLuftS.2NeueRichtung] run function luftschiff:v2luftschiff

# Das Etikett wird anschließend wieder entfernt.
#tag @s[tag=EtiLuftS.2NeueRichtung] remove EtiLuftS.2NeueRichtung
