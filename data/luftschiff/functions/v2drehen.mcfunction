# 180°
#execute at @s positioned ^ ^ ^2 rotated as @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] positioned ^ ^ ^2 run tag @s[distance=..1] add EtiLuftS.2Umgedreht



#execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace #luftschiff:v2droppen
#execute at @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace

#scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 0
#scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
#execute store result score VarLuftS.2Unbelegt PZLuftS.2Wert run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:structure_void replace minecraft:air
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. run fill ^-13 ^-3 ^-12 ^-15 ^14 ^12 minecraft:air replace minecraft:structure_void
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1350 run scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 1


#fill ^-10 ^-2 ^12 ^10 ^15 ^17 minecraft:air replace minecraft:air

#scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 0
#scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
#execute if entity @s[scores={PZLuftS.2Wert=2}] store result score VarLuftS.2Unbelegt PZLuftS.2Wert run fill ^-13 ^-3 ^-12 ^-15 ^14 ^12 minecraft:structure_void replace minecraft:air
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. run fill ^-13 ^-3 ^-12 ^-15 ^14 ^12 minecraft:air replace minecraft:structure_void
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1350 run scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 1

#scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
#execute if entity @s[scores={PZLuftS.2Wert=3}] store result score VarLuftS.2Unbelegt PZLuftS.2Wert run fill ^13 ^-3 ^-12 ^15 ^14 ^12 minecraft:structure_void replace minecraft:air
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. run fill ^13 ^-3 ^-12 ^15 ^14 ^12 minecraft:air replace minecraft:structure_void
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1350 run scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 1

#scoreboard players set VarLuftS.2Unbelegt PZLuftS.2Wert 0
#execute if entity @s[scores={PZLuftS.2Wert=4}] store result score VarLuftS.2Unbelegt PZLuftS.2Wert run fill ^-12 ^-3 ^-11 ^12 ^14 ^-15 minecraft:structure_void replace minecraft:air
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 1.. run fill ^-12 ^-3 ^-11 ^12 ^14 ^-15 minecraft:air replace minecraft:structure_void
#execute if score VarLuftS.2Unbelegt PZLuftS.2Wert matches 2250 run scoreboard players set VarLuftS.2Drehen PZLuftS.2Wert 1

# Wenn der Spieler das Luftschiff in eine andere Richtung rotieren möchte in die das Luftschiff nicht gedreht werden kann, wird eine Fehlermeldung ausgegeben.
#execute if score VarLuftS.2Drehen PZLuftS.2Wert matches 0 run tellraw @p[distance=..3,tag=EtiLuftS.2Ausgewaehlt,scores={PZLuftS.2Wert=2..4}] ["Luftschiff.2:\n",{"text":"Das Luftschiff kann an dieser Stelle nicht gedreht werden!","color":"red","bold":true}]

# Wenn der Markierer in eine Richtung schaut in die er bisher noch nicht geschaut hat, wird er genau in die Himmelsrichtung ausgerichtet und bekommt als Namen den der Himmelsrichtung.
#execute if score VarLuftS.2Drehen PZLuftS.2Wert matches 1 run 
data modify entity @s[y_rotation=135.0..-134.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"blue","text":"Norden"}'
data modify entity @s[y_rotation=-135.0..-44.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"gold","text":"Osten"}'
data modify entity @s[y_rotation=-45.0..44.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"blue","text":"Süden"}'
data modify entity @s[y_rotation=45.0..134.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"gold","text":"Westen"}'

data modify entity @s[x_rotation=-90.0..-30.0] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[x_rotation=-29.9..29.9] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[x_rotation=30.0..90.0] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

#execute if score VarLuftS.2Drehen PZLuftS.2Wert matches 1 run function luftschiff:v2luftschiff
execute if entity @s[tag=!EtiLuftS.2GleicheRichtung] run function luftschiff:v2luftschiff
