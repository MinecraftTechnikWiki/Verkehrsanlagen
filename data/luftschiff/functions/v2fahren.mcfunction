# Die Variable wird auf den Start-Wert gesetzt. Ebenso bekommt der Markierer den Neigungs-Wert in seinen Namen gespeichert, damit er leichter abfragbar ist.
scoreboard players set VarLuftS.2Fahren PZLuftS.2Wert 0
data modify entity @s CustomName set from entity @s data."EigLuftS.2Neigung"

# Prüfung für geradeaus.
execute store result score VarLuftS.2Unbelegt PZLuftS.2Wert positioned ^-10 ^-1 ^18 run fill ^ ^ ^ ^20 ^15 ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-1 ^18 run fill ^ ^ ^ ^20 ^15 ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 336 run scoreboard players set VarLuftS.2Fahren PZLuftS.2Wert 1

# Prüfung für geradeaus und nach unten.
scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1 if entity @s[name=!"Oben"] store result score VarLuftS.2Unbelegt PZLuftS.2Wert positioned ^-10 ^-2 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-2 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 21 run scoreboard players set VarLuftS.2Fahren PZLuftS.2Wert 2

# Prüfung für geradeaus und nach oben.
scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1..2 if entity @s[name=!"Unten"] store result score VarLuftS.2Unbelegt PZLuftS.2Wert positioned ^-10 ^15 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1..2 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. positioned ^-10 ^15 ^18 run fill ^ ^ ^ ^20 ^ ^ minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 1..2 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 21 run scoreboard players add VarLuftS.2Fahren PZLuftS.2Wert 2

# Prüfung für nach unten.
scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 2 if entity @s[name="Unten"] store result score VarLuftS.2Unbelegt PZLuftS.2Wert positioned ^-10 ^-3 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 2 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. positioned ^-10 ^-3 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 2 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 672 run scoreboard players set VarLuftS.2Fahren PZLuftS.2Wert 5

# Prüfung für nach oben.
scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 3 if entity @s[name="Oben"] store result score VarLuftS.2Unbelegt PZLuftS.2Wert positioned ^-10 ^16 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:structure_void replace minecraft:air
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 3 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. positioned ^-10 ^16 ^-13 run fill ^ ^ ^ ^20 ^ ^31 minecraft:air replace minecraft:structure_void
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 3 if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 672 run scoreboard players set VarLuftS.2Fahren PZLuftS.2Wert 6

# Falls der Luftraum blockiert ist, wird der Markierer wieder an die alte Position teleportiert.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 0..3 run teleport @s @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1]

# Wenn der Luftraum frei ist, wird der Luftschiff-Markierer nach vorne und nach oben oder unten teleportiert, abhängig davon wo er hin soll.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 run teleport @s ^ ^ ^1
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 5 at @s run teleport @s ~ ~-1 ~
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 6 at @s run teleport @s ~ ~1 ~

# Wenn der Luftraum frei ist, wird von der aktualisierten Position des Luftschiffs die Luftschiff-Funktion aufgerufen.
execute if score VarLuftS.2Fahren PZLuftS.2Wert matches 4..6 at @s run function luftschiff:v2luftschiff
