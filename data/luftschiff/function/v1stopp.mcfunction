# Das Punkte-Ziel wird wieder gelöscht.
scoreboard objectives remove PZLuftS.1Wert

# Das Team wird gelöscht.
team remove TMLuftS.1Pilot

# Das Schwert wird aus dem Inventar gelöscht.
clear @a minecraft:wooden_sword[minecraft:custom_data~{EigLuftS.1Alle:true}]

# Das eventuell vorhandene Etikett wird entfernt.
tag @a[tag=EtiLuftS.1Auswahl] remove EtiLuftS.1Auswahl

# Das Luftschiff an der Position des Luftschiffs-Rüstungsständers wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff] run fill ^-12 ^-3 ^-10 ^12 ^14 ^15 minecraft:air replace #luftschiff:v1droppen
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff] run fill ^-12 ^-3 ^-10 ^12 ^14 ^15 minecraft:air replace

# Alle Rüstungsständer werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigLuftS.1Alle:true}] run kill @s
kill @e[tag=EtiLuftS.1Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
