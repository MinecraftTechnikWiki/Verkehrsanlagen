# Das Punkte-Ziel wird gelöscht.
scoreboard objectives remove PZElyAb.1Gleiten

# Der Rüstungsständer in der Hand wird entfernt.
clear @a minecraft:armor_stand[minecraft:custom_data~{EigElyAb.1Alle:true}]

# Eventuell vorhandene Etiketten werden entfernt.
tag @a[tag=EtiElyAb.1Abflug] remove EtiElyAb.1Abflug

# Das Bauwerk wird entfernt, in dem die Entfernen-Funktion aufgerufen wird.
execute at @e[type=minecraft:armor_stand,tag=EtiElyAb.1Bauwerk] run function elytren-abschussrampe:v1entfernen

# Alle herum liegenden Gegenstände wie auch Objekte werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigElyAb.1Alle:true}] run kill @s
kill @e[tag=EtiElyAb.1Alle]

# Der Chunk wird entladen.
forceload remove ~ ~
