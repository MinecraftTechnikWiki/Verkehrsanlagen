# Die aktuelle Anzahl des Drops wird ausgelesen und um eins erhöht.
execute store result score VarElyAb.1Anzahl PZElyAb.1Gleiten run data get entity @s Item.count
execute store result entity @s Item.count byte 1 run scoreboard players add VarElyAb.1Anzahl PZElyAb.1Gleiten 1

# Die Abschussrampe wird entfernt, die droppenden Teppiche ebenfalls.
fill ~-3 ~ ~-3 ~3 ~3 ~3 minecraft:air replace
execute as @e[distance=..5,type=minecraft:item] unless entity @s[nbt=!{Item:{id:"minecraft:white_carpet"} },nbt=!{Item:{id:"minecraft:black_carpet"} },nbt=!{Item:{id:"minecraft:ladder"} }] run kill @s

# Der Bauwerks-Rüstungsständer wird entfernt.
kill @e[distance=..1,type=minecraft:armor_stand,tag=EtiElyAb.1Bauwerk,sort=nearest,limit=1]
