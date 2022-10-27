
teleport @s ~ ~ ~ ~ ~

teleport @s[y_rotation=-45.0..44.9] ~ ~ ~ 0 0
teleport @s[y_rotation=45.0..134.9] ~ ~ ~ 90 0
teleport @s[y_rotation=135.0..-134.9] ~ ~ ~ 180 0
teleport @s[y_rotation=-135.0..-44.9] ~ ~ ~ 270 0

# 180°
#execute at @s positioned ^ ^ ^2 rotated as @p[distance=..2,tag=EtiLuftS.2Ausgewaehlt] positioned ^ ^ ^2 if entity @s[distance=..1]

#0°
execute at @s positioned ^ ^ ^2 rotated as @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] positioned ^ ^ ^-2 run tag @s[distance=..0.5] add EtiLuftS.2GleicheRichtung

##execute if entity @s[tag=!EtiLuftS.2GleicheRichtung] run
function luftschiff:v2drehen

#execute at @s positioned ^ ^ ^2 rotated as @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] positioned ^ ^ ^-2 unless entity @s[distance=..1] run function luftschiff:v2drehen

##execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] at @p[distance=0.8..1.5,tag=EtiLuftS.2Ausgewaehlt,gamemode=!spectator] align xyz positioned ~0.5 ~ ~0.5 run function luftschiff:v2fahren

tag @s[tag=EtiLuftS.2GleicheRichtung] remove EtiLuftS.2GleicheRichtung


##execute store result score VarLuftS.2Neigung1 PZLuftS.2Wert run data get entity @s Rotation[1]
##execute store result score VarLuftS.2RichtungAlt PZLuftS.2Wert run data get entity @s Rotation[0] 10


#data modify entity @s data."EigLuftS.2AlteRichtung" set from entity @s Rotation

# Der Luftschiff-Markierer wird an der neuen Position des Spielers zentriert teleportiert, mit Blickrichtung.
##teleport @s ~ ~ ~ ~ ~

##execute store result score VarLuftS.2Neigung2 PZLuftS.2Wert run data get entity @s Rotation[1]

##teleport @s[y_rotation=-45.0..44.9] ~ ~ ~ 0 0
##teleport @s[y_rotation=45.0..134.9] ~ ~ ~ 90 0
##teleport @s[y_rotation=135.0..-134.9] ~ ~ ~ 180 0
##teleport @s[y_rotation=-135.0..-44.9] ~ ~ ~ 270 0

##execute store result score VarLuftS.2RichtungNeu PZLuftS.2Wert run data get entity @s Rotation[0] 10

#execute unless score VarLuftS.2RichtungNeu PZLuftS.2Wert = VarLuftS.2RichtungAlt PZLuftS.2Wert run tag @s add EtiLuftS.2NeueRichtung

#execute if entity @s[tag=EtiLuftS.2NeueRichtung] at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace #luftschiff:v2droppen
#execute if entity @s[tag=EtiLuftS.2NeueRichtung] at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace

##execute unless score VarLuftS.2RichtungNeu PZLuftS.2Wert = VarLuftS.2RichtungAlt PZLuftS.2Wert at @s run function luftschiff:v2drehen


#execute store result score VarLuftS.2RichtungUngleich PZLuftS.2Wert run data modify entity @s data."EigLuftS.2AlteRichtung" set from entity @e[type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] Rotation

#execute store result score VarLuftS.2RichtungNeu PZLuftS.2Wert run data get entity @s Rotation[0] 10

#execute unless score VarLuftS.2Neigung1 PZLuftS.2Wert = VarLuftS.2Neigung2 PZLuftS.2Wert run tag @s add EtiLuftS.2NeueNeigung
#execute unless score VarLuftS.2RichtungNeu PZLuftS.2Wert = VarLuftS.2RichtungAlt PZLuftS.2Wert run tag @s add EtiLuftS.2NeueRichtung

##scoreboard players operation VarLuftS.2Richtung PZLuftS.2Wert = VarLuftS.2Richtung1 PZLuftS.2Wert
##scoreboard players operation VarLuftS.2Richtung PZLuftS.2Wert -= VarLuftS.2Richtung2 PZLuftS.2Wert

##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches 180.. run scoreboard players remove VarLuftS.2Richtung PZLuftS.2Wert 360
##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches ..-180 run scoreboard players add VarLuftS.2Richtung PZLuftS.2Wert 360

##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches -179..-1 run scoreboard players set @s PZLuftS.2Wert 2
##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches 1..179 run scoreboard players set @s PZLuftS.2Wert 3
##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches 180 run scoreboard players set @s PZLuftS.2Wert 4
##execute if score VarLuftS.2Richtung PZLuftS.2Wert matches 0 run scoreboard players set @s PZLuftS.2Wert 5

##execute at @s[scores={PZLuftS.2Wert=2..4}] run function luftschiff:v2drehen

execute at @s if entity @e[distance=0.8..1.5,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] align xyz positioned ~0.5 ~ ~0.5 if block ^ ^ ^17 minecraft:air if block ^-9 ^ ^17 minecraft:air if block ^9 ^ ^17 minecraft:air if block ^ ^-2 ^17 minecraft:air if block ^-9 ^-2 ^17 minecraft:air if block ^9 ^-2 ^17 minecraft:air if block ^ ^14 ^17 minecraft:air if block ^-9 ^14 ^17 minecraft:air if block ^9 ^14 ^17 minecraft:air run function luftschiff:v2luftschiff

##execute at @s[scores={PZLuftS.2Wert=5}] run function luftschiff:v2fahren
#execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] at @p[distance=0.8..1.5,tag=EtiLuftS.2Ausgewaehlt,gamemode=!spectator] if block ~ ~-1 ~ minecraft:oak_trapdoor[open=false] align xyz positioned ~0.5 ~ ~0.5 if block ^ ^ ^18 minecraft:air run function luftschiff:v2luftschiff

title @p[distance=..3,tag=EtiLuftS.2Ausgewaehlt] actionbar ["",{"text":"richtung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Richtung\"","interpret":true}," ",{"text":"neigung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Neigung\"","interpret":true}]
