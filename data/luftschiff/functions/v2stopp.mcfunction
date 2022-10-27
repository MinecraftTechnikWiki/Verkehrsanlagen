# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZLuftS.2Wert

# Das Team wird gelöscht.
team remove TMLuftS.2Pilot

# Das Holzschwert wird aus dem Inventar entfernt.
clear @a minecraft:wooden_sword{EigLuftS.2Alle:true}

# Das Luftschiff an der Position des Luftschiffs-Rüstungsständers wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace #luftschiff:v2droppen
execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] run fill ^-10 ^-2 ^-14 ^10 ^15 ^17 minecraft:air replace

# Alle Rüstungsständer werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLuftS.2Alle:true} } }] add EtiLuftS.2Alle
kill @e[tag=EtiLuftS.2Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
